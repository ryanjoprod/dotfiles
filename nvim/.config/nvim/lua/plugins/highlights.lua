return {
	{
		"fladson/vim-kitty",
		ft = "kitty",
		tag = "v1.5",
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"echasnovski/mini.nvim",
		},
		---@module 'render-markdown'
		---@type render.md.UserConfig
		opts = {},
		config = function()
			require("render-markdown").setup({
				completions = {
					blink = {
						enabled = true,
					},
				},
			})
		end,
	},
}
