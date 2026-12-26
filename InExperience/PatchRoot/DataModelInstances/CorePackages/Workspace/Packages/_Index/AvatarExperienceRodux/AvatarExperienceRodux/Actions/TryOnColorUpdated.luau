-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local RoduxModule = require(Parent.Rodux)
local _ = require(Parent.AvatarExperienceCommon)

return RoduxModule.makeActionCreator(script.Name, function(Colors, BodyPartColorRangeIds)
	return {
		colors = Colors,
		bodyPartColorRangeIds = BodyPartColorRangeIds
	}
end)