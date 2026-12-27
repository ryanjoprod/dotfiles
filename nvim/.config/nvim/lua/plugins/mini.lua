return {
	"nvim-mini/mini.nvim",
	config = function()
		require("mini.ai").setup({
			n_lines = 500,
		})

		require("mini.surround").setup()
    require("mini.align").setup()
    require("mini.pairs").setup()
    require("mini.notify").setup()
		require("mini.move").setup()
	end,
}
