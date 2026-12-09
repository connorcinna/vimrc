require("lackluster").setup({
	lazy = false,
	priority = 1000,
	vim.cmd.colorscheme("lackluster"),
})

-- fix highlights for bufferline - adjust these values when changing color schemes
-- this must be done AFTER setting the color scheme
local all_highlights = vim.api.nvim_get_hl(0, { create = false, link = false })
for k, v in pairs(all_highlights) do
	if k:match("^BufferLine%a+Selected$") then
		vim.api.nvim_set_hl(0, k, { fg = "#646464", bg = "#080808" })
	end
end
