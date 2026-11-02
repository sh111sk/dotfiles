return {
  'petertriho/nvim-scrollbar',
  -- v2 が main に入る 2026-11-16 以降は branch 行を削除する
  branch = "refactor/v2",
  dependencies = { "folke/tokyonight.nvim" },
  config = function()
    local colors = require("tokyonight.colors").setup()

    require("scrollbar").setup({
      marks = {
        Search = { highlight = { fg = colors.orange } },
        Error = { highlight = { fg = colors.error } },
        Warn = { highlight = { fg = colors.warning } },
        Info = { highlight = { fg = colors.info } },
        Hint = { highlight = { fg = colors.hint } },
        Misc = { highlight = { fg = colors.purple } },
      },
      scrollbar = {
        thumb = {
          highlight = { bg = colors.bg_highlight },
        },
      },
    })
  end
}
