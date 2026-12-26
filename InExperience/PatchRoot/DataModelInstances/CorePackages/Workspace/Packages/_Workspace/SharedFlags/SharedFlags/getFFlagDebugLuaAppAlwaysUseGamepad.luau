-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RunService = game:GetService("RunService")
local IsTenFootInterfaceFunction = require(script:FindFirstAncestor("SharedFlags").Parent.AppCommonLib).isTenFootInterface
game:DefineFastFlag("DebugLuaAppAlwaysUseGamepad", false)
game:DefineFastInt("DebugLuaAppForceGamepad", 0)

return function()
	-- upvalues: RunService (copy), IsTenFootInterfaceFunction (copy)
	return game:GetFastFlag("DebugLuaAppAlwaysUseGamepad") and RunService:IsStudio() and IsTenFootInterfaceFunction() or game:GetFastInt("DebugLuaAppForceGamepad") > 0
end