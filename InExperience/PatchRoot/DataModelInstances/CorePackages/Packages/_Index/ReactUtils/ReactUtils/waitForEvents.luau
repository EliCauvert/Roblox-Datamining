-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactRobloxModule = require(script:FindFirstAncestor("ReactUtils").Parent.ReactRoblox)

return (setmetatable({
	act = function()
		-- upvalues: ReactRobloxModule (copy)
		ReactRobloxModule.act(function()
			task.wait(0)
		end)
	end
}, {
	__call = function()
		task.wait(0)
	end
}))