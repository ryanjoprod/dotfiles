return {
	{
		-- Autocompletion
		"saghen/blink.cmp",
		event = "VimEnter",
		version = "1.*",
		dependencies = {
			-- Snippet Engine
			"folke/lazydev.nvim",
      {
        "L3MON4D3/LuaSnip",
        version = "v2.*",
        build = "make install_jsregexp",
				dependencies = {
					{
						'rafamadriz/friendly-snippets',
						config = function()
--							require("luasnip.loaders.from_vscode").lazy_load()
						end,
					}
				}
      }
		},
		--- @module 'blink.cmp'
		--- @type blink.cmp.Config
		opts = {
			keymap = {
				preset = "default",
			},
			appearance = {
				nerd_font_variant = "normal",
			},
			completion = {
				documentation = { auto_show = true, auto_show_delay_ms = 500 },
        ghost_text = { enabled = true },
        keyword = { range = "full" },
        list = { selection = { preselect = false, auto_insert = true } },
        menu = {
          auto_show = false,
          draw = {
            columns = {
              { "label", "label_description", gap = 1 },
              { "kind_icon", "kind" },
            }
          }
        }
			},
			sources = {
				default = { "lsp", "path", "snippets", "lazydev", "buffer" },
				providers = {
					lazydev = { module = "lazydev.integrations.blink", score_offset = 100 },
				},
			},
			snippets = { preset = "luasnip" },
			fuzzy = {
        prebuilt_binaries = { download = true },
        implementation = "prefer_rust",
      },
			signature = { enabled = true },
		},
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
	},
}
