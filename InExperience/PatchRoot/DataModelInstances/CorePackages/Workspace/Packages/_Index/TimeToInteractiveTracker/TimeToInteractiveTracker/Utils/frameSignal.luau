-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local RunService = game:GetService("RunService")

return {
	once = function(Callback)
		-- upvalues: RunService (copy)
		return RunService.PreRender:Once(Callback)
	end
}