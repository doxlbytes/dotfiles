local graphite = {
  bg = "#171A1C",
  surface = "#1E2224",
  raised = "#262B2D",
  active = "#3A4244",
  muted = "#858E8C",
  secondary = "#A6AEAB",
  text = "#E1E5E2",
}

local section_a = {
  fg = graphite.text,
  bg = graphite.active,
  gui = "bold",
}

local section_b = {
  fg = graphite.secondary,
  bg = graphite.surface,
}

local section_c = {
  fg = graphite.secondary,
  bg = graphite.bg,
}

local inactive = {
  a = { fg = graphite.muted, bg = graphite.bg },
  b = { fg = graphite.muted, bg = graphite.bg },
  c = { fg = graphite.muted, bg = graphite.bg },
}

local theme = {
  normal = {
    a = section_a,
    b = section_b,
    c = section_c,
  },
  insert = {
    a = section_a,
    b = section_b,
    c = section_c,
  },
  visual = {
    a = section_a,
    b = section_b,
    c = section_c,
  },
  replace = {
    a = section_a,
    b = section_b,
    c = section_c,
  },
  command = {
    a = section_a,
    b = section_b,
    c = section_c,
  },
  terminal = {
    a = section_a,
    b = section_b,
    c = section_c,
  },
  inactive = inactive,
}

return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = theme
    end,
  },
}
