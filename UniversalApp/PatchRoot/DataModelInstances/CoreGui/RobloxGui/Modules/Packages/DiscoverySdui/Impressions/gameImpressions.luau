local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiParseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiParseHelpers
local SafeParseBooleanModule = require(Parent.SduiBuilder.safeParseBoolean)
local FilterAndStringifyAnalyticsDataModule = require(DiscoverySdui.Analytics.filterAndStringifyAnalyticsData)
local t = {}
local Frozen = table.freeze({})

local function _(p1, p2)
	-- upvalues: SduiErrorsModule (copy)
	p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToLogGameImpressions, p2, p1.appPage)
end

return {
	handle = function(p1, Entry, p2, p3, StartRow, _)
		-- upvalues: Parent (copy), SduiErrorsModule (copy), Frozen (copy), FilterAndStringifyAnalyticsDataModule (copy), SafeParseBooleanModule (copy), t (copy), GetSduiParseHelpersFunction (copy)
		local ImpressionSendersModule = require(Parent.DiscoveryAnalytics.impressionSenders)
		local ToGameImpressionItemsModule = require(Parent.GameTile.toGameImpressionItems)
		
		if not p3 then
			p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToLogGameImpressions, {
				name = "SduiGameImpressionsHandler",
				message = "Missing collectionAnalyticsData"
			}, p1.appPage)
			
			return
		end
		local t1 = {}
		local Count = 0
		local P3 = p2 or Frozen
		for i, value in P3 do
			local Copy = table.clone(value)
			Copy.analyticsData = FilterAndStringifyAnalyticsDataModule(value)
			local SafeParseBooleanModuleResult = SafeParseBooleanModule(value.adFlag or false, p1, t)
			local SafeParseBooleanModuleResult1 = SafeParseBooleanModule(value.sponsoredGamePreviewVideoEligible or false, p1, t)
			
			if SafeParseBooleanModuleResult ~= nil then
				Copy.isSponsored = SafeParseBooleanModuleResult
			end
			if value.tileType ~= nil then
				Copy.gameCollectionItemTypeOverride = value.tileType
			end
			if SafeParseBooleanModuleResult1 ~= nil then
				Copy.sponsoredGamePreviewVideoEligible = SafeParseBooleanModuleResult1
			end
			t1[i] = Copy
			Count += 1
		end
		if #Entry == 0 or Count == 0 then
			p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToLogGameImpressions, {
				name = "SduiGameImpressionsHandler",
				message = `No entries to log: impressionIndexes={#Entry}, gameImpressionEntries={Count}`
			}, p1.appPage)
			
			return
		end
		local Entry1 = t1[Entry[1]]
		local GameImpressionItemsModule = ToGameImpressionItemsModule(Entry, t1)
		local ItemComponentType = if Entry1 then Entry1.itemComponentType else "unknown"
		
		if p1.appPage == "SearchPage" then
			ImpressionSendersModule.sendFromSearch(Entry, GameImpressionItemsModule, {
				eventContext = p1.appPage,
				searchFields = {
					searchUuid = p3.searchUuid,
					emphasisFlag = if p3.hasEmphasizedTile then 1 else 0,
					seeAllFlag = tonumber(p3.seeAllFlag) or 0,
					sortPos = p3.collectionPosition,
					gameSetTypeId = tostring(p3.collectionId)
				},
				itemsPerRow = p3.itemsPerRow,
				startRowNumber = StartRow,
				isGridTiles = p3.isWideTiles or false,
				componentType = ItemComponentType
			})
			
			return
		end
		if p1.appPage == "ExperienceDetail" or p1.appPage == "GameDetail" then
			ImpressionSendersModule.sendFromGameDetails(Entry, GameImpressionItemsModule, { refId = tostring(p3.refId) })
			
			return
		end
		if p3.seeAllFlag then
			ImpressionSendersModule.sendFromSeeAll(Entry, GameImpressionItemsModule, {
				eventContext = p1.appPage,
				gameSortId = tostring(p3.collectionId),
				gameSetTargetId = p3.gameSetTargetId,
				appliedFilters = p3.appliedFilters,
				isGridTiles = p3.isWideTiles or false
			})
			
			return
		else
			ImpressionSendersModule.sendFromTopicContents(Entry, GameImpressionItemsModule, {
				eventContext = p1.appPage,
				gameSortId = tostring(p3.collectionId),
				sortPos = p3.collectionPosition,
				startRow = StartRow,
				gameSetTargetId = p3.gameSetTargetId,
				itemsPerRow = p3.itemsPerRow,
				isGridTiles = p3.isWideTiles or false,
				componentType = ItemComponentType,
				appliedFilters = p3.appliedFilters,
				logFailure = function(p4)
					-- upvalues: GetSduiParseHelpersFunction (upval), p3 (copy), p1 (copy), ItemComponentType (copy), SduiErrorsModule (upval)
					p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToLogGameImpressions, {
						name = "SduiGameImpressionsHandler",
						componentType = ItemComponentType,
						message = `Failed to log game impressions. reason: {p4}. analyticsContext: {GetSduiParseHelpersFunction().stringifyValue(p3)}`
					}, p1.appPage)
				end,
				sortSubId = if p3.sortSubId then tostring(p3.sortSubId) else nil,
				sortAnalyticsData = FilterAndStringifyAnalyticsDataModule(p3)
			})
		end
	end
}