-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local _ = require(ProfilePlatform.Common.Enums)
local GetDeepValueModule = require(ProfilePlatform.Utils.getDeepValue)
local UseProfileJsonModule = require(ProfilePlatform.Hooks.useProfileJson)

return function(p1)
	-- upvalues: UseProfileJsonModule (copy), GetDeepValueModule (copy)
	return GetDeepValueModule(UseProfileJsonModule(), `components.{p1}`) or {}
end