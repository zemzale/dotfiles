vim.api.nvim_create_autocmd("FileType", {
	pattern = { "go", "lua", "php", "javascript", "typescript", "markdown", "templ" },
	callback = function(ev)
		if vim.treesitter.get_parser(ev.buf, nil, { error = false }) then
			vim.treesitter.start(ev.buf)
		end
	end,
})
