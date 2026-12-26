-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarExperienceModelModule = require(AvatarWorkshop.Parent.AvatarExperienceModel)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local _ = require(AvatarWorkshop.Stores.Creators.createUiStateStore)
local InventoryOutfitType = AvatarExperienceModelModule.Enums.InventoryOutfitType
local Map = {
	[Enum.AvatarAssetType.IdleAnimation] = "idle",
	[Enum.AvatarAssetType.WalkAnimation] = "walk",
	[Enum.AvatarAssetType.RunAnimation] = "run",
	[Enum.AvatarAssetType.JumpAnimation] = "jump",
	[Enum.AvatarAssetType.FallAnimation] = "fall",
	[Enum.AvatarAssetType.ClimbAnimation] = "climb",
	[Enum.AvatarAssetType.SwimAnimation] = "swim"
}

return function(p1, AssetId)
	-- upvalues: InventoryOutfitType (copy), Map (copy)
	local OutfitInventoryTypes = p1.outfitInventoryTypes
	
	if OutfitInventoryTypes and table.find(OutfitInventoryTypes, InventoryOutfitType.Animations) then
		return { kind = "Pack", animation = "all" }
	end
	local AssetType = if p1.assetTypes then p1.assetTypes[1] else nil
	
	if AssetType == Enum.AvatarAssetType.EmoteAnimation then
		return if AssetId then { kind = "Emote", assetId = AssetId } else nil
	else
		local Entry = if AssetType then Map[AssetType] else nil
		
		return if Entry then { kind = "Pack", animation = Entry } else nil
	end
end