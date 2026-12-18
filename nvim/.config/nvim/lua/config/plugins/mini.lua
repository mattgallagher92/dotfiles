return {
  "nvim-mini/mini.nvim",
  config = function()
    require("mini.ai").setup()
    require("mini.surround").setup()

    local MiniStatusline = require("mini.statusline")
    MiniStatusline.setup({
      content = {
        -- Content for active window
        active = function()
          -- TODO: play with trunc_widths
          local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 120 })
          -- TODO: have separate error, warning and hint strings, with different highlight colours.
          local diagnostics = MiniStatusline.section_diagnostics({ trunc_width = 75 })
          local filename = MiniStatusline.section_filename({ trunc_width = 140 })
          local search = MiniStatusline.section_searchcount({ trunc_width = 75 })
          local location = MiniStatusline.section_location({ trunc_width = 75 })

          return MiniStatusline.combine_groups({
            { hl = mode_hl, strings = { mode } },
            { hl = "MiniStatuslineDevinfo", strings = { diagnostics } },
            "%<", -- Mark general truncate point
            { hl = "MiniStatuslineFilename", strings = { filename } },
            "%=", -- End left alignment
            -- TODO: split search and location
            -- TODO: format location differently?
            { hl = mode_hl, strings = { search, location } },
          })
        end,
        -- Content for inactive window(s)
        inactive = nil,
      },

      -- Whether to use icons by default
      use_icons = true,
    })
  end,
}
