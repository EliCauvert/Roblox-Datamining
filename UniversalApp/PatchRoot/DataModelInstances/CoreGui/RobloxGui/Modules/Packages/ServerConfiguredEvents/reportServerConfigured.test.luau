local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GameImpressionsTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.GameImpressionsTelemetry)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Tbl = require(Parent.Dev.HostDev.defaultHostFlags)()
Tbl.FFlagLuaAppItemEventsTelemetryServiceShadowTraffic = true
Tbl.FFlagUnifiedLoggingCoerceMetadataFieldValues = true
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
local ReportServerConfiguredActionModule = require(ServerConfiguredEvents.reportServerConfiguredAction)
local ReportServerConfiguredImpressionsModule = require(ServerConfiguredEvents.reportServerConfiguredImpressions)
local SduiCollectionAnalyticsBuilderModule = require(ServerConfiguredEvents.SduiCollectionAnalyticsBuilder)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiImpressionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiImpressionHandlerRegistry)
local ItemActionTelemetryModule = require(script.Parent.Generated.ItemActionTelemetry)
local ItemImpressionsTelemetryModule = require(script.Parent.Generated.ItemImpressionsTelemetry)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), Tbl (copy)
	v1 = Callback({ flags = Tbl })
end)

local function createSduiContext()
	-- upvalues: Jest (copy)
	return {
		appPage = "Home",
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
end

local function _()
	-- upvalues: v1 (ref)
	local EventNames = {}
	
	for _, value in v1.recorded.telemetry do
		table.insert(EventNames, value.config.eventName)
	end
	return EventNames
end

local Frozen = table.freeze({
	collectionId = 123,
	contentType = "Game",
	itemsPerRow = 2,
	collectionPosition = 2,
	totalNumberOfItems = 4,
	collectionComponentType = "CollectionGrid",
	startRowNumber = 3
})
DescribeFunction("reportServerConfiguredAction (the default action handler)", function()
	-- upvalues: BeforeEachFunction (copy), TelemetrySinkCheckModule (copy), ReportServerConfiguredActionModule (copy), ItFunction (copy), v1 (ref), createSduiContext (copy), Frozen (copy), ExpectFunction (copy), ItemActionTelemetryModule (copy), SduiErrorsModule (copy), SduiCollectionAnalyticsBuilderModule (copy)
	BeforeEachFunction(function()
		-- upvalues: TelemetrySinkCheckModule (upval)
		TelemetrySinkCheckModule.markInput()
	end)
	
	local function reportAction(p1, p2, p3)
		-- upvalues: ReportServerConfiguredActionModule (upval)
		ReportServerConfiguredActionModule(p1, p2, p3)
	end
	
	ItFunction("SHOULD send itemAction and itemActionShadow with lua-apps' fields", function()
		-- upvalues: v1 (upval), createSduiContext (upval), Frozen (upval), ReportServerConfiguredActionModule (upval), ExpectFunction (upval), ItemActionTelemetryModule (upval)
		v1.storageValues.MobileAdvertisingId = "advertising-1"
		local SduiContext = createSduiContext()
		ReportServerConfiguredActionModule(SduiContext, {
			actionType = "OpenGameDetails",
			actionParams = { source = "tile", isSponsored = true }
		}, {
			analyticsData = {
				id = "9",
				itemPosition = 3,
				itemComponentType = "GameTile"
			},
			ancestorAnalyticsData = { section = "top" },
			getCollectionData = function()
				-- upvalues: Frozen (upval)
				return Frozen
			end
		})
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			ItemActionTelemetryModule.eventNames.itemAction,
			ItemActionTelemetryModule.eventNames.itemActionShadow
		})
		local Data = v1.recorded.telemetry[1].data
		ExpectFunction(Data.eventContext).toBe("Home")
		ExpectFunction(Data.standardizedFields).toEqual({
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		})
		ExpectFunction(Data.legacyOverrideTargetForEventIngest).toEqual(ExpectFunction.any("string"))
		ExpectFunction(Data.customFields).toEqual({
			collectionId = 123,
			contentType = "Game",
			itemsPerRow = 2,
			collectionPosition = 2,
			totalNumberOfItems = 4,
			collectionComponentType = "CollectionGrid",
			startRowNumber = 3,
			section = "top",
			id = "9",
			itemComponentType = "GameTile",
			source = "tile",
			isSponsored = "true",
			itemId = "9",
			itemPosition = 3,
			positionInRow = 1,
			rowNumber = 2,
			feedRowNumber = 4,
			positionInTopic = 3,
			actionType = "OpenGameDetails",
			mobileAdvertisingId = "advertising-1",
			interactionUuid = ExpectFunction.any("string")
		})
		ExpectFunction(v1.recorded.telemetry[2].data.customFields).toEqual(Data.customFields)
		ExpectFunction(SduiContext.dependencies.logger.reportCounter).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD send a non-numeric collectionId as collectionIdStr", function()
		-- upvalues: createSduiContext (upval), Frozen (upval), ReportServerConfiguredActionModule (upval), v1 (upval), ExpectFunction (upval)
		ReportServerConfiguredActionModule(createSduiContext(), { actionType = "Link" }, {
			analyticsData = { id = "9", itemPosition = 1 },
			getCollectionData = function()
				-- upvalues: Frozen (upval)
				local Copy = table.clone(Frozen)
				Copy.collectionId = "abc"
				
				return Copy
			end
		})
		local CustomFields = v1.recorded.telemetry[1].data.customFields
		ExpectFunction(CustomFields.collectionId).toBeNil()
		ExpectFunction(CustomFields.collectionIdStr).toBe("abc")
	end)
	ItFunction("SHOULD count LogActionInvalidItemData and still send WHEN the item data is invalid in a collection", function()
		-- upvalues: createSduiContext (upval), Frozen (upval), ReportServerConfiguredActionModule (upval), ExpectFunction (upval), SduiErrorsModule (upval), v1 (upval), ItemActionTelemetryModule (upval)
		local SduiContext = createSduiContext()
		ReportServerConfiguredActionModule(SduiContext, { actionType = "Link" }, {
			analyticsData = {},
			getCollectionData = function()
				-- upvalues: Frozen (upval)
				return Frozen
			end
		})
		ExpectFunction(SduiContext.dependencies.logger.reportCounter).toHaveBeenCalledWith(SduiErrorsModule.SduiCounterName.LogActionInvalidItemData, { name = "Link" })
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames[1]).toBe(ItemActionTelemetryModule.eventNames.itemAction)
	end)
	ItFunction("SHOULD warn, report and send nothing WHEN there is no item analytics data", function()
		-- upvalues: SduiCollectionAnalyticsBuilderModule (upval), createSduiContext (upval), reportAction (copy), ExpectFunction (upval), SduiErrorsModule (upval), v1 (upval)
		local BuildAndValidateItemAnalyticsData = SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData
		
		function SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData()
			return nil
		end
		
		local SduiContext = createSduiContext()
		SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData = BuildAndValidateItemAnalyticsData
		ExpectFunction((pcall(reportAction, SduiContext, { actionType = "Link" }, { analyticsData = {} }))).toBe(true)
		ExpectFunction(SduiContext.dependencies.logger.reportError).toHaveBeenCalledWith(SduiErrorsModule.SduiErrorType.InvalidItemAnalyticsData, { name = "Link", message = "itemAnalyticsData must exist" }, "Home")
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({})
	end)
	ItFunction("SHOULD use the dummy collection data, without an error, WHEN there is no collection", function()
		-- upvalues: createSduiContext (upval), ReportServerConfiguredActionModule (upval), ExpectFunction (upval), v1 (upval)
		local SduiContext = createSduiContext()
		ReportServerConfiguredActionModule(SduiContext, { actionType = "Link" }, { analyticsData = {} })
		ExpectFunction(SduiContext.dependencies.logger.reportCounter).never.toHaveBeenCalled()
		local CustomFields = v1.recorded.telemetry[1].data.customFields
		ExpectFunction(CustomFields.collectionId).toBe(-1)
		ExpectFunction(CustomFields.contentType).toBe("unknown")
	end)
