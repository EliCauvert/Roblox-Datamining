-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

local Home = script:FindFirstAncestor("Home")
local SduiSharedUtilitiesModule = require(Home.Parent.SduiSharedUtilities)
local HomeConstantsModule = require(Home.HomeConstants)
local HomeSortDetailConstantsModule = require(Home.HomeSortDetailPage.HomeSortDetailConstants)
local IsHomeSortDetailSortIncludedModule = require(Home.HomeSortDetailPage.isHomeSortDetailSortIncluded)

local function readSortInputData(FeedEntry) --[[ Line: 18 | Recovered 4 calls inlined by the compiler ]]
	if typeof(FeedEntry) == "table" then
		local InputData = FeedEntry.input_data
		local Kind = if typeof(InputData) == "table" then InputData.kind else nil
		
		return if typeof(Kind) == "table" and typeof(Kind.value) == "table" then Kind.value else nil
	else
		return nil
	end
end

local function readSortInputDataType(p1) --[[ Line: 30 | Recovered 3 calls inlined by the compiler ]]
	local InputData = if typeof(p1) == "table" then p1.input_data else nil
	local Kind = if typeof(InputData) == "table" then InputData.kind else nil
	
	return if typeof(Kind) == "table" and typeof(Kind.type) == "string" then Kind.type else nil
end

local function matchesSort(p1, p2): boolean --[[ Line: 36 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: IsHomeSortDetailSortIncludedModule (copy), readSortInputData (copy), readSortInputDataType (copy)
	local SortInputData = readSortInputData(p1)
	local Text = if SortInputData then tostring(SortInputData.sort_id) else nil
	local Flag = false
	
	if Text ~= nil then
		Flag = false
		
		if Text ~= "" then
			Flag = IsHomeSortDetailSortIncludedModule(Text, readSortInputDataType(p1)) and Text == p2
		end
	end
	return Flag
end

local function findFeedEntry(EntryOrder, EntryMap, p1, p2: number)
	-- upvalues: IsHomeSortDetailSortIncludedModule (copy), readSortInputData (copy), readSortInputDataType (copy), matchesSort (copy)
	if p2 ~= nil and p2 >= 1 and p2 % 1 == 0 then
		local EntryOrderEntry = EntryOrder[p2]
		local Entry = if EntryOrderEntry == nil then nil else EntryMap[EntryOrderEntry]
		if matchesSort(Entry, p1) then
			return EntryOrderEntry, Entry
		end
	end
	local Entry = nil
	for _, Value in EntryOrder do
		Entry = EntryMap[Value]
		if matchesSort(Entry, p1) then
			return Value, Entry
		end
	end
	return nil
end

local function selectHomeSortDetailFeedEntry(InputData, p3, p4)
	-- upvalues: findFeedEntry (copy), readSortInputData (copy)
	if typeof(InputData) ~= "table" then
		return nil
	end
	local EntryOrder = InputData.entry_order
	local EntryMap = InputData.entry_map
	
	if typeof(EntryOrder) ~= "table" or typeof(EntryMap) ~= "table" then
		return nil
	end
	local FeedEntry, FeedEntry2 = findFeedEntry(EntryOrder, EntryMap, p3, p4)
	
	if FeedEntry == nil or FeedEntry2 == nil then
		return nil
	end
	local RobloxComponent = FeedEntry2.roblox_component
	
	if typeof(RobloxComponent) ~= "string" or RobloxComponent == "" then
		return nil
	end
	local SortInputData = readSortInputData(FeedEntry2)
	return if SortInputData == nil then nil else {
		identifier = FeedEntry,
		feedEntry = FeedEntry2,
		inputData = SortInputData,
		contentPools = InputData.content_pools or {}
	}
end

local function buildVerticalFeedInputData(p3)
	-- upvalues: HomeSortDetailConstantsModule (copy)
	local Copy = table.clone(p3.inputData)
	Copy.entry_order = {
		HomeSortDetailConstantsModule.DropDownIdentifier,
		p3.identifier
	}
	Copy.entry_map = {
		[HomeSortDetailConstantsModule.DropDownIdentifier] = {
			roblox_component = HomeSortDetailConstantsModule.DropDownRobloxComponent
		},
		[p3.identifier] = p3.feedEntry
	}
	Copy.content_pools = p3.contentPools
	
	return Copy
end

local function getHomeInputData(p3, p4)
	-- upvalues: HomeConstantsModule (copy)
	local InputData = p3.getInputData(HomeConstantsModule.ConfigKey, HomeConstantsModule.ContentIdentifier, p4)
	
	if InputData == nil then
		return p3.getInputData(HomeConstantsModule.ConfigKey, nil, p4)
	else
		return InputData
	end
end

return function(p3, p4)
	-- upvalues: SduiSharedUtilitiesModule (copy), selectHomeSortDetailFeedEntry (copy), HomeConstantsModule (copy), HomeSortDetailConstantsModule (copy), buildVerticalFeedInputData (copy)
	if p3 == "" then
		return nil
	else
		local SduiApiStore = SduiSharedUtilitiesModule.getSduiApiStore()
		local InputData = SduiApiStore.getInputData(HomeConstantsModule.ConfigKey, HomeConstantsModule.ContentIdentifier, nil)
		
		return if selectHomeSortDetailFeedEntry(if InputData == nil then SduiApiStore.getInputData(HomeConstantsModule.ConfigKey, nil, nil) else InputData, p3, p4) == nil then nil else {
			robloxComponentType = HomeSortDetailConstantsModule.RobloxComponent,
			identifier = HomeSortDetailConstantsModule.Identifier,
			componentInputDataGetter = function(p5)
				-- upvalues: selectHomeSortDetailFeedEntry (upval), SduiApiStore (copy), HomeConstantsModule (upval), p3 (copy), p4 (copy), buildVerticalFeedInputData (upval)
				local InputData = SduiApiStore.getInputData(HomeConstantsModule.ConfigKey, HomeConstantsModule.ContentIdentifier, p5)
				local SelectHomeSortDetailFeedEntryResult = selectHomeSortDetailFeedEntry(if InputData == nil then SduiApiStore.getInputData(HomeConstantsModule.ConfigKey, nil, p5) else InputData, p3, p4)
				
				return if SelectHomeSortDetailFeedEntryResult then buildVerticalFeedInputData(SelectHomeSortDetailFeedEntryResult) else {}
			end
		}
	end
end