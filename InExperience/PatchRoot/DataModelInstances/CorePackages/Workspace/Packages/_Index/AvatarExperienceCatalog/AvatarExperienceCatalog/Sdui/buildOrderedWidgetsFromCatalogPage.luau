-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local DataHydrationModule = require(Parent.DataHydration)
local GetSduiApiStoreFunction = require(Parent.SduiSharedUtilities).getSduiApiStore
local _ = require(AvatarExperienceCatalog.Models.WidgetListInfo)

local function asLegacyContent(Content)
	if typeof(Content) ~= "table" then
		return {}
	end
	local List = {}
	
	for _, Value in Content do
		if typeof(Value) == "table" then
			table.insert(List, Value)
		end
	end
	return List
end

return function(p1, p2)
	-- upvalues: GetSduiApiStoreFunction (copy), DataHydrationModule (copy), asLegacyContent (copy)
	local List = {}
	local InputData = GetSduiApiStoreFunction().getInputData(p1, p2)
	
	if typeof(InputData) ~= "table" then
		return List
	end
	local EntryOrder = InputData.entry_order
	local EntryMap = InputData.entry_map
	
	if typeof(EntryOrder) ~= "table" or typeof(EntryMap) ~= "table" then
		return List
	end
	local MarketplaceCatalogSortStore = DataHydrationModule.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false)
	
	for _, Value in EntryOrder do
		if typeof(Value) == "string" and Value ~= "" then
			local Entry = EntryMap[Value]
			
			if typeof(Entry) == "table" then
				local Value1 = if typeof(Entry.input_data) == "table" and typeof(Entry.input_data.kind) == "table" and typeof(Entry.input_data.kind.value) == "table" then Entry.input_data.kind.value else nil
				local Id = if typeof(Value1) == "table" and typeof(Value1.id) == "string" then Value1.id else nil
				
				if Id ~= nil and Id ~= "" then
					local MarketplaceCatalogSort = MarketplaceCatalogSortStore.getMarketplaceCatalogSort(Id)
					local DataResult = if MarketplaceCatalogSort and MarketplaceCatalogSort.data then MarketplaceCatalogSort.data(false) else nil
					
					if DataResult then
						table.insert(List, {
							id = Id,
							type = DataResult.type,
							tagId = DataResult.tagId,
							content = asLegacyContent(DataResult.content)
						})
					else
						table.insert(List, { type = nil, tagId = nil, id = Id, content = {} })
					end
				end
			end
		end
	end
	return List
end