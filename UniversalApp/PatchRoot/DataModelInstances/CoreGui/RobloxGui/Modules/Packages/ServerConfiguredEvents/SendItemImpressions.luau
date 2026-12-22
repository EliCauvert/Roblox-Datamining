local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local DeviceIdsModule = require(Parent.Data.DeviceIds)
local AssertFunction = require(Parent.ArgCheck.argCheck).assert
local BuildItemMetadataFieldsModule = require(ServerConfiguredEvents.buildItemMetadataFields)
local ItemImpressionsAnalyticsModule = require(ServerConfiguredEvents.ItemImpressionsAnalytics)
local JoinFlatMapsModule = require(ServerConfiguredEvents.joinFlatMaps)
local SduiCustomImpressionsAnalyticsModule = require(ServerConfiguredEvents.SduiCustomImpressionsAnalytics)

local function buildItemImpressionsFields(EntryIndexes, p1, ContentType, p2: number, CollectionPosition, CollectionId, TotalNumberOfItems, CollectionComponentType, p3: number)
	-- upvalues: Parent (copy), AssertFunction (copy)
	local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
	local List = {}
	local List1 = {}
	local List2 = {}
	local List3 = {}
	local List4 = {}
	local List5 = {}
	
	for _, entryIndex in EntryIndexes do
		local v1 = if p1 then p1[entryIndex] else nil
		
		if v1 == nil then
			DiscoveryEventErrorAnalyticsModule.reportError("SendItemImpressionsEventNilEntry", `Entry at index {entryIndex} was nil when sending item impressions for collection {CollectionId}`, { entryIndex = entryIndex, collectionId = CollectionId })
			continue
		end
		table.insert(List, v1.id)
		table.insert(List1, entryIndex)
		table.insert(List3, entryIndex)
		local Ceiled = nil
		local EntryIndex = nil
		
		if p2 and p2 > 0 then
			Ceiled = math.ceil(entryIndex / p2)
			EntryIndex = entryIndex % p2
			
			if EntryIndex == 0 then
				EntryIndex = p2
			end
			table.insert(List2, Ceiled)
		else
			AssertFunction(p2 ~= 0)
			Ceiled = 1
			EntryIndex = entryIndex
		end
		if p3 then
			table.insert(List4, p3 + Ceiled - 1)
			table.insert(List5, EntryIndex)
		end
	end
	local CountList = #List
	AssertFunction(CountList == #List1)
	
	if #List2 > 0 then
		AssertFunction(CountList == #List2)
	end
	if #List4 > 0 then
		AssertFunction(CountList == #List4)
	end
	if #List5 > 0 then
		AssertFunction(CountList == #List5)
	end
	local config = {
		contentType = ContentType,
		itemIds = table.concat(List, ","),
		itemPositions = table.concat(List1, ","),
		positionsInTopic = table.concat(List3, ","),
		collectionPosition = CollectionPosition,
		collectionId = CollectionId,
		totalNumberOfItems = if TotalNumberOfItems then TotalNumberOfItems elseif p1 then #p1 else 0,
		collectionComponentType = CollectionComponentType
	}
	
	if #List2 > 0 then
		config.rowNumbers = table.concat(List2, ",")
	end
	if #List4 > 0 then
		config.feedRowNumbers = table.concat(List4, ",")
	end
	if #List5 > 0 then
		config.positionsInRow = table.concat(List5, ",")
	end
	return config
end

return {
	sendFromServerDrivenUi = function(p4, List, p5, p6, CollectionId, ContentType, p7, CollectionPosition, p8, p9)
		-- upvalues: buildItemImpressionsFields (copy), BuildItemMetadataFieldsModule (copy), JoinFlatMapsModule (copy), DeviceIdsModule (copy), SduiCustomImpressionsAnalyticsModule (copy), ItemImpressionsAnalyticsModule (copy)
		if not p4 or next(p4) == nil then return end
		if not List then return end
		local Flag = false
		
		for _ in List do
			Flag = true
			break
		end
		if not Flag then return end
		if not p5 then return end
		local ItemImpressionsFields = buildItemImpressionsFields(p4, List, ContentType, p7, CollectionPosition, CollectionId, p5.totalNumberOfItems, p5.collectionComponentType, p8)
		local JoinFlatMapsModuleResult = JoinFlatMapsModule({
			p5,
			(BuildItemMetadataFieldsModule(p4, List, CollectionId))
		})
		local MobileAdvertisingIdResult = DeviceIdsModule.mobileAdvertisingId()
		
		if MobileAdvertisingIdResult and MobileAdvertisingIdResult ~= "" then
			ItemImpressionsFields.mobileAdvertisingId = MobileAdvertisingIdResult
		end
		local CollectionId1 = if ItemImpressionsFields.collectionId == nil then JoinFlatMapsModuleResult.collectionId else ItemImpressionsFields.collectionId
		
		if type(CollectionId1) == "string" and type((tonumber(CollectionId1))) ~= "number" then
			ItemImpressionsFields.collectionIdStr = CollectionId1
			ItemImpressionsFields.collectionId = nil
			JoinFlatMapsModuleResult.collectionId = nil
		end
		if p9 then
			SduiCustomImpressionsAnalyticsModule.logCustomImpressions(p9, p6, JoinFlatMapsModule({ JoinFlatMapsModuleResult, ItemImpressionsFields }))
			
			return
		else
			ItemImpressionsAnalyticsModule.logItemImpressions(p6, ContentType, ItemImpressionsFields, JoinFlatMapsModuleResult)
		end
	end
}