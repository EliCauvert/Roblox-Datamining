-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppStartup = script:FindFirstAncestor("AppStartup")
local RoactUtilsModule = require(AppStartup.Parent.RoactUtils)
local _ = require(AppStartup.Enums)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector

return function()
	-- upvalues: UseSelectorFunction (copy)
	return UseSelectorFunction(function(p1)
		return p1.LaunchContext
	end)
end