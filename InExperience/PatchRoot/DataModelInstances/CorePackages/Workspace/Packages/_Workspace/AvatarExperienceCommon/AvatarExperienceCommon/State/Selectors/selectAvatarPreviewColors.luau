-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local JoinFunction = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.Dash).join
local SelectHasBodyTryOnModule = require(script.Parent.selectHasBodyTryOn)
local SelectDefaultTryOnBodyColorsModule = require(script.Parent.selectDefaultTryOnBodyColors)

return function(p1)
	-- upvalues: SelectHasBodyTryOnModule (copy), SelectDefaultTryOnBodyColorsModule (copy), JoinFunction (copy)
	local OutfitTryOn = p1.AvatarExperience.AvatarScene.OutfitTryOn
	local AvatarEditor = p1.AvatarExperience.AvatarEditor
	local SelectHasBodyTryOnModuleResult = SelectHasBodyTryOnModule(p1)
	local BodyColor3s = AvatarEditor.Character.BodyColor3s
	local SelectDefaultTryOnBodyColorsModuleResult = if OutfitTryOn.DefaultTryOnBodyColorsToggled then SelectDefaultTryOnBodyColorsModule(p1) else OutfitTryOn.BodyColor3s
	
	return if SelectHasBodyTryOnModuleResult and BodyColor3s and SelectDefaultTryOnBodyColorsModuleResult then JoinFunction(BodyColor3s, SelectDefaultTryOnBodyColorsModuleResult) else BodyColor3s
end