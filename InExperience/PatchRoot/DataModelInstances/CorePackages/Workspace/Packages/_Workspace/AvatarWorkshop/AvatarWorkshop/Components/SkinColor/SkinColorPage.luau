local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local SkinColorContentContainerModule = require(AvatarWorkshop.Components.SkinColor.SkinColorContent.SkinColorContentContainer)
local UseNavigationModule = require(AvatarWorkshop.Hooks.useNavigation)

return function()
	-- upvalues: UseNavigationModule (copy), ReactModule (copy), SkinColorContentContainerModule (copy)
	local BodyPartsParam = UseNavigationModule().getParam("bodyParts")
	assert(BodyPartsParam ~= nil and #BodyPartsParam > 0, "SkinColorPage: route must specify at least one bodyPart")
	
	return ReactModule.createElement(SkinColorContentContainerModule, { bodyParts = BodyPartsParam })
end