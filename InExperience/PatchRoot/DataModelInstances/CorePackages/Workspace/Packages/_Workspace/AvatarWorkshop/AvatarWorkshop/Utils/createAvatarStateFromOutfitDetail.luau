-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Parent.DataHydration.AvatarInventory)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local WearOutfitAssetsModule = require(AvatarWorkshop.Utils.wearOutfitAssets)

local function toColor(HeadColor, HeadColor1) --[[ Line: 15 | Recovered 6 calls inlined by the compiler ]]
	return if HeadColor then Color3.fromHex(HeadColor) else HeadColor1
end

return function(p1)
	-- upvalues: WearOutfitAssetsModule (copy), toColor (copy)
	local HumanoidDescription = Instance.new("HumanoidDescription")
	local BodyColor3s = p1.bodyColor3s
	local HeadColor3 = BodyColor3s.headColor3
	local HeadColor = HumanoidDescription.HeadColor
	HumanoidDescription.HeadColor = toColor(HeadColor3, HeadColor)
	local TorsoColor3 = BodyColor3s.torsoColor3
	local TorsoColor = HumanoidDescription.TorsoColor
	HumanoidDescription.TorsoColor = toColor(TorsoColor3, TorsoColor)
	local LeftArmColor3 = BodyColor3s.leftArmColor3
	local LeftArmColor = HumanoidDescription.LeftArmColor
	HumanoidDescription.LeftArmColor = toColor(LeftArmColor3, LeftArmColor)
	local RightArmColor3 = BodyColor3s.rightArmColor3
	local RightArmColor = HumanoidDescription.RightArmColor
	HumanoidDescription.RightArmColor = toColor(RightArmColor3, RightArmColor)
	local LeftLegColor3 = BodyColor3s.leftLegColor3
	local LeftLegColor = HumanoidDescription.LeftLegColor
	HumanoidDescription.LeftLegColor = toColor(LeftLegColor3, LeftLegColor)
	local RightLegColor3 = BodyColor3s.rightLegColor3
	local RightLegColor = HumanoidDescription.RightLegColor
	HumanoidDescription.RightLegColor = toColor(RightLegColor3, RightLegColor)
	local Scales = p1.scales
	HumanoidDescription.HeightScale = Scales.height or HumanoidDescription.HeightScale
	HumanoidDescription.WidthScale = Scales.width or HumanoidDescription.WidthScale
	HumanoidDescription.HeadScale = Scales.head or HumanoidDescription.HeadScale
	HumanoidDescription.DepthScale = Scales.depth or HumanoidDescription.DepthScale
	HumanoidDescription.ProportionScale = Scales.proportion or HumanoidDescription.ProportionScale
	HumanoidDescription.BodyTypeScale = Scales.bodyType or HumanoidDescription.BodyTypeScale
	
	return {
		humanoidDescription = HumanoidDescription,
		rigType = if p1.playerAvatarType == "R6" then Enum.HumanoidRigType.R6 else Enum.HumanoidRigType.R15,
		gearId = WearOutfitAssetsModule(HumanoidDescription, p1)
	}
end