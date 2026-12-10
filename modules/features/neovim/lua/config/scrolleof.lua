-- Keep 'scrolloff' working at the end of the file by scrolling past EOF.
-- Replaces scrollEOF.nvim, which crashed on WinResized when a resized
-- (floating) window had already been closed ("Invalid window id").
-- Only the current window is touched and no window options are written.

local group = vim.api.nvim_create_augroup("ScrollEOF", { clear = true })
local disabled_ft = { terminal = true }

local function scroll_eof()
	local win = vim.api.nvim_get_current_win()
	if not vim.api.nvim_win_is_valid(win) then
		return
	end

	local mode = vim.api.nvim_get_mode().mode
	if mode == "t" or mode == "nt" or vim.bo.buftype == "terminal" or disabled_ft[vim.bo.filetype] then
		return
	end

	local height = vim.api.nvim_win_get_height(win)
	local so = math.min(vim.wo[win].scrolloff, math.floor((height - 1) / 2))
	local dist = height - vim.fn.winline()
	if dist < so then
		local view = vim.fn.winsaveview()
		vim.fn.winrestview({ skipcol = 0, topline = view.topline + so - dist })
	end
end

vim.api.nvim_create_autocmd({ "CursorMoved", "WinScrolled", "WinEnter", "WinResized" }, {
	group = group,
	callback = scroll_eof,
})
