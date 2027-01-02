vim.opt.guicursor = ""
vim.opt.mouse = ""

vim.g.netrw_preview = true
vim.g.netrw_altv = 0
vim.g.netrw_banner = 1

vim.opt.cursorline = true
vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

vim.opt.colorcolumn = "90"

vim.g.netrw_bufsettings = "noma nomod nu rnu nowrap ro nobl"

-- Open Netrw preview in a vertical split instead of horizontal
vim.g.netrw_preview = 1

-- Map Shift+P to close the preview window only when inside Netrw
vim.api.nvim_create_autocmd("FileType", {
    pattern = "netrw",
    callback = function()
        vim.keymap.set("n", "P", "<C-w>z", { buffer = true, silent = true, desc = "Close Netrw preview" })
    end,
})
