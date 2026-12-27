local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local SkinColorPageModule = require(AvatarWorkshop.Components.SkinColor.SkinColorPage)
local SkinColor = require(AvatarWorkshop.Navigation.Screens).SkinColor

local function createSkinColorRoute(All, BodyParts)
	-- upvalues: SkinColorPageModule (copy)
	return {
		[All] = {
			screen = SkinColorPageModule,
			params = { bodyParts = BodyParts }
		}
	}
end

return require(script.Parent.createPagesNavigator)(require(AvatarWorkshop.Navigation.NavigatorViews.ChipsNavigatorView), {
	createSkinColorRoute(SkinColor.All, require(AvatarWorkshop.Utils.BodyPartColors).BODY_PARTS),
	createSkinColorRoute(SkinColor.Head, { Enum.BodyPart.Head }),
	createSkinColorRoute(SkinColor.Torso, { Enum.BodyPart.Torso }),
	createSkinColorRoute(SkinColor.LeftArm, { Enum.BodyPart.LeftArm }),
	createSkinColorRoute(SkinColor.RightArm, { Enum.BodyPart.RightArm }),
	createSkinColorRoute(SkinColor.LeftLeg, { Enum.BodyPart.LeftLeg }),
	(createSkinColorRoute(SkinColor.RightLeg, { Enum.BodyPart.RightLeg }))
})