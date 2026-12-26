-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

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