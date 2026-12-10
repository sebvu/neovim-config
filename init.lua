require("vim._core.ui2").enable({
	enable = true,
	msg = {
		target = "cmd",
		pager = { height = 0.5 },
		dialog = { height = 0.5 },
	},
	messagesopt = {
		timeout = 4500,
		maxheight = 0.5,
	},
})

vim.loader.enable()

require("keymaps")
require("options")
require("autocmds")
require("lsp")
