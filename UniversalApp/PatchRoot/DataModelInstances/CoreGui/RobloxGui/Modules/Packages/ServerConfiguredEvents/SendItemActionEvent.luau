local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local DeviceIdsModule = require(Parent.Data.DeviceIds)
local CalculateRowPositionFieldsModule = require(Parent.DiscoveryAnalytics.calculateRowPositionFields)
local ItemActionAnalyticsModule = require(ServerConfiguredEvents.ItemActionAnalytics)
local JoinFlatMapsModule = require(ServerConfiguredEvents.joinFlatMaps)

local function buildItemActionFields(p1, EntryIndex, RowNumber, ContentType, CollectionPosition, CollectionId, TotalNumberOfItems, ActionType, CollectionComponentType, ItemComponentType, PositionInRow, FeedRowNumber)
	-- upvalues: Parent (copy)
	local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
	
	if p1 then
		return {
			collectionComponentType = CollectionComponentType,
			itemComponentType = ItemComponentType,
			collectionId = CollectionId,
			collectionPosition = CollectionPosition,
			totalNumberOfItems = TotalNumberOfItems,
			contentType = ContentType,
			itemId = p1.id,
			itemPosition = EntryIndex,
			positionInRow = PositionInRow,
			rowNumber = RowNumber,
			feedRowNumber = FeedRowNumber,
			positionInTopic = EntryIndex,
			actionType = ActionType
		}
	else
		DiscoveryEventErrorAnalyticsModule.reportError("SendItemActionEventNilEntry", `Entry at index {EntryIndex} was nil when sending item action event for collection {CollectionId}`, { entryIndex = EntryIndex, collectionId = CollectionId })
		
		return {}
	end
end

return {
	sendFromServerDrivenUi = function(p2, EntryIndex, p3, p4, CollectionId, ContentType, p5, CollectionPosition, TotalNumberOfItems, _, ActionType, p6, p7)
		-- upvalues: CalculateRowPositionFieldsModule (copy), buildItemActionFields (copy), JoinFlatMapsModule (copy), DeviceIdsModule (copy), ItemActionAnalyticsModule (copy)
		local RowPositionFieldsModule = CalculateRowPositionFieldsModule(EntryIndex, p5, p7)
		local ItemActionFields = buildItemActionFields(p2, EntryIndex, RowPositionFieldsModule.rowInSort, ContentType, CollectionPosition, CollectionId, TotalNumberOfItems, ActionType, p3.collectionComponentType, p2.itemComponentType, RowPositionFieldsModule.positionInRow, RowPositionFieldsModule.rowOnPage)
		local JoinFlatMapsModuleResult = JoinFlatMapsModule({ p3, p2, p6 or {} })
		local MobileAdvertisingIdResult = DeviceIdsModule.mobileAdvertisingId()
		
		if MobileAdvertisingIdResult and MobileAdvertisingIdResult ~= "" then
			ItemActionFields.mobileAdvertisingId = MobileAdvertisingIdResult
		end
		local CollectionId1 = if ItemActionFields.collectionId == nil then JoinFlatMapsModuleResult.collectionId else ItemActionFields.collectionId
		
		if type(CollectionId1) == "string" and type((tonumber(CollectionId1))) ~= "number" then
			ItemActionFields.collectionIdStr = CollectionId1
			ItemActionFields.collectionId = nil
			JoinFlatMapsModuleResult.collectionId = nil
		end
		ItemActionAnalyticsModule.logItemAction(p4, ContentType, ItemActionFields, JoinFlatMapsModuleResult)
	end
}