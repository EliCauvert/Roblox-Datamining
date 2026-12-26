-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local _ = require(Parent.AvatarExperienceModel)

return require(Parent.Rodux).makeActionCreator(script.Name, function(p1)
	return {
		itemId = p1.itemId,
		selectedTimedOptionIndex = p1.selectedTimedOptionIndex,
		itemType = p1.itemType
	}
end)