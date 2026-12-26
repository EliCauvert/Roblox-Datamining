-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Parent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappingsModule = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local HumanoidDescriptionAssetsModule = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local CreateAvatarStateFromOutfitDetailModule = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
local _ = require(AvatarWorkshop.Utils.getOutfitKind)
local WearOutfitAssetsModule = require(AvatarWorkshop.Utils.wearOutfitAssets)
local AssetTypeFromId = AvatarAssetTypeMappingsModule.assetTypeFromId
local List = {
	Enum.AvatarAssetType.Head,
	Enum.AvatarAssetType.DynamicHead,
	Enum.AvatarAssetType.EyebrowAccessory,
	Enum.AvatarAssetType.EyelashAccessory,
	Enum.AvatarAssetType.MoodAnimation
}
local List1 = {
	Enum.AvatarAssetType.EyebrowAccessory,
	Enum.AvatarAssetType.EyelashAccessory,
	Enum.AvatarAssetType.FaceMakeup,
	Enum.AvatarAssetType.EyeMakeup,
	Enum.AvatarAssetType.LipMakeup
}

local function equipWithFullReset(p1, p2, p3)
	-- upvalues: CreateAvatarStateFromOutfitDetailModule (copy), HumanoidDescriptionAssetsModule (copy)
	local AvatarStateFromOutfitDetailModule = CreateAvatarStateFromOutfitDetailModule(p2)
	local HumanoidDescription = AvatarStateFromOutfitDetailModule.humanoidDescription
	local HumanoidDescription1 = p1.humanoidDescription
	HumanoidDescription:SetEmotes(HumanoidDescription1:GetEmotes())
	HumanoidDescription:SetEquippedEmotes(HumanoidDescription1:GetEquippedEmotes())
	local SpawnEffect = HumanoidDescriptionAssetsModule.getSpawnEffect(HumanoidDescription1)
	
	if SpawnEffect and HumanoidDescriptionAssetsModule.getSpawnEffect(HumanoidDescription) == nil then
		SpawnEffect:Clone().Parent = HumanoidDescription
	end
	if p3 == "FullyQualifiedOutfit" then
		HumanoidDescription.HeadColor = HumanoidDescription1.HeadColor
		HumanoidDescription.TorsoColor = HumanoidDescription1.TorsoColor
		HumanoidDescription.LeftArmColor = HumanoidDescription1.LeftArmColor
		HumanoidDescription.RightArmColor = HumanoidDescription1.RightArmColor
		HumanoidDescription.LeftLegColor = HumanoidDescription1.LeftLegColor
		HumanoidDescription.RightLegColor = HumanoidDescription1.RightLegColor
	end
	return AvatarStateFromOutfitDetailModule
end

local function mergeOutfit(p1, p2, p3)
	-- upvalues: AssetTypeFromId (copy), List (copy), List1 (copy), HumanoidDescriptionAssetsModule (copy), WearOutfitAssetsModule (copy)
	local List2 = {}
	local Flag = false
	
	for _, Asset in p2.assets do
		local AssetTypeFromIdEntry = AssetTypeFromId[Asset.assetType.id]
		
		if AssetTypeFromIdEntry then
			table.insert(List2, AssetTypeFromIdEntry)
			
			if AssetTypeFromIdEntry == Enum.AvatarAssetType.Head or AssetTypeFromIdEntry == Enum.AvatarAssetType.DynamicHead then
				Flag = true
			end
		end
	end
	if Flag or p3 == "DynamicHead" then
		table.move(List, 1, #List, #List2 + 1, List2)
	end
	if p3 == "DynamicHead" then
		table.insert(List2, Enum.AvatarAssetType.Face)
	elseif p3 == "Makeup" then
		table.move(List1, 1, #List1, #List2 + 1, List2)
	end
	local HumanoidDescription = p1.humanoidDescription:Clone()
	HumanoidDescriptionAssetsModule.clearAssetTypes(HumanoidDescription, List2)
	
	return {
		humanoidDescription = HumanoidDescription,
		rigType = p1.rigType,
		gearId = WearOutfitAssetsModule(HumanoidDescription, p2) or p1.gearId
	}
end

return function(p4, p5, p6)
	-- upvalues: equipWithFullReset (copy), mergeOutfit (copy)
	return if p6 == "EditableAvatar" or p6 == "FullyQualifiedOutfit" then equipWithFullReset(p4, p5, p6) else mergeOutfit(p4, p5, p6)
end