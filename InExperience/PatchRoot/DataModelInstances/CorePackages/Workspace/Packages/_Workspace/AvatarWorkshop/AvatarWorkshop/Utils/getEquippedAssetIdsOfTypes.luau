-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarAssetTypeMappingsModule = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local AssetTypeToAccessoryType = AvatarAssetTypeMappingsModule.assetTypeToAccessoryType
local AssetTypeToMakeupType = AvatarAssetTypeMappingsModule.assetTypeToMakeupType
local GetPropertyAssetFunction = require(script.Parent.HumanoidDescriptionAssets).getPropertyAsset

local function getEquippedEmoteIds(HumanoidDescription)
	local Emotes = HumanoidDescription:GetEmotes()
	local EquippedEmotes = HumanoidDescription:GetEquippedEmotes()
	table.sort(EquippedEmotes, function(A, B): boolean
		return A.Slot < B.Slot
	end)
	local List = {}
	
	for _, EquippedEmote in EquippedEmotes do
		local Emote = Emotes[EquippedEmote.Name]
		
		if Emote then
			for _, Value in Emote do
				table.insert(List, Value)
			end
		end
	end
	return List
end

local function getEquippedMakeupIds(HumanoidDescription, p1, List)
	local List1 = {}
	
	for _, MakeupDescription in HumanoidDescription:GetChildren() do
		if MakeupDescription:IsA("MakeupDescription") and p1[MakeupDescription.MakeupType] then
			table.insert(List1, MakeupDescription)
		end
	end
	table.sort(List1, function(A, B): boolean
		return if A.Order == B.Order then A.AssetId < B.AssetId else A.Order < B.Order
	end)
	
	for _, Value in List1 do
		table.insert(List, (tostring(Value.AssetId)))
	end
	return List
end

return function(p2, List)
	-- upvalues: AssetTypeToAccessoryType (copy), AssetTypeToMakeupType (copy), getEquippedMakeupIds (copy), getEquippedEmoteIds (copy), GetPropertyAssetFunction (copy)
	local HumanoidDescription = p2.humanoidDescription
	local List1 = {}
	local T = {}
	local T1 = {}
	
	for _, Value in List do
		local AssetTypeToAccessoryTypeEntry = AssetTypeToAccessoryType[Value]
		
		if AssetTypeToAccessoryTypeEntry then
			T[AssetTypeToAccessoryTypeEntry] = true
		end
		local AssetTypeToMakeupTypeEntry = AssetTypeToMakeupType[Value]
		
		if AssetTypeToMakeupTypeEntry then
			T1[AssetTypeToMakeupTypeEntry] = true
		end
	end
	if next(T) ~= nil then
		for _, Accessory in HumanoidDescription:GetAccessories(true) do
			if T[Accessory.AccessoryType] then
				table.insert(List1, (tostring(Accessory.AssetId)))
			end
		end
	end
	if next(T1) ~= nil then
		List1 = getEquippedMakeupIds(HumanoidDescription, T1, List1)
	end
	for _, AvatarAssetType in List do
		if AvatarAssetType ~= Enum.AvatarAssetType.Gear then
			if AvatarAssetType ~= Enum.AvatarAssetType.EmoteAnimation then
				local PropertyAsset = GetPropertyAssetFunction(HumanoidDescription, AvatarAssetType)
				
				if PropertyAsset and PropertyAsset ~= 0 and not table.find(List1, (tostring(PropertyAsset))) then
					table.insert(List1, (tostring(PropertyAsset)))
				end
				continue
			end
			for _, Value in getEquippedEmoteIds(HumanoidDescription) do
				table.insert(List1, (tostring(Value)))
			end
		elseif p2.gearId then
			table.insert(List1, (tostring(p2.gearId)))
		end
	end
	return List1
end