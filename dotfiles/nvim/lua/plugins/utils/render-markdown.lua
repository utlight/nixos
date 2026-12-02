return {
  "sammaji/markdown-preview.nvim",
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  ft = { "markdown" },
  opts = {
    auto_close = false,
    combine_preview = true,
  },
  keys = {
    { "<leader>um", "<cmd>MarkdownPreview<cr>", ft = "markdown", desc = "Markdown preview" },
  },
}
