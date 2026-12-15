vim.pack.add({ "https://github.com/pablopunk/pi.nvim" })

require("pi").setup()

-- Ask pi with the current buffer as context
vim.keymap.set("n", "<leader>ai", "<cmd>PiAsk<CR>", { desc = "Ask pi" })

-- Ask pi with the visual selection as context
vim.keymap.set("v", "<leader>ai", "<cmd>PiAskSelection<CR>", { desc = "Ask pi (selection)" })

vim.keymap.set("n", "<leader>ac", "<cmd>PiCancel<CR>", { desc = "Cancel pi request" })
vim.keymap.set("n", "<leader>al", "<cmd>PiLog<CR>", { desc = "Show pi log" })
vim.keymap.set("n", "<leader>as", "<cmd>PiToggleSession<CR>", { desc = "Toggle pi session saving" })