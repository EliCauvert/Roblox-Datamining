-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Parent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappingsModule = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local HumanoidDescriptionAssetsModule = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local AssetTypeFromId = AvatarAssetTypeMappingsModule.assetTypeFromId
local EnableFacsDisableOverride2EngineFeature = game:GetEngineFeature("EnableFacsDisableOverride2")

local function toVector3(Position) --[[ Line: 25 | Recovered 3 calls inlined by the compiler ]]
	return if Position then Vector3.new(Position.X, Position.Y, Position.Z) else nil
end

local function applyHeadMeta(HumanoidDescription, p1) --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EnableFacsDisableOverride2EngineFeature (copy), HumanoidDescriptionAssetsModule (copy)
	if EnableFacsDisableOverride2EngineFeature then
		HumanoidDescription.StaticFacialAnimation = (if p1 then p1.staticFacialAnimation else nil) == true
	end
	local HeadShape = if p1 then p1.headShape else nil
	local HeadPartDescription = HumanoidDescriptionAssetsModule.getHeadPartDescription(HumanoidDescription)
	
	if HeadPartDescription then
		HeadPartDescription.HeadShape = if HeadShape == nil or HeadShape == "Default" then "" else HeadShape
	end
end

return function(HumanoidDescription, p1)
	-- upvalues: HumanoidDescriptionAssetsModule (copy), AssetTypeFromId (copy), EnableFacsDisableOverride2EngineFeature (copy), applyHeadMeta (copy), toVector3 (copy)
	local Accessories = HumanoidDescriptionAssetsModule.getAccessories(HumanoidDescription)
	local Id = nil
	
	for _, Asset in p1.assets do
		local AssetTypeFromIdEntry = AssetTypeFromId[Asset.assetType.id]
		
		if AssetTypeFromIdEntry ~= nil then
			if AssetTypeFromIdEntry == Enum.AvatarAssetType.Gear then
				Id = Asset.id
			else
				local Meta = Asset.meta
				local Order = if Meta then Meta.order else nil
				local AccessoryInfo = HumanoidDescriptionAssetsModule.createAccessoryInfo(Asset.id, AssetTypeFromIdEntry, Order)
				
				if AccessoryInfo then
					if Meta then
						local Position = Meta.position
						AccessoryInfo.Position = toVector3(Position)
						local Rotation = Meta.rotation
						AccessoryInfo.Rotation = toVector3(Rotation)
						local Scale = Meta.scale
						AccessoryInfo.Scale = toVector3(Scale)
					end
					table.insert(Accessories, AccessoryInfo)
				elseif HumanoidDescriptionAssetsModule.setPropertyAsset(HumanoidDescription, AssetTypeFromIdEntry, Asset.id) then
					if AssetTypeFromIdEntry == Enum.AvatarAssetType.Head or AssetTypeFromIdEntry == Enum.AvatarAssetType.DynamicHead then
						applyHeadMeta(HumanoidDescription, Meta)
					end
				else
					HumanoidDescriptionAssetsModule.addChildAsset(HumanoidDescription, AssetTypeFromIdEntry, Asset.id, Order)
				end
			end
		end
	end
	HumanoidDescription:SetAccessories(Accessories, true)
	
	return Id
end