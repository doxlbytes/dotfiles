import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

ShellRoot {
    id: root

    // ---------------------------------------------------------
    // State
    // ---------------------------------------------------------

    property int selectedIndex: 0
    property bool confirming: false
    property bool busy: false
    property string pendingAction: ""
    property string pendingLabel: ""
    property string statusMessage: ""

    readonly property string fontFamily: "Iosevka Nerd Font"
    readonly property int actionCount: actionModel.length

    readonly property var actionModel: [
        { label: "Lock",     detail: "Lock the current session", action: "lock" },
        { label: "Suspend",  detail: "Suspend the computer",     action: "suspend" },
        { label: "Logout",   detail: "Exit the current session", action: "logout" },
        { label: "Reboot",   detail: "Restart the computer",     action: "reboot" },
        { label: "Shutdown", detail: "Power off the computer",   action: "shutdown" }
    ]

    // ---------------------------------------------------------
    // Palette
    // ---------------------------------------------------------

    readonly property color bg: "#171A1C"
    readonly property color surface: "#1E2224"
    readonly property color surfaceRaised: "#262B2D"
    readonly property color borderSubtle: "#353B3D"
    readonly property color border: "#454D50"
    readonly property color muted: "#777F82"
    readonly property color secondary: "#A1A9AB"
    readonly property color text: "#CDD2D3"
    readonly property color platinum: "#E5E9E9"

    // ---------------------------------------------------------
    // Logout process
    // ---------------------------------------------------------

    Process {
        id: logoutProcess

        running: false

        onExited: (exitCode, exitStatus) => {
            root.busy = false

            if (exitCode === 0) {
                root.closeMenu()
            } else {
                root.statusMessage =
                    "Logout failed (exit " + exitCode + "). Check compositor IPC."
            }
        }
    }

    // ---------------------------------------------------------
    // IPC
    // ---------------------------------------------------------

    IpcHandler {
        target: "powermenu"

        function toggle(): void {
            if (menu.visible)
                root.closeMenu()
            else
                root.openMenu()
        }

        function open(): void {
            root.openMenu()
        }

        function close(): void {
            root.closeMenu()
        }
    }

    // ---------------------------------------------------------
    // General helpers
    // ---------------------------------------------------------

    function openMenu() {
        if (busy)
            return

        confirming = false
        pendingAction = ""
        pendingLabel = ""
        selectedIndex = 0
        statusMessage = ""

        menu.visible = true
        Qt.callLater(() => panel.forceActiveFocus())
    }

    function closeMenu() {
        menu.visible = false
    }

    function cancelConfirmation() {
        confirming = false
        pendingAction = ""
        pendingLabel = ""
        selectedIndex = 0
        statusMessage = ""
    }

    function moveSelection(direction) {
        if (busy)
            return

        if (confirming) {
            selectedIndex = selectedIndex === 0 ? 1 : 0
            return
        }

        selectedIndex = (selectedIndex + direction + actionCount) % actionCount
    }

    function requestAction(action, label) {
        if (busy)
            return

        statusMessage = ""

        if (action === "reboot" || action === "shutdown") {
            pendingAction = action
            pendingLabel = label
            selectedIndex = 0
            confirming = true
            return
        }

        executeAction(action)
    }

    function activateSelected() {
        if (busy)
            return

        if (confirming) {
            confirmPendingAction()
            return
        }

        if (selectedIndex < 0 || selectedIndex >= actionCount)
            return

        const item = actionModel[selectedIndex]
        requestAction(item.action, item.label)
    }

    function confirmPendingAction() {
        if (!confirming || busy)
            return

        if (selectedIndex === 0) {
            const action = pendingAction
            confirming = false
            pendingAction = ""
            pendingLabel = ""
            executeAction(action)
        } else {
            cancelConfirmation()
        }
    }

    // ---------------------------------------------------------
    // Logout: Hyprland / Niri
    // ---------------------------------------------------------

    function logout() {
        const hyprlandSignature =
            Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE")

        const niriSocket =
            Quickshell.env("NIRI_SOCKET")

        const desktop = String(
            Quickshell.env("XDG_CURRENT_DESKTOP") || ""
        ).toLowerCase()

        let target = ""

        if (desktop.includes("hyprland") && hyprlandSignature) {
            target = "hyprland"
        } else if (desktop.includes("niri") && niriSocket) {
            target = "niri"
        } else if (!desktop) {
            if (hyprlandSignature && !niriSocket)
                target = "hyprland"
            else if (niriSocket && !hyprlandSignature)
                target = "niri"
        }

        if (!target) {
            statusMessage =
                "Compositor not detected. Check XDG_CURRENT_DESKTOP and session variables."
            return
        }

        if (target === "hyprland") {
            logoutProcess.command = [
                "/usr/bin/hyprctl",
                "dispatch",
                "hl.dsp.exit()"
            ]
        } else if (target === "niri") {
            logoutProcess.command = [
                "/usr/bin/niri",
                "msg",
                "action",
                "quit",
                "--skip-confirmation"
            ]
        }

        busy = true
        statusMessage = "Logging out..."
        logoutProcess.running = true
    }

    // ---------------------------------------------------------
    // Actions
    // ---------------------------------------------------------

    function executeAction(action) {
        if (busy)
            return

        let command = []

        switch (action) {
        case "lock":
            command = ["hyprlock"]
            break

        case "suspend":
            command = ["systemctl", "suspend"]
            break

        case "logout":
            logout()
            return

        case "reboot":
            command = ["systemctl", "reboot"]
            break

        case "shutdown":
            command = ["systemctl", "poweroff"]
            break

        default:
            return
        }

        Quickshell.execDetached(command)
        closeMenu()
    }

    // ---------------------------------------------------------
    // Window
    // ---------------------------------------------------------

    FloatingWindow {
        id: menu

        title: "Power Menu"
        visible: false
        width: 480
        height: 520
        color: root.bg

        Rectangle {
            id: panel

            anchors.fill: parent
            color: root.bg
            border.color: root.borderSubtle
            border.width: 1
            focus: true

            // Keyboard navigation
            Keys.onPressed: (event) => {
                if (event.isAutoRepeat) {
                    event.accepted = true
                    return
                }

                if (event.key === Qt.Key_Escape) {
                    if (root.busy) {
                        event.accepted = true
                        return
                    }

                    if (root.confirming)
                        root.cancelConfirmation()
                    else
                        root.closeMenu()

                    event.accepted = true
                    return
                }

                if (root.busy) {
                    event.accepted = true
                    return
                }

                if (event.key === Qt.Key_Up) {
                    root.moveSelection(-1)
                    event.accepted = true
                    return
                }

                if (event.key === Qt.Key_Down) {
                    root.moveSelection(1)
                    event.accepted = true
                    return
                }

                if (!root.confirming &&
                    event.key >= Qt.Key_1 &&
                    event.key <= Qt.Key_5) {
                    root.selectedIndex = event.key - Qt.Key_1
                    event.accepted = true
                    return
                }

                if (event.key === Qt.Key_Return ||
                    event.key === Qt.Key_Enter ||
                    event.key === Qt.Key_Space) {
                    root.activateSelected()
                    event.accepted = true
                }
            }

            Column {
                anchors.fill: parent
                anchors.margins: 24
                spacing: 12

                // Header
                Column {
                    width: parent.width
                    spacing: 7

                    Text {
                        text: "SYSTEM  /  POWER"
                        color: root.muted
                        font.family: root.fontFamily
                        font.pixelSize: 11
                        font.letterSpacing: 2
                    }

                    Text {
                        text: root.confirming ? "Confirm action" : "Power menu"
                        color: root.platinum
                        font.family: root.fontFamily
                        font.pixelSize: 24
                        font.weight: Font.Medium
                    }
                }

                Rectangle {
                    width: parent.width
                    height: 1
                    color: root.border
                }

                // Action list / confirmation panel
                Item {
                    width: parent.width
                    height: 300

                    Column {
                        anchors.fill: parent
                        spacing: 8
                        visible: !root.confirming

                        Repeater {
                            model: root.actionModel

                            delegate: Rectangle {
                                required property int index
                                required property var modelData

                                width: parent.width
                                height: 52

                                color: root.selectedIndex === index
                                       ? root.surfaceRaised
                                       : root.surface

                                border.color: root.selectedIndex === index
                                              ? root.platinum
                                              : root.borderSubtle

                                border.width: 1

                                Rectangle {
                                    width: 2
                                    height: parent.height - 16

                                    anchors.left: parent.left
                                    anchors.verticalCenter: parent.verticalCenter

                                    color: root.selectedIndex === index
                                           ? root.platinum
                                           : "transparent"
                                }

                                Row {
                                    anchors.fill: parent
                                    anchors.leftMargin: 16
                                    anchors.rightMargin: 14
                                    spacing: 14

                                    Text {
                                        width: 20
                                        anchors.verticalCenter: parent.verticalCenter

                                        text: index < 9
                                              ? "0" + (index + 1).toString()
                                              : (index + 1).toString()

                                        color: root.muted
                                        font.family: root.fontFamily
                                        font.pixelSize: 10
                                    }

                                    Text {
                                        width: 92
                                        anchors.verticalCenter: parent.verticalCenter

                                        text: modelData.label

                                        color: root.text
                                        font.family: root.fontFamily
                                        font.pixelSize: 13
                                        font.weight: Font.Medium
                                    }

                                    Text {
                                        width: parent.width - 150
                                        anchors.verticalCenter: parent.verticalCenter

                                        text: modelData.detail

                                        color: root.secondary
                                        font.family: root.fontFamily
                                        font.pixelSize: 10
                                        elide: Text.ElideRight
                                    }
                                }
                            }
                        }
                    }

                    // Confirmation view
                    Column {
                        anchors.fill: parent
                        spacing: 14
                        visible: root.confirming

                        Text {
                            width: parent.width
                            wrapMode: Text.WordWrap

                            text: "Are you sure you want to " +
                                  root.pendingLabel.toLowerCase() +
                                  " the computer?"

                            color: root.secondary
                            font.family: root.fontFamily
                            font.pixelSize: 13
                        }

                        Repeater {
                            model: ["Confirm", "Cancel"]

                            delegate: Rectangle {
                                required property int index
                                required property string modelData

                                width: parent.width
                                height: 48

                                color: root.selectedIndex === index
                                       ? root.surfaceRaised
                                       : root.surface

                                border.color: root.selectedIndex === index
                                              ? root.platinum
                                              : root.borderSubtle

                                border.width: 1

                                Text {
                                    anchors.centerIn: parent
                                    text: modelData
                                    color: root.text
                                    font.family: root.fontFamily
                                    font.pixelSize: 13
                                    font.weight: Font.Medium
                                }
                            }
                        }
                    }
                }

                // Status line
                Item {
                    width: parent.width
                    height: 24

                    Text {
                        anchors.centerIn: parent
                        width: parent.width

                        horizontalAlignment: Text.AlignHCenter
                        elide: Text.ElideRight

                        text: root.busy
                              ? "Logging out..."
                              : root.statusMessage

                        color: root.statusMessage.startsWith("Logout failed") ||
                               root.statusMessage.startsWith("Compositor")
                               ? root.platinum
                               : root.muted

                        font.family: root.fontFamily
                        font.pixelSize: 10
                    }
                }

                // Footer
                Text {
                    width: parent.width
                    horizontalAlignment: Text.AlignHCenter

                    text: root.confirming
                          ? "↑ ↓  Select     Enter  Confirm     Esc  Cancel"
                          : "↑ ↓  Navigate     Enter  Select     Esc  Exit"

                    color: root.muted
                    font.family: root.fontFamily
                    font.pixelSize: 10
                }
            }
        }
    }
}