-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local AvatarRootNavigationActionModule = require(AvatarExperienceNavigation.Enums.AvatarRootNavigationAction)
local _ = require(AvatarExperienceNavigation.Enums.CustomGetStateForAction)

return function(HandlerId)
	-- upvalues: AvatarRootNavigationActionModule (copy)
	return {
		type = AvatarRootNavigationActionModule.DeregisterCustomGetStateForAction,
		handlerId = HandlerId
	}
end