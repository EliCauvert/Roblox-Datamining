-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local RoduxModule = require(Parent.Rodux)
local _ = require(Parent.AvatarExperienceCommon)

return RoduxModule.makeActionCreator(script.Name, function(AvatarScreen, FullViewStatus)
	return {
		avatarScreen = AvatarScreen,
		fullViewStatus = FullViewStatus
	}
end)