-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.4ms ]]

local Parent = script:FindFirstAncestor("Home").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local HomeOmniFeedCache = require(Parent.DiscoveryUtils).HomeOmniFeedCache
local GetSduiTemplateStoreFunction = require(Parent.SduiSharedUtilities).getSduiTemplateStore
local FFlagSduiUniverseItemConnectionsPlayed = require(Parent.SharedFlags).FFlagSduiUniverseItemConnectionsPlayed
local Config = { universe = { "player_count" } }
local List = if FFlagSduiUniverseItemConnectionsPlayed then {
	"connection_played_display_name",
	"connection_played_num_others",
	"connection_played_total_count"
} else nil

local function cloneMessage(Tbl)
	return table.clone(Tbl)
end

local function readInputValue(InputData) --[[ Line: 63 | Recovered 5 calls inlined by the compiler ]]
	local Kind = if InputData == nil then nil else InputData.kind
	
	return if Kind == nil then nil else Kind.value
end

local function replaceInputValue(Tbl, Value) --[[ Line: 69 | Recovered 2 calls inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	Copy.kind = { type = Tbl.kind.type, value = Value }
	
	return Copy
end

local function isFeed(p1): boolean --[[ Line: 75 | Recovered 2 calls inlined by the compiler ]]
	return type(p1) == "table" and type(p1.entry_map) == "table"
end

local function itemListFields(List)
	local List1 = {}
	
	for i, Value in List do
		if type(Value) == "table" and #Value > 0 and type(Value[1]) == "table" then
			table.insert(List1, i)
		end
	end
	table.sort(List1)
	
	return List1
end

local function readPoolId(p1) --[[ Line: 98 | Recovered 2 calls inlined by the compiler ]]
	local PoolId = p1.pool_id
	
	return if type(PoolId) == "string" and PoolId ~= "" then PoolId else nil
end

local function hasViewerScopedItemField(p1): boolean
	-- upvalues: List (copy)
	for _, Value in List do
		if p1[Value] ~= nil then
			return true
		end
	end
	return false
end

local function clearViewerFields(Tbl) --[[ Line: 115 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: List (copy)
	local Flag = false
	
	for _, Value in List do
		if Tbl[Value] ~= nil then
			Flag = true
			break
		end
	end
	if not Flag then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	
	for _, Value1 in List do
		Copy[Value1] = nil
	end
	return Copy
end

local function clearItemViewerFields(Tbl)
	-- upvalues: List (copy), clearViewerFields (copy)
	if type(Tbl) ~= "table" then
		return Tbl
	end
	local Kind = Tbl.kind
	
	if type(Kind) == "table" and type(Kind.value) == "table" then
		local Value = Kind.value
		local ClearViewerFieldsResult = clearViewerFields(Value)
		if ClearViewerFieldsResult == Kind.value then
			return Tbl
		else
			local Copy = table.clone(Tbl)
			Copy.kind = { type = Kind.type, value = ClearViewerFieldsResult }
			
			return Copy
		end
	else
		local Flag = false
		
		for _, Value in List do
			if Tbl[Value] ~= nil then
				Flag = true
				break
			end
		end
		if not Flag then
			return Tbl
		end
		local Copy = table.clone(Tbl)
		
		for _, Value1 in List do
			Copy[Value1] = nil
		end
		return Copy
	end
end

local function takeItems(Items, Largest: number)
	-- upvalues: FFlagSduiUniverseItemConnectionsPlayed (copy), clearItemViewerFields (copy)
	local T = {}
	
	if Items == nil then
		return T
	end
	for i = 1, math.min(#Items, Largest) do
		T[i] = if FFlagSduiUniverseItemConnectionsPlayed then clearItemViewerFields(Items[i]) else Items[i]
	end
	return T
end

local function readSortId(p2, p3) --[[ Line: 168 | Recovered 2 calls inlined by the compiler ]]
	local SortId = p3.sort_id
	
	if SortId == nil or SortId == "" then
		warn(`Home SDUI cache entry "{p8}" has no sort_id; using its identifier`)
		
		return p2
	else
		return (tostring(SortId))
	end
end

local function collectReferencedKeys(List, p2)
	-- upvalues: collectReferencedKeys (copy)
	local ValueType = type(List)
	
	if ValueType == "table" then
		for _, Value in List do
			collectReferencedKeys(Value, p2)
		end
	elseif ValueType == "string" or ValueType == "number" then
		p2[tostring(List)] = true
	end
end

local function filterOrder(EntryOrder, Entry_map)
	local List = {}
	
	if EntryOrder == nil then
		return List
	end
	for _, Value in EntryOrder do
		if Entry_map[Value] ~= nil then
			table.insert(List, Value)
		end
	end
	return List
end

local function filterOrderMap(EntryOrderMap, Entry_map)
	-- upvalues: filterOrder (copy)
	local T = {}
	
	if EntryOrderMap == nil then
		return T
	end
	for i, Value in EntryOrderMap do
		local FilterOrderResult = filterOrder(Value.items, Entry_map)
		
		if #FilterOrderResult > 0 then
			local Copy = table.clone(Value)
			Copy.items = FilterOrderResult
			T[i] = Copy
		end
	end
	return T
end

local function pruneFeed(Tbl, TopicIdToNumCacheItems)
	-- upvalues: itemListFields (copy), takeItems (copy), filterOrder (copy), filterOrderMap (copy), readSortId (copy), readInputValue (copy), readPoolId (copy), replaceInputValue (copy)
	local Entry_map = {}
	local Content_pools = {}
	local List = {}
	local T = {}
	
	if Tbl.entry_order ~= nil then
		for _, Value in Tbl.entry_order do
			if not T[Value] then
				T[Value] = true
				table.insert(List, Value)
			end
		end
	end
	local List1 = {}
	
	for i in Tbl.entry_map do
		if not T[i] then
			T[i] = true
			table.insert(List1, i)
		end
	end
	table.sort(List1)
	
	for _, Value in List1 do
		table.insert(List, Value)
	end
	for _, Value1 in List do
		local Entry = Tbl.entry_map[Value1]
		
		if Entry ~= nil then
			local InputData = Entry.input_data
			local InputValue = readInputValue(InputData)
			
			if type(InputValue) == "table" then
				local PoolId = readPoolId(InputValue)
				local ItemListFieldsResult = itemListFields(InputValue)
				
				if PoolId ~= nil or #ItemListFieldsResult ~= 0 then
					local SortId: string = readSortId(Value1, InputValue)
					local TopicIdToNumCacheItem = TopicIdToNumCacheItems[SortId]
					
					if TopicIdToNumCacheItem ~= nil then
						local Copy = table.clone(InputValue)
						
						if PoolId ~= nil then
							local ContentPool = (Tbl.content_pools or {})[PoolId]
							
							if ContentPool ~= nil then
								if Content_pools[PoolId] == nil then
									local Copy1 = table.clone(ContentPool)
									Copy1.items = takeItems(ContentPool.items, (math.max(TopicIdToNumCacheItem.cap - TopicIdToNumCacheItem.count, 0)))
									TopicIdToNumCacheItem.count += #Copy1.items
									Content_pools[PoolId] = Copy1
								end
							else
								continue
							end
						else
							for _, Value2 in ItemListFieldsResult do
								local TakeItemsResult = takeItems(InputValue[Value2], (math.max(TopicIdToNumCacheItem.cap - TopicIdToNumCacheItem.count, 0)))
								TopicIdToNumCacheItem.count += #TakeItemsResult
								Copy[Value2] = TakeItemsResult
							end
						end
						local Copy2 = table.clone(Entry)
						local InputData1 = Entry.input_data
						Copy2.input_data = replaceInputValue(InputData1, Copy)
						Entry_map[Value1] = Copy2
					end
				end
			end
		end
	end
	if next(Entry_map) == nil then
		return nil
	end
	local Copy = table.clone(Tbl)
	Copy.entry_map = Entry_map
	
	if Tbl.content_pools ~= nil then
		Copy.content_pools = Content_pools
	end
	if Tbl.entry_order ~= nil then
		Copy.entry_order = filterOrder(Tbl.entry_order, Entry_map)
	end
	if Tbl.entry_order_map ~= nil then
		Copy.entry_order_map = filterOrderMap(Tbl.entry_order_map, Entry_map)
	end
	return Copy
end

local function pruneHydration(Tbl, p3)
	-- upvalues: Config (copy)
	if Tbl == nil then
		return nil
	end
	local Copy = table.clone(Tbl)
	
	for i, Value in Tbl do
		if type(Value) == "table" then
			local Setting = Config[i]
			local T = {}
			
			for i1, Value1 in Value do
				if type(Value1) == "table" and p3[tostring(i1)] then
					local Copy1 = table.clone(Value1)
					
					if Setting ~= nil then
						for _, Value2 in Setting do
							Copy1[Value2] = nil
						end
					end
					T[i1] = Copy1
				end
			end
			Copy[i] = T
		end
	end
	return Copy
end

local function fillMissingTemplatesFromStore(p4)
	-- upvalues: GetSduiTemplateStoreFunction (copy), AppPage (copy), Parent (copy)
	local SduiTemplateStore = GetSduiTemplateStoreFunction()
	local CachedRobloxComponentToTemplateId = SduiTemplateStore.getCachedRobloxComponentToTemplateId(AppPage.Home)
	
	if next(CachedRobloxComponentToTemplateId) == nil then return end
	local Copy = table.clone(p4.templates or {})
	local TemplateEntry = require(Parent.ServiceContractsProto).apppageplatform.shared.template_entry.TemplateEntry
	
	for Roblox_component, Value in CachedRobloxComponentToTemplateId do
		if Copy[Value] == nil then
			local Template = SduiTemplateStore.getTemplate(Value)
			
			if Template ~= nil then
				Copy[Value] = TemplateEntry.new({ template = Template, roblox_component = Roblox_component })
			end
		end
	end
	p4.templates = Copy
end

return {
	buildSduiHomePageCachePayload = function(Tbl)
		-- upvalues: HomeOmniFeedCache (copy), pruneFeed (copy), collectReferencedKeys (copy), pruneHydration (copy), fillMissingTemplatesFromStore (copy), readInputValue (copy), replaceInputValue (copy), isFeed (copy)
		local TopicIdToNumCacheItems = HomeOmniFeedCache.getTopicIdToNumCacheItems()
		local T = {}
		local Page_entries = {}
		
		for _, Value in Tbl.page_entries or {} do
			local InputData = Value.input_data
			local InputValue = readInputValue(InputData)
			
			if isFeed(InputValue) then
				local PruneFeedResult = pruneFeed(InputValue, TopicIdToNumCacheItems)
				
				if PruneFeedResult ~= nil then
					local Copy = table.clone(Value)
					local InputData1 = Value.input_data
					Copy.input_data = replaceInputValue(InputData1, PruneFeedResult)
					table.insert(Page_entries, Copy)
					collectReferencedKeys(Copy, T)
				end
			end
		end
		if #Page_entries == 0 then
			return nil
		else
			local Copy = table.clone(Tbl)
			Copy.page_entries = Page_entries
			Copy.hydration_data = pruneHydration(Tbl.hydration_data, T)
			Copy.request_id = ""
			fillMissingTemplatesFromStore(Copy)
			
			return Copy
		end
	end,
	serializeSduiHomePageCache = function(p5)
		-- upvalues: Parent (copy)
		return require(Parent.ServiceContractsProto).proto.json.serializeBuffer(p5:encode())
	end,
	deserializeSduiHomePageCache = function(p5)
		-- upvalues: Parent (copy)
		if p5 == nil then
			return nil
		else
			local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
			
			return ServiceContractsProtoModule.apppageplatform.home.home_page.HomePageResponse.decode((ServiceContractsProtoModule.proto.json.deserializeBuffer(p5)))
		end
	end,
	getSduiHomePageItemsForSortId = function(p5)
		-- upvalues: HomeOmniFeedCache (copy), Parent (copy), itemListFields (copy), readSortId (copy), readInputValue (copy), readPoolId (copy), isFeed (copy)
		local CachedSduiHomePageData = HomeOmniFeedCache.getCachedSduiHomePageData()
		local DecodeResult = nil
		
		if CachedSduiHomePageData == nil then
			DecodeResult = nil
		else
			local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
			DecodeResult = ServiceContractsProtoModule.apppageplatform.home.home_page.HomePageResponse.decode((ServiceContractsProtoModule.proto.json.deserializeBuffer(CachedSduiHomePageData)))
		end
		if DecodeResult == nil then
			return nil
		end
		local InputValue1 = nil
		local InputValue = nil
		local PoolId = nil
		local ItemListFieldsResult = nil
		for _, PageEntry in DecodeResult.page_entries do
			local InputData = PageEntry.input_data
			InputValue = readInputValue(InputData)
			
			if isFeed(InputValue) then
				for i, Value in InputValue.entry_map do
					local InputData1 = Value.input_data
					InputValue1 = readInputValue(InputData1)
					
					if type(InputValue1) == "table" then
						PoolId = readPoolId(InputValue1)
						ItemListFieldsResult = itemListFields(InputValue1)
						
						if PoolId ~= nil or #ItemListFieldsResult ~= 0 then
							local SortId: string = readSortId(i, InputValue1)
							if SortId == p5 then
								if PoolId == nil then
									return InputValue1[ItemListFieldsResult[1]]
								end
								local List = {}
								
								for _, Value1 in ((InputValue.content_pools or {})[PoolId] or {}).items or {} do
									local InputValue2 = readInputValue(Value1)
									
									if InputValue2 ~= nil then
										table.insert(List, InputValue2)
									end
								end
								return List
							end
						end
					end
				end
			end
		end
		return nil
	end
}