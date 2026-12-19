local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)
local GetSduiParseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiParseHelpers
local SafeParseBooleanModule = require(Parent.SduiBuilder.safeParseBoolean)
local Frozen = table.freeze({})

return function(Entry, p1, p2, p3, p4, StartRow, p5, Callback: (any, any, any, any, any) -> (), ItemsPerRow, Name)
	-- upvalues: Parent (copy), Frozen (copy), SafeParseBooleanModule (copy), FindAnalyticsFieldInAncestorsModule (copy), GetSduiParseHelpersFunction (copy), SduiErrorsModule (copy)
	local ImpressionSendersModule = require(Parent.DiscoveryAnalytics.impressionSenders)
	local ToGameImpressionItemsModule = require(Parent.GameTile.toGameImpressionItems)
	local t = {}
	local Count = 0
	local P0 = p1 or Frozen
	for i, value in P0 do
		local Copy = table.clone(value)
		local SafeParseBooleanModuleResult = SafeParseBooleanModule(value.adFlag or false, p5, p3)
		local SafeParseBooleanModuleResult1 = SafeParseBooleanModule(value.sponsoredGamePreviewVideoEligible or false, p5, p3)
		
		if SafeParseBooleanModuleResult ~= nil then
			Copy.isSponsored = SafeParseBooleanModuleResult
		end
		if value.tileType ~= nil then
			Copy.gameCollectionItemTypeOverride = value.tileType
		end
		if SafeParseBooleanModuleResult1 ~= nil then
			Copy.sponsoredGamePreviewVideoEligible = SafeParseBooleanModuleResult1
		end
		t[i] = Copy
		Count += 1
	end
	if Count == 0 or #Entry == 0 then return end
	local Entry1 = t[Entry[1]]
	local ItemComponentType = Entry1 and Entry1.itemComponentType or "unknown"
	local v1: boolean? = nil
	local v2 = p2[Entry[1]]
	
	if v2 then
		local ComponentType = v2.componentType
		local IsTile: boolean = ComponentType == "Tile" or ComponentType == "GameTile"
		local v3: boolean = v2.props and (v2.props.imageAspectRatio or 0) > 1
		v1 = IsTile and v3
	end
	local SortSubId = FindAnalyticsFieldInAncestorsModule("sortSubId", p3)
	
	if Callback then
		Callback(Entry, t, p4.itemsPerRow, StartRow, v1)
		
		return
	end
	local GameImpressionItemsModule = ToGameImpressionItemsModule(Entry, t)
	
	if p5.appPage == "SearchPage" then
		ImpressionSendersModule.sendFromSearch(Entry, GameImpressionItemsModule, {
			eventContext = p5.appPage,
			searchFields = {
				emphasisFlag = 0,
				seeAllFlag = 0,
				searchUuid = FindAnalyticsFieldInAncestorsModule("searchUuid", p3),
				sortPos = p4.collectionPosition,
				gameSetTypeId = tostring(p4.collectionId)
			},
			itemsPerRow = ItemsPerRow,
			startRowNumber = StartRow,
			isGridTiles = v1 or false,
			componentType = ItemComponentType
		})
		
		return
	end
	if p5.appPage == "ExperienceDetail" or p5.appPage == "GameDetail" then
		ImpressionSendersModule.sendFromGameDetails(Entry, GameImpressionItemsModule, { refId = tostring(p4.refId) })
		
		return
	else
		ImpressionSendersModule.sendFromTopicContents(Entry, GameImpressionItemsModule, {
			eventContext = p5.appPage,
			gameSortId = tostring(p4.collectionId),
			sortPos = p4.collectionPosition,
			startRow = StartRow,
			itemsPerRow = ItemsPerRow,
			isGridTiles = v1 or false,
			componentType = ItemComponentType,
			logFailure = function(p6)
				-- upvalues: p3 (copy), GetSduiParseHelpersFunction (upval), p5 (copy), SduiErrorsModule (upval), ItemComponentType (copy), Name (copy)
				p5.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToLogGameImpressions, {
					componentType = ItemComponentType,
					name = Name,
					message = `Failed to log game impressions. reason: {p6}. analyticsContext: {if p3 then GetSduiParseHelpersFunction().stringifyValue(p3.analyticsData) else nil}`
				}, p5.appPage)
			end,
			sortSubId = if SortSubId then tostring(SortSubId) else nil
		})
	end
end