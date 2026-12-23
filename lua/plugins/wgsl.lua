-- ~/.config/nvim/lua/plugins/wgsl.lua
return {
  -- Tree-sitter support for WGSL
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "wgsl" })
      end
    end,
  },

  -- LSP support for WGSL
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "wgsl-analyzer",
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        wgsl_analyzer = {
          cmd = { "wgsl-analyzer" },
          filetypes = { "wgsl" },
          root_dir = function(bufnr, on_dir)
            on_dir(vim.fs.root(bufnr, ".git") or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
          end,
          settings = {},
        },
      },
    },
  },

  -- Formatting support
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        wgsl = { "wgsl_analyzer" },
      },
    },
  },

  -- Optional: Alternative syntax highlighting fallback
  {
    "DingDean/wgsl.vim",
    ft = "wgsl",
    enabled = function()
      -- Only enable if tree-sitter WGSL is not available
      return #vim.api.nvim_get_runtime_file("parser/wgsl.*", false) == 0
    end,
  },
}
