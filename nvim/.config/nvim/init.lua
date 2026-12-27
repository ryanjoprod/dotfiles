if (vim.loader)then
	vim.loader.enable()
end

-- _G.dd = function(...)
	-- require("util.debug").dump(...)
-- end
-- vim.print = _G.dd

_G.Ryanjoprod = require("ryanjoprod.utils")
require("ryanjoprod.config.options")
require("ryanjoprod.config.keymaps")
require("ryanjoprod.config.autocmds")
require("ryanjoprod.config.commands")
require("ryanjoprod.config.workarounds")
require("ryanjoprod.plugins")
