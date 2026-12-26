-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UseSelectorFunction = require(script:FindFirstAncestor("RobloxAppHooks").Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseLocalUserIdModule = require(script.Parent.useLocalUserId)

return function()
	-- upvalues: UseLocalUserIdModule (copy), UseSelectorFunction (copy)
	local UseLocalUserIdModuleResult = UseLocalUserIdModule()
	
	return UseSelectorFunction(function(p1)
		-- upvalues: UseLocalUserIdModuleResult (copy)
		return p1.UserRobux[UseLocalUserIdModuleResult]
	end)
end