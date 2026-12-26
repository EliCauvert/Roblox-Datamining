-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpService = game:GetService("HttpService")
local AvatarExperienceModelModule = require(Parent.AvatarExperienceModel)
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local _ = require(script.Parent.AvatarInventoryStoreTypes)
local InventoryOutfitTypeToInventoryTypeId = AvatarExperienceModelModule.Constants.InventoryOutfitTypeToInventoryTypeId

local function parseAvatarInventoryResponse(p1)
	local AvatarInventoryItems = if typeof(p1) == "table" and typeof(p1.avatarInventoryItems) == "table" then p1.avatarInventoryItems else {}
	local NextPageToken = if typeof(p1) == "table" then p1.nextPageToken else nil
	
	return {
		items = AvatarInventoryItems,
		nextPageToken = if typeof(NextPageToken) == "string" and NextPageToken ~= "" then NextPageToken else nil
	}
end

local function buildQueryString(p1, Input)
	-- upvalues: HttpService (copy), InventoryOutfitTypeToInventoryTypeId (copy), HttpModule (copy)
	local Data = {
		pageLimit = p1.pageLimit or 25,
		sortOption = p1.sortOption or "recentAdded",
		pageToken = if Input then HttpService:UrlEncode(Input) else nil
	}
	local Count = 0
	
	local function addCategory(p2, p3)
		-- upvalues: Data (copy), Count (ref)
		Data[`itemCategories[{Count}].itemType`] = p2
		Data[`itemCategories[{Count}].itemSubType`] = p3
		Count += 1
	end
	
	for _, Value in p1.assetTypeIds or {} do
		Data[`itemCategories[{Count}].itemType`] = "asset"
		Data[`itemCategories[{Count}].itemSubType`] = Value
		Count += 1
	end
	for _, Value1 in p1.outfitInventoryTypes or {} do
		local InventoryOutfitTypeToInventoryTypeIdEntry = InventoryOutfitTypeToInventoryTypeId[Value1]
		
		if InventoryOutfitTypeToInventoryTypeIdEntry == nil then
			error(`AvatarInventory: unknown outfit inventory type {Value1}`)
		end
		Data[`itemCategories[{Count}].itemType`] = "outfit"
		Data[`itemCategories[{Count}].itemSubType`] = InventoryOutfitTypeToInventoryTypeIdEntry
		Count += 1
	end
	return HttpModule.Url:makeQueryString(Data)
end

return function(p2, p3, p4)
	-- upvalues: HttpModule (copy), HttpClientModule (copy), buildQueryString (copy), parseAvatarInventoryResponse (copy)
	local p5 = p4 or {}
	local FetchResult = HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "avatar.avatar-inventory.get",
		network = p5.network,
		url = `{string.gsub(p5.baseUrl or HttpModule.Url.AVATAR_URL, "/$", "")}/v1/avatar-inventory?{buildQueryString(p2, p3)}`,
		decode = parseAvatarInventoryResponse
	})
	
	return HttpClientModule.asPromise(FetchResult)
end