end)
DescribeFunction("reportServerConfiguredImpressions", function()
	-- upvalues: ItFunction (copy), Tbl (copy), v1 (ref), Callback (copy), ReportServerConfiguredImpressionsModule (copy), createSduiContext (copy), ExpectFunction (copy), ItemImpressionsTelemetryModule (copy), TelemetrySinkCheckModule (copy), GameImpressionsTelemetryModule (copy), Jest (copy), GetSduiImpressionHandlerRegistryModule (copy), SduiErrorsModule (copy)
	local list = {
		{
			id = "1",
			itemPosition = 1,
			itemComponentType = "GameTile",
			universeId = 10,
			placeId = 20
		},
		{
			id = "2",
			itemPosition = 2,
			itemComponentType = "GameTile",
			universeId = 11,
			placeId = 21
		}
	}
	local config = {
		collectionId = 123,
		contentType = "Game",
		itemsPerRow = 2,
		collectionPosition = 1,
		totalNumberOfItems = 2,
		collectionComponentType = "CollectionCarousel"
	}
	ItFunction("SHOULD send itemImpressions without the shadow event WHEN FFlagLuaAppItemEventsTelemetryServiceShadowTraffic is off", function()
		-- upvalues: Tbl (upval), v1 (upval), Callback (upval), ReportServerConfiguredImpressionsModule (upval), createSduiContext (upval), list (copy), config (copy), ExpectFunction (upval), ItemImpressionsTelemetryModule (upval)
		local Copy = table.clone(Tbl)
		Copy.FFlagLuaAppItemEventsTelemetryServiceShadowTraffic = false
		v1 = Callback({ flags = Copy })
		ReportServerConfiguredImpressionsModule(createSduiContext(), { 1, 2 }, list, config, 1)
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			ItemImpressionsTelemetryModule.eventNames.itemImpressions
		})
	end)
	ItFunction("SHOULD send WHEN the item data has no entry 1 (lua-apps' length check drops that send)", function()
		-- upvalues: ReportServerConfiguredImpressionsModule (upval), createSduiContext (upval), list (copy), config (copy), ExpectFunction (upval), v1 (upval), ItemImpressionsTelemetryModule (upval)
		ReportServerConfiguredImpressionsModule(createSduiContext(), { 2 }, { [2] = list[2] }, config, 1)
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			ItemImpressionsTelemetryModule.eventNames.itemImpressions,
			ItemImpressionsTelemetryModule.eventNames.itemImpressionsShadow
		})
	end)
	ItFunction("SHOULD send only itemImpressions with the CSV and metadata fields WHEN there is no event name", function()
		-- upvalues: ReportServerConfiguredImpressionsModule (upval), createSduiContext (upval), list (copy), config (copy), ExpectFunction (upval), v1 (upval), ItemImpressionsTelemetryModule (upval)
		ReportServerConfiguredImpressionsModule(createSduiContext(), { 1, 2 }, list, config, 1)
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			ItemImpressionsTelemetryModule.eventNames.itemImpressions,
			ItemImpressionsTelemetryModule.eventNames.itemImpressionsShadow
		})
		ExpectFunction(v1.recorded.telemetry[1].data.customFields).toEqual({
			collectionId = 123,
			contentType = "Game",
			itemsPerRow = 2,
			collectionPosition = 1,
			totalNumberOfItems = 2,
			collectionComponentType = "CollectionCarousel",
			itemIds = "1,2",
			itemPositions = "1,2",
			positionsInTopic = "1,2",
			rowNumbers = "1,1",
			feedRowNumbers = "1,1",
			positionsInRow = "1,2",
			itemComponentType_arr = "GameTile,GameTile",
			universeId_arr = "10,11",
			placeId_arr = "20,21",
			interactionUuid = ExpectFunction.any("string")
		})
	end)
	ItFunction("SHOULD send the custom event and itemImpressions WHEN the event name has no handler", function()
		-- upvalues: TelemetrySinkCheckModule (upval), GameImpressionsTelemetryModule (upval), ReportServerConfiguredImpressionsModule (upval), createSduiContext (upval), list (copy), config (copy), ExpectFunction (upval), v1 (upval), ItemImpressionsTelemetryModule (upval)
		TelemetrySinkCheckModule.allow(GameImpressionsTelemetryModule.eventNames.gameImpressions, "the impression event name is data from the template and here names a declared event; the unified send carries the SDUI fields, not that event's")
		ReportServerConfiguredImpressionsModule(createSduiContext(), { 1 }, list, config, 1, GameImpressionsTelemetryModule.eventNames.gameImpressions)
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			GameImpressionsTelemetryModule.eventNames.gameImpressions,
			ItemImpressionsTelemetryModule.eventNames.itemImpressions,
			ItemImpressionsTelemetryModule.eventNames.itemImpressionsShadow
		})
		ExpectFunction(v1.recorded.telemetry[1].config.backends).toEqual({ "EventIngest", "Points" })
	end)
	ItFunction("SHOULD let a registered handler own the event and skip itemImpressions as it says", function()
		-- upvalues: Jest (upval), GetSduiImpressionHandlerRegistryModule (upval), createSduiContext (upval), ReportServerConfiguredImpressionsModule (upval), list (copy), config (copy), ExpectFunction (upval), v1 (upval)
		local FnResult = Jest.fn()
		GetSduiImpressionHandlerRegistryModule().register("experienceStoreImpressions", { skipItemImpressionsLog = true, handler = FnResult })
		local SduiContext = createSduiContext()
		ReportServerConfiguredImpressionsModule(SduiContext, { 1 }, list, config, 1, "experienceStoreImpressions", nil, "tag")
		ExpectFunction(FnResult).toHaveBeenCalledWith(SduiContext, { 1 }, list, config, 1, "tag")
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({})
	end)
	ItFunction("SHOULD give the template's skipItemImpressionsLog precedence over the handler's", function()
		-- upvalues: GetSduiImpressionHandlerRegistryModule (upval), Jest (upval), ReportServerConfiguredImpressionsModule (upval), createSduiContext (upval), list (copy), config (copy), ExpectFunction (upval), v1 (upval), ItemImpressionsTelemetryModule (upval)
		GetSduiImpressionHandlerRegistryModule().register("marketplaceItemImpressions", { skipItemImpressionsLog = true, handler = Jest.fn() })
		ReportServerConfiguredImpressionsModule(createSduiContext(), { 1 }, list, config, 1, "marketplaceItemImpressions", false)
		local EventNames = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			ItemImpressionsTelemetryModule.eventNames.itemImpressions,
			ItemImpressionsTelemetryModule.eventNames.itemImpressionsShadow
		})
		table.clear(v1.recorded.telemetry)
		ReportServerConfiguredImpressionsModule(createSduiContext(), { 1 }, list, config, 1, nil, true)
		local EventNames1 = {}
		
		for _, value1 in v1.recorded.telemetry do
			table.insert(EventNames1, value1.config.eventName)
		end
		ExpectFunction(EventNames1).toEqual({})
	end)
	ItFunction("SHOULD report LogImpressionsMissingCollectionData and send with the dummy collection", function()
		-- upvalues: createSduiContext (upval), ReportServerConfiguredImpressionsModule (upval), list (copy), ExpectFunction (upval), SduiErrorsModule (upval), v1 (upval)
		local SduiContext = createSduiContext()
		ReportServerConfiguredImpressionsModule(SduiContext, { 1 }, list, nil, 1)
		ExpectFunction(SduiContext.dependencies.logger.reportError).toHaveBeenCalledWith(SduiErrorsModule.SduiErrorType.LogImpressionsMissingCollectionData, {}, "Home")
		ExpectFunction(v1.recorded.telemetry[1].data.customFields.collectionId).toBe(-1)
	end)
