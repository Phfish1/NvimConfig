---------------------------------------------------
-- => Terminal configuration
---------------------------------------------------

-- Enables better collors
vim.opt.termguicolors = true

---------------------------------------------------
-- => Line configuration
---------------------------------------------------

-- Adds line numbers and makes them relative
vim.opt.nu = true
vim.opt.relativenumber = true

-- Edits the tabwidth to 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Removes vim's default line wraping
vim.opt.wrap = false

-- Better cursor up and down action
vim.opt.scrolloff = 8

-- Removes the highlights when searching
vim.opt.hlsearch = true

---------------------------------------------------
-- => Splits, windows, panes configuration
---------------------------------------------------

-- Changes default new window behaviour
vim.opt.splitbelow = true
vim.opt.splitright = true

---------------------------------------------------
-- => Misc configuration
---------------------------------------------------

-- Makes anything Yanked, apear in clipboard
vim.opt.clipboard:append("unnamedplus")

-- Required for custom.autoUpdates to work
vim.opt.autoread = true

