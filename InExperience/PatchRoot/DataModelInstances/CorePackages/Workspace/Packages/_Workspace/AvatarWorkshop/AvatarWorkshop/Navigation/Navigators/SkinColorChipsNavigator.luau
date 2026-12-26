-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local ChipsNavigatorViewModule = require(AvatarWorkshop.Navigation.NavigatorViews.ChipsNavigatorView)
local SkinColorPageModule = require(AvatarWorkshop.Components.SkinColor.SkinColorPage)
local SkinColor = ScreensModule.SkinColor

local function createSkinColorRoute(All, BodyParts)
	-- upvalues: SkinColorPageModule (copy)
	return {
		[All] = {
			screen = SkinColorPageModule,
			params = { bodyParts = BodyParts }
		}
	}
end

return require(script.Parent.createPagesNavigator)(ChipsNavigatorViewModule, {
	createSkinColorRoute(SkinColor.All, require(AvatarWorkshop.Utils.BodyPartColors).BODY_PARTS),
	createSkinColorRoute(SkinColor.Head, { Enum.BodyPart.Head }),
	createSkinColorRoute(SkinColor.Torso, { Enum.BodyPart.Torso }),
	createSkinColorRoute(SkinColor.LeftArm, { Enum.BodyPart.LeftArm }),
	createSkinColorRoute(SkinColor.RightArm, { Enum.BodyPart.RightArm }),
	createSkinColorRoute(SkinColor.LeftLeg, { Enum.BodyPart.LeftLeg }),
	(createSkinColorRoute(SkinColor.RightLeg, { Enum.BodyPart.RightLeg }))
})