end)
DescribeFunction("SduiCollectionAnalyticsBuilder", function()
	-- upvalues: ItFunction (copy), createSduiContext (copy), SduiCollectionAnalyticsBuilderModule (copy), ExpectFunction (copy), SduiErrorsModule (copy), Jest (copy)
	ItFunction("SHOULD join ancestor and own collection data, drop doesNotAdvanceStartRow and coerce numbers", function()
		-- upvalues: createSduiContext (upval), SduiCollectionAnalyticsBuilderModule (upval), ExpectFunction (upval)
		local SduiContext = createSduiContext()
		ExpectFunction((SduiCollectionAnalyticsBuilderModule.buildAndValidateCollectionAnalyticsData(SduiContext, {
			contentType = "Game",
			collectionPosition = "4",
			doesNotAdvanceStartRow = true
		}, { collectionId = "77" }, "CollectionGrid", 3, 9, nil, "grid", 5))).toEqual({
			contentType = "Game",
			collectionPosition = 4,
			collectionId = 77,
			itemsPerRow = 3,
			startRowNumber = 5,
			totalNumberOfItems = 9,
			collectionComponentType = "CollectionGrid"
		})
		ExpectFunction(SduiContext.dependencies.logger.reportError).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report InvalidCollectionAnalyticsData and fill dummy defaults WHEN data is invalid", function()
		-- upvalues: createSduiContext (upval), SduiCollectionAnalyticsBuilderModule (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local SduiContext = createSduiContext()
		local CollectionGrid = SduiCollectionAnalyticsBuilderModule.buildAndValidateCollectionAnalyticsData(SduiContext, nil, {}, "CollectionGrid", 3, 9, nil, "grid", 5)
		ExpectFunction(SduiContext.dependencies.logger.reportError.mock.calls[1][1]).toBe(SduiErrorsModule.SduiErrorType.InvalidCollectionAnalyticsData)
		ExpectFunction(CollectionGrid.contentType).toBe("unknown")
		ExpectFunction(CollectionGrid.collectionId).toBe(-1)
		ExpectFunction(CollectionGrid.itemsPerRow).toBe(3)
	end)
	ItFunction("SHOULD let the most local item field win and call the custom failure logger instead of reporting", function()
		-- upvalues: createSduiContext (upval), SduiCollectionAnalyticsBuilderModule (upval), ExpectFunction (upval), Jest (upval)
		local SduiContext = createSduiContext()
		ExpectFunction((SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData(SduiContext, { id = "own" }, { id = "ancestor", section = "top" }, { id = "local" }, "tile"))).toEqual({ id = "local", section = "top" })
		local FnResult = Jest.fn()
		local Tile = SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData(SduiContext, {}, nil, nil, "tile", FnResult)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(SduiContext.dependencies.logger.reportError).never.toHaveBeenCalled()
		ExpectFunction(Tile.id).toBe("unknown")
	end)
end)