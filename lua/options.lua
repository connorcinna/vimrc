-- general vim options and appearance settings that don't depend on plugins

vim.api.nvim_set_hl(0, "LineNrAbove", { fg = "#bcbcbc", bold = true })
vim.api.nvim_set_hl(0, "LineNr", { fg = "#bcbcbc", bold = true })
vim.api.nvim_set_hl(0, "LineNrBelow", { fg = "#bcbcbc", bold = true })

vim.g.mapleader = " "
vim.cmd([[set relativenumber]])
vim.cmd([[set nohls]])
vim.cmd([[set noea]])
vim.cmd("filetype plugin indent on")
vim.cmd([[hi clear MatchParen]])
vim.o.background = "dark"
vim.o.timeoutlen = 300
vim.opt.autoindent = true
vim.opt.ignorecase = true
vim.opt.fillchars = {
	vert = "│",
	horiz = "─",
	eob = " ",
}
vim.o.clipboard = "unnamedplus"
vim.opt.termguicolors = true
vim.o.background = "dark"
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_matchparen = 1

vim.cmd([[set shiftwidth=4]])
vim.cmd([[set tabstop=4 ]])
vim.cmd([[set expandtab ]])

--TODO make a linux config file similar to windows.lua
-- if running as root, add linux_main_user config to rtp
if vim.fn.has("win32") ~= 1 then
	local linux_main_user = "cjdev"
	if vim.uv.getuid() == 0 then
		vim.opt.rtp:prepend(string.format("/home/%s/.local/share/nvim", linux_main_user))
	end
end
