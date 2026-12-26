-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local HttpService = game:GetService("HttpService")
local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local InventorySearchConstantsModule = require(AvatarExperienceSlotBasedEditor.InventorySearchConstants)
local _ = require(AvatarExperienceSlotBasedEditor.Types)
local InventorySearchSortOptionModule = require(AvatarExperienceSlotBasedEditor.Enums.InventorySearchSortOption)

local function isSortOption(p1): boolean
	-- upvalues: InventorySearchSortOptionModule (copy)
	for _, Value in InventorySearchSortOptionModule do
		if Value == p1 then
			return true
		end
	end
	return false
end

local function isPositiveInteger(A: number): boolean
	return type(A) == "number" and A >= 1 and A % 1 == 0
end

return function(ItemSubTypes)
	-- upvalues: InventorySearchSortOptionModule (copy), InventorySearchConstantsModule (copy), HttpService (copy)
	if type(ItemSubTypes.query) ~= "string" then
		return nil
	end
	local Match: string? = string.match(ItemSubTypes.query, "^%s*(.-)%s*$")
	
	if Match == "" then
		return nil
	end
	if not utf8.len(Match) then
		return nil
	end
	local SortOption = ItemSubTypes.sortOption or InventorySearchSortOptionModule.Relevance
	local Flag = false
	
	for _, Value in InventorySearchSortOptionModule do
		if Value == SortOption then
			Flag = true
			break
		end
	end
	if not Flag then
		return nil
	end
	local Data = { query = Match, sortOption = SortOption }
	local ItemCategories = ItemSubTypes.itemCategories
	
	if ItemCategories ~= nil then
		if #ItemCategories == 0 then
			return nil
		end
		for i, ItemCategory in ItemCategories do
			local SearchableSubtypesByItemTypeEntry = InventorySearchConstantsModule.SearchableSubtypesByItemType[ItemCategory.itemType]
			
			if not SearchableSubtypesByItemTypeEntry or not SearchableSubtypesByItemTypeEntry[ItemCategory.itemSubType] then
				return nil
			end
			local IDelta = i - 1
			Data[`itemCategories[{IDelta}].itemType`] = ItemCategory.itemType
			Data[`itemCategories[{IDelta}].itemSubType`] = ItemCategory.itemSubType
		end
	end
	if ItemSubTypes.pageLimit ~= nil then
		local PageLimit: number = ItemSubTypes.pageLimit
		
		if type(PageLimit) == "number" and (PageLimit >= 1 and PageLimit % 1 == 0) and not (InventorySearchConstantsModule.MaxPageLimit < ItemSubTypes.pageLimit) then
			Data.pageLimit = ItemSubTypes.pageLimit
		else
			return nil
		end
	end
	if ItemSubTypes.pageToken ~= nil and ItemSubTypes.pageToken ~= "" then
		Data.pageToken = ItemSubTypes.pageToken
	end
	local T = {}
	
	for i, Entry in Data do
		T[i] = HttpService:UrlEncode((tostring(Entry)))
	end
	return T
end