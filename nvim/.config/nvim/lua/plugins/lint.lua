return {
	{
		-- Linting
		"mfussenegger/nvim-lint",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local lint = require("lint")
			lint.linters_by_ft = {
				dockerfile = {
					"hadolint",
				},
				json = {
					"jsonlint",
				},
				markdown = {
					"markdownlint-cli2",
				},
				ruby = {
					"rubocop",
				},
        cpp = {
          "clangtidy",
        },
        cmake = {
          "cmakelint",
        },
        yaml = {
          "yamllint"
        }
			}

			-- Create autocommand which carries out the actual linting
			-- on the specific events.
			local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
			vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
				group = lint_augroup,
				callback = function()
					-- Only run the linter in buffers that you can modify in order to
					-- avoid superfluous noise, notably within the handy LSP pop-ups that
					-- describe the hovered symbol using Markdown.
					if vim.bo.modifiable then
						lint.try_lint()
					end
				end,
			})

			local ensure_installed = vim.tbl_keys(servers or {})
			vim.list_extend(ensure_installed, {
				"hadolint",
				"jsonlint",
				"markdownlint-cli2",
				"rubocop",
			})
			require("mason-tool-installer").setup({ ensure_installed = ensure_installed })
			vim.cmd("MasonToolsInstall")
		end,
	},
}
