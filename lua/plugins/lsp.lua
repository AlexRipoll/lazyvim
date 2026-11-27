return {
  -- add pyright to lspconfig
  {
    "neovim/nvim-lspconfig",
    ---@class PluginLspOpts
    opts = {
      ---@type lspconfig.options
      servers = {
        -- pyright will be automatically installed with mason and loaded with lspconfig
        rust_analyzer = {
          procMacro = { enable = true },
          cargo = { buildScripts = { enable = true } },
        },
        gopls = {
          settings = {
            gopls = {
              buildFlags = { "-tags=integration" },
              -- analyses = {
              --   unusedparams = true,
              -- },
              completeUnimported = true,
              gofumpt = true,
              staticcheck = true,
              usePlaceholders = true,
            },
          },
        },
        solang = {},
        tsserver = {},
        helm_ls = {},
        taplo = {},
        marksman = {},
      },
    },
  },
}
