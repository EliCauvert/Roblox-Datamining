-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local _ = require(AvatarExperienceNavigation.Parent.Navigation)
local AvatarRootNavigationActionModule = require(AvatarExperienceNavigation.Enums.AvatarRootNavigationAction)
local _ = require(AvatarExperienceNavigation.Enums.CustomGetStateForAction)

return function(HandlerId, Handler)
	-- upvalues: AvatarRootNavigationActionModule (copy)
	return {
		type = AvatarRootNavigationActionModule.RegisterCustomGetStateForAction,
		handlerId = HandlerId,
		handler = Handler
	}
end