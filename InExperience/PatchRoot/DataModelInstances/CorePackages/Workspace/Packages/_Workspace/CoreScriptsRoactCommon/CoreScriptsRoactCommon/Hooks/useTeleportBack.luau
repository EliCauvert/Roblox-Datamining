-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CoreScriptsRoactCommon = script:FindFirstAncestor("CoreScriptsRoactCommon")
local Parent = CoreScriptsRoactCommon.Parent
local TeleportBackModule = require(CoreScriptsRoactCommon.Traversal.TeleportBack)
local ReactModule = require(Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy), TeleportBackModule (copy)
	return ReactModule.useCallback(function()
		-- upvalues: TeleportBackModule (upval), p1 (copy)
		TeleportBackModule(p1)
	end, {})
end