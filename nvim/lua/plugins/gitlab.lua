local dir = vim.fn.expand(vim.env.GITLAB_NVIM_DIR or "~/git/personal/gitlab.nvim")

if vim.fn.isdirectory(dir) == 0 then
	return {}
end

return {
	dir = dir,
}
