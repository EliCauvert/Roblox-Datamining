local SearchResults = script:FindFirstAncestor("SearchResults")
local Parent = SearchResults.Parent
local SearchResultsTelemetryModule = require(SearchResults.Generated.SearchResultsTelemetry)
local CalculateRowPositionFieldsModule = require(Parent.DiscoveryAnalytics.calculateRowPositionFields)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local GetActionTelemetryFieldValueModule = require(Parent.SduiBuilder.getActionTelemetryFieldValue)
local HttpService = game:GetService("HttpService")

local function _(p1)
	return if type(p1) == "number" then p1 else nil
end

local _ = function(p1, p2)
	return if type(p1) == "number" then p1 elseif p2 == -1 then nil else p2
end

return function(p1, p2, p3)
	-- upvalues: GetActionTelemetryFieldValueModule (copy), CalculateRowPositionFieldsModule (copy), SearchResultsTelemetryModule (copy), HttpService (copy), GetLocalizationStoreFunction (copy)
	local ProfileType = GetActionTelemetryFieldValueModule(p1, p2, "profileType")
	
	if ProfileType ~= nil and ProfileType ~= "User" then return end
	local PlayerId = GetActionTelemetryFieldValueModule(p1, p2, "playerId")
	
	if PlayerId ~= nil then
		local TilePos = GetActionTelemetryFieldValueModule(p1, p2, "tilePos") or GetActionTelemetryFieldValueModule(p1, p2, "itemPosition")
		local UserSearchSessionId = GetActionTelemetryFieldValueModule(p1, p2, "userSearchSessionId")
		local CollectionId = GetActionTelemetryFieldValueModule(p1, p2, "collectionId")
		local CollectionPosition = GetActionTelemetryFieldValueModule(p1, p2, "collectionPosition")
		local CollectionData = if p2 and p2.getCollectionData then p2:getCollectionData() else nil
		local TilePos1 = if type(TilePos) == "number" then TilePos else nil
		local ItemsPerRow = if CollectionData then CollectionData.itemsPerRow else nil
		local StartRowNumber = if CollectionData then CollectionData.startRowNumber else nil
		local RowPositionFieldsModule = CalculateRowPositionFieldsModule(TilePos1, if type(ItemsPerRow) == "number" then ItemsPerRow else nil, if type(StartRowNumber) == "number" then StartRowNumber else nil)
		local EventContext = GetActionTelemetryFieldValueModule(p1, p2, "eventContext")
		local ContentType = GetActionTelemetryFieldValueModule(p1, p2, "contentType")
		local PageContext = GetActionTelemetryFieldValueModule(p1, p2, "pageContext")
		local SendPlayerTileClickFunction: (any, any) -> () = SearchResultsTelemetryModule.sendPlayerTileClick
		local FeedRowNumber = GetActionTelemetryFieldValueModule(p1, p2, "feedRowNumber")
		local RowOnPage = RowPositionFieldsModule.rowOnPage
		local FeedRowNumber1 = if type(FeedRowNumber) == "number" then FeedRowNumber elseif RowOnPage == -1 then nil else RowOnPage
		local PositionInRow = GetActionTelemetryFieldValueModule(p1, p2, "positionInRow")
		local PositionInRow1 = RowPositionFieldsModule.positionInRow
		local PositionInRow2 = if type(PositionInRow) == "number" then PositionInRow elseif PositionInRow1 == -1 then nil else PositionInRow1
		local RowInSort = GetActionTelemetryFieldValueModule(p1, p2, "rowInSort")
		local RowInSort1 = RowPositionFieldsModule.rowInSort
		SendPlayerTileClickFunction(if type(EventContext) == "string" then EventContext else "playerSearch", {
			actionType = "OpenProfile",
			playerId = tostring(PlayerId),
			tilePos = TilePos1,
			contentType = if type(ContentType) == "string" then ContentType else "User",
			pageContext = if type(PageContext) == "string" then PageContext else p3.appPage,
			interactionUuid = HttpService:GenerateGUID(false),
			locale = GetLocalizationStoreFunction().getLocaleId(false),
			userSearchSessionId = if UserSearchSessionId == nil then nil else tostring(UserSearchSessionId),
			feedRowNumber = FeedRowNumber1,
			positionInRow = PositionInRow2,
			rowInSort = if type(RowInSort) == "number" then RowInSort elseif RowInSort1 == -1 then nil else RowInSort1,
			sortId = if CollectionId == nil then nil else tostring(CollectionId),
			sortPosition = if type(CollectionPosition) == "number" then CollectionPosition else nil
		})
		
		return
	end
end