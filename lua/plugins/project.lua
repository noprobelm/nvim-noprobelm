return {
  "ahmedkhalf/project.nvim",
  opts = {
    -- The default "lsp" method calls vim.lsp.buf_get_clients(), which Neovim 0.13 removed
    detection_methods = { "pattern" },
  },
}
