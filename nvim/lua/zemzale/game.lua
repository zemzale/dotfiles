local active_job

local windows = vim.fn.has("win32") == 1
local script_name = windows and "dev.ps1" or "dev.sh"

vim.api.nvim_create_user_command("GameRun", function()
	local file = vim.api.nvim_buf_get_name(0)
	local start = file ~= "" and vim.fs.dirname(file) or vim.fn.getcwd()
	local script = vim.fs.find(script_name, { path = start, upward = true, type = "file" })[1]
	if not script then
		vim.notify("GameRun: no " .. script_name .. " found above the current file", vim.log.levels.ERROR)
		return
	end
	if active_job and vim.fn.jobwait({ active_job }, 0)[1] == -1 then
		vim.notify("GameRun: the game is already running; close it before rebuilding", vim.log.levels.WARN)
		return
	end

	local cmd = windows and { "powershell.exe", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", script, "run" }
		or { "bash", script, "run" }

	-- Save shader and source edits before the script embeds/builds them.
	vim.cmd("wall")
	vim.cmd("botright 12split")
	vim.cmd("enew")
	local job = vim.fn.jobstart(cmd, {
		cwd = vim.fs.dirname(script),
		term = true,
		on_exit = function(_, code)
			active_job = nil
			if code ~= 0 then
				vim.schedule(function()
					vim.notify("GameRun failed; check the terminal output", vim.log.levels.ERROR)
				end)
			end
		end,
	})
	if job <= 0 then
		vim.notify("GameRun: could not start " .. cmd[1], vim.log.levels.ERROR)
		return
	end
	active_job = job
	vim.bo.bufhidden = "hide"
end, { desc = "Save, build and run the game using the nearest " .. script_name, force = true })

-- F5 steps out while debugging, otherwise builds and runs the game.
-- dap.lua binds F5 the same way, so load order does not matter.
vim.keymap.set("n", "<F5>", function()
	local ok, dap = pcall(require, "dap")
	if ok and dap.session() then
		dap.step_out()
	else
		vim.cmd("GameRun")
	end
end, { desc = "Step out (debugging) or build and run game" })
