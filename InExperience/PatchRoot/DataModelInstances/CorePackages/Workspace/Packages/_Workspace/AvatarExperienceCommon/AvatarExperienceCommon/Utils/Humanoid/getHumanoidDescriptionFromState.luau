-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local MutedErrorFunction = require(Parent.Loggers).mutedError
local AssetTypeNameToIdString = require(AvatarExperienceCommon.Constants).ASSET_TYPE_NAME_TO_ID_STRING
local AssetTypeToAccessoryType = require(AvatarExperienceCommon.Constants).ASSET_TYPE_TO_ACCESSORY_TYPE
local AssetTypeIdStringToHumanoidDescriptionProp = require(AvatarExperienceCommon.Constants).ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP
local HumanoidDescriptionScaleToName = require(AvatarExperienceCommon.Constants).HUMANOID_DESCRIPTION_SCALE_TO_NAME
local SetHumanoidDescriptionColorsFromBodyColor3sModule = require(script.Parent.setHumanoidDescriptionColorsFromBodyColor3s)
local CreateHumanoidDescriptionAccessoryInfoModule = require(script.Parent.createHumanoidDescriptionAccessoryInfo)
local SetMakeupDescriptionsModule = require(script.Parent.setMakeupDescriptions)
local IsMakeupAssetTypeModule = require(AvatarExperienceCommon.Utils.isMakeupAssetType)
local IsSpawnEffectAssetTypeModule = require(AvatarExperienceCommon.Utils.isSpawnEffectAssetType)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXOutfitPageRevamp = AvatarExperienceFlagsModule.FFlagAXOutfitPageRevamp
local FFlagAXSpawnEffectSaveRoundTrip = AvatarExperienceFlagsModule.FFlagAXSpawnEffectSaveRoundTrip
local GetHumanoidDescriptionFromStateForOutfitTypeModule = require(AvatarExperienceCommon.Utils.Humanoid.getHumanoidDescriptionFromStateForOutfitType)

return function(p1)
	-- upvalues: FFlagAXOutfitPageRevamp (copy), GetHumanoidDescriptionFromStateForOutfitTypeModule (copy), AssetTypeToAccessoryType (copy), CreateHumanoidDescriptionAccessoryInfoModule (copy), AssetTypeIdStringToHumanoidDescriptionProp (copy), AssetTypeNameToIdString (copy), IsMakeupAssetTypeModule (copy), FFlagAXSpawnEffectSaveRoundTrip (copy), IsSpawnEffectAssetTypeModule (copy), MutedErrorFunction (copy), SetMakeupDescriptionsModule (copy), HumanoidDescriptionScaleToName (copy), SetHumanoidDescriptionColorsFromBodyColor3sModule (copy)
	local HumanoidDescriptionFromStateForOutfitTypeModule = nil
	if FFlagAXOutfitPageRevamp then
		HumanoidDescriptionFromStateForOutfitTypeModule = GetHumanoidDescriptionFromStateForOutfitTypeModule(p1, nil)
	else
		HumanoidDescriptionFromStateForOutfitTypeModule = Instance.new("HumanoidDescription")
		local EquippedAssets = p1.AvatarEditor.Character.EquippedAssets
		local AvatarScales = p1.AvatarEditor.Character.AvatarScales
		
		if EquippedAssets then
			local List1 = {}
			
			for i, EquippedAsset in EquippedAssets do
				local List2 = {}
				local AssetTypeToAccessoryTypeEntry = AssetTypeToAccessoryType[i]
				
				for i1, Value in EquippedAsset do
					if AssetTypeToAccessoryTypeEntry then
						table.insert(List1, CreateHumanoidDescriptionAccessoryInfoModule(i, i1, Value))
					else
						table.insert(List2, i1)
					end
				end
				if AssetTypeToAccessoryTypeEntry == nil and #List2 > 0 then
					local AssetTypeIdStringToHumanoidDescriptionPropEntry = AssetTypeIdStringToHumanoidDescriptionProp[i]
					local Joined = table.concat(List2, ",")
					
					if AssetTypeIdStringToHumanoidDescriptionPropEntry then
						HumanoidDescriptionFromStateForOutfitTypeModule[AssetTypeIdStringToHumanoidDescriptionPropEntry] = Joined
					elseif i ~= AssetTypeNameToIdString.Gear and not IsMakeupAssetTypeModule(i) and (not FFlagAXSpawnEffectSaveRoundTrip or not IsSpawnEffectAssetTypeModule(i)) then
						MutedErrorFunction(string.format("assetTypeId: %s not recognized as member of humanoidDescription", (tostring(i))))
					end
				end
			end
			HumanoidDescriptionFromStateForOutfitTypeModule:SetAccessories(List1, true)
			SetMakeupDescriptionsModule(HumanoidDescriptionFromStateForOutfitTypeModule, EquippedAssets)
		end
		if AvatarScales then
			for i, AvatarScale in AvatarScales do
				HumanoidDescriptionFromStateForOutfitTypeModule[HumanoidDescriptionScaleToName[i]] = AvatarScale
			end
		end
		SetHumanoidDescriptionColorsFromBodyColor3sModule(HumanoidDescriptionFromStateForOutfitTypeModule, p1.AvatarEditor.Character.BodyColor3s)
	end
	local Emotes = {}
	local List = {}
	
	for _, Value in p1.AvatarEditor.EquippedEmotes.slotInfo do
		Emotes[tostring(Value.assetId)] = { (tonumber(Value.assetId)) }
		table.insert(List, { Slot = Value.position, Name = tostring(Value.assetId) })
	end
	HumanoidDescriptionFromStateForOutfitTypeModule:SetEmotes(Emotes)
	HumanoidDescriptionFromStateForOutfitTypeModule:SetEquippedEmotes(List)
	
	return HumanoidDescriptionFromStateForOutfitTypeModule
end