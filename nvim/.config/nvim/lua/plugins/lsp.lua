return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = { "clangd" },
    })

    -- Setup clangd
    vim.lsp.config("clangd", {
      cmd = { "clangd", "--background-index", "--clang-tidy" },
    })
    vim.lsp.enable("clangd", "neocmakelsp", "json-lsp", "markdown-oxide", "yaml-language-server", "stylua")
  end,
}
