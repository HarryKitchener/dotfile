-- set leader key to space
vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

----------------------
-- General Keybinds
----------------------
-- window management
keymap.set("n", "<leader>sv", "<C-w>v") -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s") -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=") -- make split windows equal width & height
keymap.set("n", "<leader>sx", ":close<CR>") -- close current split window

keymap.set("n", "<leader>wn", "<C-w>h") -- next buffer
keymap.set("n", "<leader>wp", "<C-w>l") -- previous buffer

keymap.set("n", "<leader>to", ":tabnew<CR>") -- open new tab
keymap.set("n", "<leader>tx", ":tabclose<CR>") -- close current tab
keymap.set("n", "<leader>tn", ":BufferLineCycleNext<CR>") -- go to next buffer
keymap.set("n", "<leader>tp", ":BufferLineCyclePrev<CR>") -- go to previous buffer
keymap.set("n", "<leader>1", ":BufferLineGoToBuffer 1<CR>") -- go to buffer 1
keymap.set("n", "<leader>2", ":BufferLineGoToBuffer 2<CR>") -- go to buffer 2
keymap.set("n", "<leader>3", ":BufferLineGoToBuffer 3<CR>") -- go to buffer 3
keymap.set("n", "<leader>4", ":BufferLineGoToBuffer 4<CR>") -- go to buffer 4
keymap.set("n", "<leader>5", ":BufferLineGoToBuffer 5<CR>") -- go to buffer 5
keymap.set("n", "<leader>6", ":BufferLineGoToBuffer 6<CR>") -- go to buffer 6
keymap.set("n", "<leader>7", ":BufferLineGoToBuffer 7<CR>") -- go to buffer 7
keymap.set("n", "<leader>8", ":BufferLineGoToBuffer 8<CR>") -- go to buffer 8
keymap.set("n", "<leader>9", ":BufferLineGoToBuffer 9<CR>") -- go to buffer 9

-- restart lsp server
keymap.set("n", "<leader>rs", ":LspRestart<CR>") -- mapping to restart lsp if necessary
