vim.pack.add({
	"https://github.com/salkin-mada/openscad.nvim",
	"https://github.com/ibhagwan/fzf-lua",
})

-- LuaSnip sits in pack/*/opt but is never packadd'ed, so load_snippets() throws on
-- every .scad open and the FileType autocmd aborts (taking the plugin's own
-- keymaps down with it). Off until the snippets are routed to mini.snippets.
vim.g.openscad_load_snippets = false
require("openscad")

-- AI help: route the help picker through mini.pick (the `fzf` binary isn't installed)
local MiniPick = require("mini.pick")
vim.api.nvim_create_user_command("OpenscadHelp", function()
	local U = require("openscad.utilities")
	MiniPick.builtin.files({}, {
		source = { cwd = U.openscad_nvim_root_dir .. "/help_source/tree", name = "OpenSCAD Help" },
	})
end, { force = true })

-- <A-h> is already smart-splits' resize_left, so bind help buffer-locally in .scad files
vim.api.nvim_create_autocmd("FileType", {
	pattern = "openscad",
	desc = "openscad: buffer-local help keymap",
	callback = function(args)
		vim.keymap.set(
			"n",
			"<A-h>",
			"<Cmd>OpenscadHelp<CR>",
			{ buffer = args.buf, desc = "openscad: fuzzy search help" }
		)
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "openscad",
	desc = "execute .scad files",
	callback = function(args)
		vim.keymap.set(
			"n",
			"<leader>x",
			"<Cmd>OpenscadExecFile<CR>",
			{ buffer = args.buf, desc = "openscad: execute current file" }
		)
	end,
})
