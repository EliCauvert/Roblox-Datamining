local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local _ = require(AvatarWorkshop.Stores.Creators.createUiStateStore)
local InventoryOutfitType = require(AvatarWorkshop.Parent.AvatarExperienceModel).Enums.InventoryOutfitType
local config = {
	[Enum.AvatarAssetType.IdleAnimation] = "idle",
	[Enum.AvatarAssetType.WalkAnimation] = "walk",
	[Enum.AvatarAssetType.RunAnimation] = "run",
	[Enum.AvatarAssetType.JumpAnimation] = "jump",
	[Enum.AvatarAssetType.FallAnimation] = "fall",
	[Enum.AvatarAssetType.ClimbAnimation] = "climb",
	[Enum.AvatarAssetType.SwimAnimation] = "swim"
}

return function(p1, AssetId)
	-- upvalues: InventoryOutfitType (copy), config (copy)
	local OutfitInventoryTypes = p1.outfitInventoryTypes
	
	if OutfitInventoryTypes and table.find(OutfitInventoryTypes, InventoryOutfitType.Animations) then
		return { kind = "Pack", animation = "all" }
	end
	local AssetType = if p1.assetTypes then p1.assetTypes[1] else nil
	
	if AssetType == Enum.AvatarAssetType.EmoteAnimation then
		return if AssetId then { kind = "Emote", assetId = AssetId } else nil
	else
		local Entry = if AssetType then config[AssetType] else nil
		
		return if Entry then { kind = "Pack", animation = Entry } else nil
	end
end