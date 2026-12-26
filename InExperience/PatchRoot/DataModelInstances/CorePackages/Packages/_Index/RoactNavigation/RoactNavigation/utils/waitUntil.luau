-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactRobloxModule = require(script.Parent.Parent.Parent.Dev.ReactRoblox)

return function(p1, p2)
	-- upvalues: ReactRobloxModule (copy)
	local p3 = p2 or 1
	local NewElapsed = 0
	while NewElapsed < p3 and not p1() do
		ReactRobloxModule.act(function()
			-- upvalues: NewElapsed (ref)
			NewElapsed += task.wait()
		end)
	end
end