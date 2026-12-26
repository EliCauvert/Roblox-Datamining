-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local MutedErrorFunction = require(Parent.Loggers).mutedError
local HumanoidDescriptionScaleToName = require(AvatarExperienceCommon.Constants).HUMANOID_DESCRIPTION_SCALE_TO_NAME
local SetHumanoidDescriptionColorsFromBodyColor3sModule = require(script.Parent.setHumanoidDescriptionColorsFromBodyColor3s)
local SetMakeupDescriptionsModule = require(script.Parent.setMakeupDescriptions)
local CreateHumanoidDescriptionAccessoryInfoModule = require(script.Parent.createHumanoidDescriptionAccessoryInfo)
local IsMakeupAssetTypeModule = require(AvatarExperienceCommon.Utils.isMakeupAssetType)
local IsSpawnEffectAssetTypeModule = require(AvatarExperienceCommon.Utils.isSpawnEffectAssetType)
local IsValidAssetTypeForOutfitTypeModule = require(AvatarExperienceCommon.Utils.isValidAssetTypeForOutfitType)
local ConstantsModule = require(AvatarExperienceCommon.Constants)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagHeadRefinementFacialAnimationToggle = AvatarExperienceFlagsModule.FFlagHeadRefinementFacialAnimationToggle
local FFlagAXSpawnEffectSaveRoundTrip = AvatarExperienceFlagsModule.FFlagAXSpawnEffectSaveRoundTrip
local _ = require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)

return function(p1, p2)
	-- upvalues: IsValidAssetTypeForOutfitTypeModule (copy), ConstantsModule (copy), CreateHumanoidDescriptionAccessoryInfoModule (copy), FFlagHeadRefinementFacialAnimationToggle (copy), IsMakeupAssetTypeModule (copy), FFlagAXSpawnEffectSaveRoundTrip (copy), IsSpawnEffectAssetTypeModule (copy), MutedErrorFunction (copy), SetMakeupDescriptionsModule (copy), HumanoidDescriptionScaleToName (copy), SetHumanoidDescriptionColorsFromBodyColor3sModule (copy)
	local HumanoidDescription = Instance.new("HumanoidDescription")
	local EquippedAssets = p1.AvatarEditor.Character.EquippedAssets
	local AvatarScales = p1.AvatarEditor.Character.AvatarScales
	local StaticFacialAnimation = nil
	
	if EquippedAssets then
		local List = {}
		local EquippedAssetEntry = nil
		local HeadShape = nil
		
		for i, EquippedAsset in EquippedAssets do
			if IsValidAssetTypeForOutfitTypeModule(i, p2) then
				local List1 = {}
				local AssetTypeToAccessoryTypeEntry = ConstantsModule.ASSET_TYPE_TO_ACCESSORY_TYPE[i]
				
				for i1, Value in EquippedAsset do
					if AssetTypeToAccessoryTypeEntry then
						table.insert(List, CreateHumanoidDescriptionAccessoryInfoModule(i, i1, Value))
					else
						table.insert(List1, i1)
					end
				end
				if AssetTypeToAccessoryTypeEntry == nil and #List1 > 0 then
					local AssetTypeIdStringToHumanoidDescriptionPropEntry = ConstantsModule.ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP[i]
					local Joined = table.concat(List1, ",")
					
					if AssetTypeIdStringToHumanoidDescriptionPropEntry then
						if ConstantsModule.BODY_PART_NAME_TO_ENUM[AssetTypeIdStringToHumanoidDescriptionPropEntry] then
							local BodyPartDescription = Instance.new("BodyPartDescription")
							BodyPartDescription.AssetId = List1[1]
							BodyPartDescription.Parent = HumanoidDescription
							BodyPartDescription.BodyPart = ConstantsModule.BODY_PART_NAME_TO_ENUM[AssetTypeIdStringToHumanoidDescriptionPropEntry]
							
							if i == ConstantsModule.ASSET_TYPE_NAME_TO_ID_STRING.DynamicHead then
								HeadShape = nil
								
								for _, Value in List1 do
									EquippedAssetEntry = EquippedAsset[Value]
									
									if FFlagHeadRefinementFacialAnimationToggle and EquippedAssetEntry and EquippedAssetEntry.staticFacialAnimation ~= nil then
										StaticFacialAnimation = EquippedAssetEntry.staticFacialAnimation
									end
									if EquippedAssetEntry and EquippedAssetEntry.headShape then
										HeadShape = if EquippedAssetEntry.headShape == "Default" then nil else EquippedAssetEntry.headShape
										break
									end
								end
								if HeadShape then
									BodyPartDescription.HeadShape = HeadShape
								end
							end
						else
							HumanoidDescription[AssetTypeIdStringToHumanoidDescriptionPropEntry] = Joined
						end
					elseif i ~= ConstantsModule.ASSET_TYPE_NAME_TO_ID_STRING.Gear and not IsMakeupAssetTypeModule(i) and (not FFlagAXSpawnEffectSaveRoundTrip or not IsSpawnEffectAssetTypeModule(i)) then
						MutedErrorFunction(string.format("assetTypeId: %s not recognized as member of humanoidDescription", (tostring(i))))
					end
				end
			end
		end
		HumanoidDescription:SetAccessories(List, true)
		SetMakeupDescriptionsModule(HumanoidDescription, EquippedAssets)
		
		if FFlagHeadRefinementFacialAnimationToggle and StaticFacialAnimation ~= nil then
			HumanoidDescription[ConstantsModule.STATIC_FACIAL_ANIMATION] = StaticFacialAnimation
		end
	end
	if AvatarScales then
		for i, AvatarScale in AvatarScales do
			HumanoidDescription[HumanoidDescriptionScaleToName[i]] = AvatarScale
		end
	end
	SetHumanoidDescriptionColorsFromBodyColor3sModule(HumanoidDescription, p1.AvatarEditor.Character.BodyColor3s)
	
	return HumanoidDescription
end