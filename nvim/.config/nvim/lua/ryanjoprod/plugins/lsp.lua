require("mason").setup()
require("mason-tool-installer").setup({
	ensure_installed = {
		"tree-sitter-cli",
		"lua-language-server",
		"prettier",
		"prettierd",
		"selene",
		"shellcheck",
		"shfmt",
		"stylua",
		"cpplint",
		"cmakelang",
		"cmakelint",
		"yaml-language-server",
		"yamlfmt",
		"yamllint",
		"clang-format",
		"jsonlint",
		"clangd",
	},
	auto_update = false,
	run_on_start = true,
})

local capabilities = {
	workspace = {
		fileOperations = {
			didRename = true,
			willRename = true,
		},
	},
}
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(capabilities),
})
vim.lsp.config("clangd", {
  capabilities = capabilities,
  cmd = {
    'clangd',
    '--background-index',
    '--clang-tidy',
    '--header-insertion=iwyu',
    '--completion-style=detailed'
  },
})
vim.lsp.config("neocmake", {
  capabilities = capabilities,
  init_options = {
    format = {
      enabled = true,
    }
  }
})

vim.lsp.enable({
	"lua_ls",
	"clangd",
  "neocmake",
})
