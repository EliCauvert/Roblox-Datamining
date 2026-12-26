-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local AXCommonModule = require(Parent.AXCommon)
local DashModule = require(Parent.Dash)
local MutedErrorFunction = require(Parent.Loggers).mutedError
local SafeAppStorageService = AXCommonModule.Lib.SafeAppStorageService
local GetLocalUserIdModule = require(script.Parent.getLocalUserId)
local GetFIntAXMaxRecentlyViewedSearchItemsModule = require(AvatarExperienceSearch.Flags.GetFIntAXMaxRecentlyViewedSearchItems)

local function getUserId() --[[ Line: 29 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: GetLocalUserIdModule (copy), Players (copy)
	return GetLocalUserIdModule(Players) or "defaultUserId"
end

local function getItems()
	-- upvalues: GetLocalUserIdModule (copy), Players (copy), SafeAppStorageService (copy), HttpService (copy), MutedErrorFunction (copy), getUserId (copy)
	local UserId = getUserId()
	local AXMarketplaceRecentlyViewedItemsItem = SafeAppStorageService.getItem("AXMarketplaceRecentlyViewedItems")
	
	if not AXMarketplaceRecentlyViewedItemsItem or AXMarketplaceRecentlyViewedItemsItem == "" then
		AXMarketplaceRecentlyViewedItemsItem = "{}"
	end
	local Items = {}
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), AXMarketplaceRecentlyViewedItemsItem (ref), UserId (copy), Items (ref)
		local Data = HttpService:JSONDecode(AXMarketplaceRecentlyViewedItemsItem)
		
		if Data.userId == UserId then
			Items = Data.items
		end
	end)
	
	if Success == false then
		MutedErrorFunction(`RecentlyViewedSearchItemsAppStorage getItems JSONDecode error: {Result}`)
	end
	return Items
end

local function removeItem(Id, ItemType)
	-- upvalues: getItems (copy), DashModule (copy)
	return DashModule.filter(getItems(), function(p1): boolean
		-- upvalues: Id (copy), ItemType (copy)
		return p1.id ~= Id or p1.itemType ~= ItemType
	end)
end

local function saveItems(FilterResult) --[[ Line: 72 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GetLocalUserIdModule (copy), Players (copy), HttpService (copy), SafeAppStorageService (copy), MutedErrorFunction (copy), getUserId (copy)
	local UserId = getUserId()
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), UserId (copy), FilterResult (copy), SafeAppStorageService (upval)
		local Json = HttpService:JSONEncode({ userId = UserId, items = FilterResult })
		SafeAppStorageService.setItem("AXMarketplaceRecentlyViewedItems", Json)
		SafeAppStorageService.flush()
	end)
	
	if Success == false then
		MutedErrorFunction(`RecentlyViewedSearchItemsAppStorage saveItems JSONEncode error: {Result}`)
	end
end

return {
	clearItems = function()
		-- upvalues: SafeAppStorageService (copy)
		SafeAppStorageService.setItem("AXMarketplaceRecentlyViewedItems", "{}")
		SafeAppStorageService.flush()
	end,
	getItems = function()
		-- upvalues: getItems (copy)
		return (getItems())
	end,
	removeItem = function(Id, ItemType)
		-- upvalues: getItems (copy), DashModule (copy), GetLocalUserIdModule (copy), Players (copy), HttpService (copy), SafeAppStorageService (copy), MutedErrorFunction (copy), getUserId (copy), saveItems (copy)
		local FilterResult = DashModule.filter(getItems(), function(p1): boolean
			-- upvalues: Id (copy), ItemType (copy)
			return p1.id ~= Id or p1.itemType ~= ItemType
		end)
		saveItems(FilterResult)
		return FilterResult
	end,
	addItem = function(Id, ItemType)
		-- upvalues: getItems (copy), DashModule (copy), GetFIntAXMaxRecentlyViewedSearchItemsModule (copy), GetLocalUserIdModule (copy), Players (copy), HttpService (copy), SafeAppStorageService (copy), MutedErrorFunction (copy), getUserId (copy), saveItems (copy)
		local FilterResult = DashModule.filter(getItems(), function(p1): boolean
			-- upvalues: Id (copy), ItemType (copy)
			return p1.id ~= Id or p1.itemType ~= ItemType
		end)
		table.insert(FilterResult, 1, { id = Id, itemType = ItemType })
		
		if GetFIntAXMaxRecentlyViewedSearchItemsModule() < #FilterResult then
			table.remove(FilterResult)
		end
		saveItems(FilterResult)
		return FilterResult
	end
}