-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local CryoModule = require(Parent.Cryo)
local SendGameImpressions = require(Parent.GameCollections).SendGameImpressions
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiParseHelpers = SduiCoreSystemModule.SduiParseHelpers
local SduiParsers = SduiCoreSystemModule.SduiParsers
local FFlagSduiSearchResultsPageEnabled = require(Parent.SharedFlags).FFlagSduiSearchResultsPageEnabled
local FFlagSduiFixSearchTelemetry = require(Parent.SharedFlags).FFlagSduiFixSearchTelemetry
local FFlagLuaAppSponsoredGamePreviewVideo = require(Parent.SharedFlags).FFlagLuaAppSponsoredGamePreviewVideo
local FFlagLuaAppSduiPassSortSubId = require(Parent.SharedFlags).FFlagLuaAppSduiPassSortSubId
local FFlagSduiForwardAnalyticsDataToGameClick = require(Parent.SharedFlags).FFlagSduiForwardAnalyticsDataToGameClick
local T = {}
local FilterAndStringifyAnalyticsDataModule = nil
FilterAndStringifyAnalyticsDataModule = if FFlagSduiForwardAnalyticsDataToGameClick then require(ServerDrivenUi.Analytics.filterAndStringifyAnalyticsData) else function(List)
	if not List or type(List) ~= "table" then
		return nil
	end
	local T = {}
	
	for i, Value in List do
		if type(i) == "string" and (type(Value) == "string" or type(Value) == "number" or type(Value) == "boolean") then
			T[i] = tostring(Value)
		end
	end
	return if next(T) then T else nil
end

return function(p1, Entry, p2, p3, p4)
	-- upvalues: SduiErrors (copy), FFlagSduiFixSearchTelemetry (copy), T (copy), CryoModule (copy), FilterAndStringifyAnalyticsDataModule (ref), SduiParsers (copy), FFlagLuaAppSponsoredGamePreviewVideo (copy), AppPage (copy), FFlagSduiSearchResultsPageEnabled (copy), SendGameImpressions (copy), SduiParseHelpers (copy), FFlagLuaAppSduiPassSortSubId (copy)
	if not p3 then
		p1.dependencies.logger.reportError(SduiErrors.SduiErrorType.FailedToLogGameImpressions, {
			name = "SduiGameImpressionsHandler",
			message = "Missing collectionAnalyticsData"
		}, p1.appPage)
		
		return
	end
	local JoinResults = {}
	local v1 = if FFlagSduiFixSearchTelemetry then 0 else nil
	
	for i, Value in p2 or T do
		local JoinResult = CryoModule.Dictionary.join(Value, {
			analyticsData = FilterAndStringifyAnalyticsDataModule(Value) or CryoModule.None,
			isSponsored = SduiParsers.safeParseBoolean(Value.adFlag or false, p1, T),
			gameCollectionItemTypeOverride = if FFlagSduiFixSearchTelemetry then Value.tileType else nil,
			sponsoredGamePreviewVideoEligible = if FFlagLuaAppSponsoredGamePreviewVideo then SduiParsers.safeParseBoolean(Value.sponsoredGamePreviewVideoEligible or false, p1, T) else nil
		})
		
		if FFlagSduiFixSearchTelemetry then
			JoinResults[i] = JoinResult
			v1 += 1
		else
			table.insert(JoinResults, JoinResult)
		end
	end
	if #Entry == 0 or (if FFlagSduiFixSearchTelemetry then v1 == 0 else #JoinResults == 0) then
		p1.dependencies.logger.reportError(SduiErrors.SduiErrorType.FailedToLogGameImpressions, {
			name = "SduiGameImpressionsHandler",
			message = `No entries to log: impressionIndexes={#Entry}, gameImpressionEntries={if FFlagSduiFixSearchTelemetry then v1 else #JoinResults}`
		}, p1.appPage)
		
		return
	end
	local JoinResult = JoinResults[Entry[1]]
	local ItemComponentType = if JoinResult then JoinResult.itemComponentType else "unknown"
	
	if p1.appPage == AppPage.SearchPage then
		SendGameImpressions.sendFromSearch(p1.dependencies.eventIngest, p1.dependencies.appAnalytics, Entry, JoinResults, p1.appPage, {
			searchUuid = p3.searchUuid,
			emphasisFlag = if FFlagSduiSearchResultsPageEnabled and p3.hasEmphasizedTile then 1 else 0,
			seeAllFlag = FFlagSduiSearchResultsPageEnabled and tonumber(p3.seeAllFlag) or 0,
			sortPos = p3.collectionPosition,
			gameSetTypeId = tostring(p3.collectionId)
		}, p3.itemsPerRow, p4, p3.isWideTiles or false, ItemComponentType)
		
		return
	end
	if p1.appPage == AppPage.ExperienceDetail or p1.appPage == AppPage.GameDetail then
		SendGameImpressions.sendFromGameDetails(p1.dependencies.eventIngest, p1.dependencies.appAnalytics, Entry, JoinResults, (tostring(p3.refId)))
		
		return
	end
	if p3.seeAllFlag then
		SendGameImpressions.sendFromSeeAll(p1.dependencies.eventIngest, p1.dependencies.appAnalytics, Entry, JoinResults, p1.appPage, tostring(p3.collectionId), p3.gameSetTargetId, nil, p3.appliedFilters, p3.isWideTiles or false)
	else
		SendGameImpressions.sendFromTopicContents(p1.dependencies.eventIngest, p1.dependencies.appAnalytics, Entry, JoinResults, p1.appPage, tostring(p3.collectionId), p3.collectionPosition, p4, p3.gameSetTargetId, nil, p3.itemsPerRow, p3.isWideTiles or false, ItemComponentType, p3.appliedFilters, nil, function(p5)
			-- upvalues: SduiParseHelpers (upval), p3 (copy), p1 (copy), SduiErrors (upval), ItemComponentType (copy)
			p1.dependencies.logger.reportError(SduiErrors.SduiErrorType.FailedToLogGameImpressions, {
				name = "SduiGameImpressionsHandler",
				componentType = ItemComponentType,
				message = `Failed to log game impressions. reason: {p5}. analyticsContext: {SduiParseHelpers.stringifyValue(p3)}`
			}, p1.appPage)
		end, if FFlagLuaAppSduiPassSortSubId and p3.sortSubId then tostring(p3.sortSubId) else nil, FilterAndStringifyAnalyticsDataModule(p3))
	end
end