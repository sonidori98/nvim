-- python標準のindentは文字列内の括弧をsyntaxで判定するため、treesitterのみだと崩れる
local buf = vim.api.nvim_get_current_buf()
vim.schedule(function()
	if vim.api.nvim_buf_is_valid(buf) then
		vim.bo[buf].syntax = "python"
	end
end)
