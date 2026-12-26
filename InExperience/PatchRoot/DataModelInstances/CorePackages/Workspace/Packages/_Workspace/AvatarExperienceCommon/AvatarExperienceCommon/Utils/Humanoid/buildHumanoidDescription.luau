-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local MutedErrorFunction = require(Parent.Loggers).mutedError
local ConstantsModule = require(AvatarExperienceCommon.Constants)
local FFlagAXSpawnEffectSaveRoundTrip = require(Parent.AvatarExperienceFlags).FFlagAXSpawnEffectSaveRoundTrip
local CreateHumanoidDescriptionAccessoryInfoModule = require(AvatarExperienceCommon.Utils.Humanoid.createHumanoidDescriptionAccessoryInfo)
local SetAvatarEffectDescriptionsModule = require(AvatarExperienceCommon.Utils.Humanoid.setAvatarEffectDescriptions)
local SetMakeupDescriptionsModule = require(AvatarExperienceCommon.Utils.Humanoid.setMakeupDescriptions)
local IsMakeupAssetTypeModule = require(AvatarExperienceCommon.Utils.isMakeupAssetType)
local IsSpawnEffectAssetTypeModule = require(AvatarExperienceCommon.Utils.isSpawnEffectAssetType)

local function applyCurrentAssets(HumanoidDescription, CurrentAssets)
	-- upvalues: ConstantsModule (copy), CreateHumanoidDescriptionAccessoryInfoModule (copy), IsMakeupAssetTypeModule (copy), FFlagAXSpawnEffectSaveRoundTrip (copy), IsSpawnEffectAssetTypeModule (copy), MutedErrorFunction (copy), SetMakeupDescriptionsModule (copy), SetAvatarEffectDescriptionsModule (copy)
	if CurrentAssets then
		local List = {}
		
		for i, CurrentAsset in CurrentAssets do
			local List1 = {}
			local AssetTypeToAccessoryTypeEntry = ConstantsModule.ASSET_TYPE_TO_ACCESSORY_TYPE[i]
			
			for i1, Value in CurrentAsset do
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
					HumanoidDescription[AssetTypeIdStringToHumanoidDescriptionPropEntry] = Joined
				elseif i ~= ConstantsModule.ASSET_TYPE_NAME_TO_ID_STRING.Gear and not IsMakeupAssetTypeModule(i) and (not FFlagAXSpawnEffectSaveRoundTrip or not IsSpawnEffectAssetTypeModule(i)) then
					MutedErrorFunction(string.format("assetTypeId: %s not recognized as member of humanoidDescription", (tostring(i))))
				end
			end
		end
		HumanoidDescription:SetAccessories(List, true)
		SetMakeupDescriptionsModule(HumanoidDescription, CurrentAssets)
		
		if FFlagAXSpawnEffectSaveRoundTrip then
			SetAvatarEffectDescriptionsModule(HumanoidDescription, CurrentAssets)
		end
	end
end

local function applyAvatarScales(HumanoidDescription, AvatarScales) --[[ Line: 69 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	if AvatarScales then
		for i, AvatarScale in AvatarScales do
			HumanoidDescription[ConstantsModule.HUMANOID_DESCRIPTION_SCALE_TO_NAME[i]] = AvatarScale
		end
	end
end

local function applyBodyColor3s(HumanoidDescription, BodyColor3s) --[[ Line: 79 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	if BodyColor3s then
		for i, BodyColor3 in BodyColor3s do
			HumanoidDescription[ConstantsModule.BODY_PART_FOR_SKIN_COLORING_ID_TO_HUMANOID_DESCRIPTION[i]] = BodyColor3
		end
	end
end

local function applyEmotes(HumanoidDescription, EmotesSlotInfo)
	if EmotesSlotInfo then
		local Emotes = {}
		local List = {}
		
		for _, Value in EmotesSlotInfo do
			Emotes[tostring(Value.assetId)] = { (tonumber(Value.assetId)) }
			table.insert(List, { Slot = Value.position, Name = tostring(Value.assetId) })
		end
		HumanoidDescription:SetEmotes(Emotes)
		HumanoidDescription:SetEquippedEmotes(List)
	end
end

return function(p1)
	-- upvalues: applyCurrentAssets (copy), ConstantsModule (copy), applyEmotes (copy), applyAvatarScales (copy), applyBodyColor3s (copy)
	local HumanoidDescription = Instance.new("HumanoidDescription")
	applyCurrentAssets(HumanoidDescription, p1.currentAssets)
	local AvatarScales = p1.avatarScales
	applyAvatarScales(HumanoidDescription, AvatarScales)
	local BodyColor3s = p1.bodyColor3s
	applyBodyColor3s(HumanoidDescription, BodyColor3s)
	applyEmotes(HumanoidDescription, p1.emotesSlotInfo)
	
	return HumanoidDescription
end