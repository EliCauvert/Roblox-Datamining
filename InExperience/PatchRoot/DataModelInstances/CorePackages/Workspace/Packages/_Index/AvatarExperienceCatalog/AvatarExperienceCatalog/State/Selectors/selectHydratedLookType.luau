-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local _ = require(Parent.AvatarExperienceCommon)
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local SelectHydratedWidgetDataModule = require(script.Parent.selectHydratedWidgetData)

return function(p1, p2)
	-- upvalues: SelectHydratedWidgetDataModule (copy), ItemTypeEnum (copy)
	local SelectHydratedWidgetDataModuleResult = SelectHydratedWidgetDataModule(p1)
	local SelectHydratedWidgetDataModuleResultEntry = SelectHydratedWidgetDataModuleResult and SelectHydratedWidgetDataModuleResult[ItemTypeEnum.Look]
	local SelectHydratedWidgetDataModuleResultEntry1 = SelectHydratedWidgetDataModuleResultEntry and SelectHydratedWidgetDataModuleResultEntry[p2]
	
	return SelectHydratedWidgetDataModuleResultEntry1 and SelectHydratedWidgetDataModuleResultEntry1.lookType or nil
end