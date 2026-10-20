-- JetBrains 公式の IntelliJ LSP クライアント (experimental)
-- ビルドファイルからのインポートが起動時に始まるため、ft での lazy-load はしない
return {
  "JetBrains/intellij-lsp.nvim",
  opts = {
    accept_eula = true,
    filetypes = { "kotlin" },
    jvm_args = { "-Xmx4g" },
    -- 既存の colorscheme を維持する
    colorscheme = false,
  },
}
