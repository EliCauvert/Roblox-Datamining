-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local TutilsModule = require(Parent.tutils)
local _ = require(AvatarExperienceSave.Context.AvatarSaveContext)
local FFlagAXBackgroundsPersistence = require(Parent.AvatarExperienceFlags).FFlagAXBackgroundsPersistence

local function filterEmptyDicts(Tbl)
	local Copy = table.clone(Tbl)
	
	for i, Value in Copy do
		if type(Value) == "table" and next(Value) == nil then
			Copy[i] = nil
		end
	end
	return Copy
end

local function deepEqualWithoutEmptyDicts(p1, p2)
	-- upvalues: filterEmptyDicts (copy), TutilsModule (copy)
	local FilterEmptyDictsResult = filterEmptyDicts(p1)
	
	return TutilsModule.deepEqual(FilterEmptyDictsResult, (filterEmptyDicts(p2)))
end

return function(p1, p2)
	-- upvalues: FFlagAXBackgroundsPersistence (copy), filterEmptyDicts (copy), TutilsModule (copy)
	local Equipped = p1.equipped
	local Equipped1 = p2.equipped
	local IsNotBackgroundAssetIdMatch = if FFlagAXBackgroundsPersistence then Equipped.BackgroundAssetId ~= Equipped1.BackgroundAssetId else nil
	local BodyColor3s = Equipped1.BodyColor3s
	local FilterEmptyDictsResult = filterEmptyDicts(Equipped.BodyColor3s)
	local IsNotAvatarTypeMatch = Equipped.AvatarType ~= Equipped1.AvatarType
	local AvatarScales = Equipped1.AvatarScales
	local FilterEmptyDictsResult1 = filterEmptyDicts(Equipped.AvatarScales)
	local Data = {
		BodyColors = not TutilsModule.deepEqual(FilterEmptyDictsResult, (filterEmptyDicts(BodyColor3s))),
		AvatarType = IsNotAvatarTypeMatch,
		Scales = not TutilsModule.deepEqual(FilterEmptyDictsResult1, (filterEmptyDicts(AvatarScales)))
	}
	local EquippedAssets = Equipped.EquippedAssets
	
	if EquippedAssets then
		local EquippedAssets1 = Equipped1.EquippedAssets
		local FilterEmptyDictsResult2 = filterEmptyDicts(Equipped.EquippedAssets)
		EquippedAssets = not TutilsModule.deepEqual(FilterEmptyDictsResult2, (filterEmptyDicts(EquippedAssets1)))
	end
	Data.Assets = EquippedAssets
	local SlotInfo = Equipped1.EquippedEmotes.slotInfo
	local FilterEmptyDictsResult3 = filterEmptyDicts(Equipped.EquippedEmotes.slotInfo)
	Data.Emotes = not TutilsModule.deepEqual(FilterEmptyDictsResult3, (filterEmptyDicts(SlotInfo)))
	Data.Background = IsNotBackgroundAssetIdMatch
	
	return Data
end