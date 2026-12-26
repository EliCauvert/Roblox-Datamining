-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CryoModule = require(Parent.Cryo)
local SendGameImpressions = require(Parent.GameCollections).SendGameImpressions
local _ = require(Parent.UnifiedLogging)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiBuilder = SduiCoreSystemModule.SduiBuilder
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiParsers = SduiCoreSystemModule.SduiParsers
local SduiParseHelpers = SduiCoreSystemModule.SduiParseHelpers
local FindAnalyticsFieldInAncestorsFunction = SduiCoreSystemModule.findAnalyticsFieldInAncestors
local AppPage = require(Parent.RobloxAppEnums).AppPage
local _ = require(Parent.DiscoveryTypes)
local FFlagSduiFixSearchTelemetry = require(Parent.SharedFlags).FFlagSduiFixSearchTelemetry
local FFlagLuaAppSponsoredGamePreviewVideo = require(Parent.SharedFlags).FFlagLuaAppSponsoredGamePreviewVideo
local FFlagLuaAppSduiPassSortSubId = require(Parent.SharedFlags).FFlagLuaAppSduiPassSortSubId
local T = {}

return function(Entry, p1, p2, p3, p4, p5, p6, Callback: (any, any, any, any, any) -> (), p7, Name)
	-- upvalues: FFlagSduiFixSearchTelemetry (copy), T (copy), CryoModule (copy), SduiParsers (copy), FFlagLuaAppSponsoredGamePreviewVideo (copy), SduiBuilder (copy), FFlagLuaAppSduiPassSortSubId (copy), FindAnalyticsFieldInAncestorsFunction (copy), AppPage (copy), SendGameImpressions (copy), SduiParseHelpers (copy), SduiErrors (copy)
	local JoinResults = {}
	local v1 = if FFlagSduiFixSearchTelemetry then 0 else nil
	
	for i, Value in p1 or T do
		local JoinResult = CryoModule.Dictionary.join(Value, {
			isSponsored = SduiParsers.safeParseBoolean(Value.adFlag or false, p6, p3),
			gameCollectionItemTypeOverride = if FFlagSduiFixSearchTelemetry then Value.tileType else nil,
			sponsoredGamePreviewVideoEligible = if FFlagLuaAppSponsoredGamePreviewVideo then SduiParsers.safeParseBoolean(Value.sponsoredGamePreviewVideoEligible or false, p6, p3) else nil
		})
		
		if FFlagSduiFixSearchTelemetry then
			JoinResults[i] = JoinResult
			v1 += 1
		else
			table.insert(JoinResults, JoinResult)
		end
	end
	if (if FFlagSduiFixSearchTelemetry then v1 else #JoinResults) > 0 and #Entry > 0 then
		local ItemComponentType = JoinResults[Entry[1]] and JoinResults[Entry[1]].itemComponentType or "unknown"
		local v2: boolean? = nil
		local v3 = p2[Entry[1]]
		
		if v3 then
			local ComponentType = SduiBuilder.getComponentType(v3, p6)
			local IsTile: boolean = ComponentType == "Tile" or ComponentType == "GameTile"
			local Enabled: boolean = v3.props and (v3.props.imageAspectRatio or 0) > 1
			v2 = IsTile and Enabled
		end
		local SortSubId = if FFlagLuaAppSduiPassSortSubId then FindAnalyticsFieldInAncestorsFunction("sortSubId", p3) else nil
		
		if Callback then
			Callback(Entry, JoinResults, p4.itemsPerRow, p5, v2)
			
			return
		end
		if p6.appPage == AppPage.SearchPage then
			SendGameImpressions.sendFromSearch(p6.dependencies.eventIngest, p6.dependencies.appAnalytics, Entry, JoinResults, p6.appPage, {
				emphasisFlag = 0,
				seeAllFlag = 0,
				searchUuid = FindAnalyticsFieldInAncestorsFunction("searchUuid", p3),
				sortPos = p4.collectionPosition,
				gameSetTypeId = tostring(p4.collectionId)
			}, p7, p5, v2 or false, ItemComponentType)
			
			return
		end
		if p6.appPage == AppPage.ExperienceDetail or p6.appPage == AppPage.GameDetail then
			SendGameImpressions.sendFromGameDetails(p6.dependencies.eventIngest, p6.dependencies.appAnalytics, Entry, JoinResults, (tostring(p4.refId)))
			
			return
		end
		SendGameImpressions.sendFromTopicContents(p6.dependencies.eventIngest, p6.dependencies.appAnalytics, Entry, JoinResults, p6.appPage, tostring(p4.collectionId), p4.collectionPosition, p5, nil, nil, p7, v2 or false, ItemComponentType, nil, nil, function(p8)
			-- upvalues: p3 (copy), SduiParseHelpers (upval), p6 (copy), SduiErrors (upval), ItemComponentType (copy), Name (copy)
			local StringifyValueResult = if p3 then SduiParseHelpers.stringifyValue(p3.analyticsData) else nil
			p6.dependencies.logger.reportError(SduiErrors.SduiErrorType.FailedToLogGameImpressions, {
				componentType = ItemComponentType,
				name = Name,
				message = `Failed to log game impressions. reason: {p8}. analyticsContext: {StringifyValueResult}`
			}, p6.appPage)
		end, if FFlagLuaAppSduiPassSortSubId and SortSubId then tostring(SortSubId) else nil)
	end
end