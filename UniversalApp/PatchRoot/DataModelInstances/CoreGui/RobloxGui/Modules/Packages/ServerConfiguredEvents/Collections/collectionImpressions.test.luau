local Parent = script:FindFirstAncestor("ServerConfiguredEvents").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn()
local FnResult1 = Jest.fn()
Jest.mock(Parent.ServerConfiguredEvents.reportServerConfiguredImpressions, function()
	-- upvalues: FnResult1 (copy)
	return FnResult1
end)
local GetImpressionsTagModule = require(script.Parent.getImpressionsTag)
local LogCollectionImpressionsModule = require(script.Parent.logCollectionImpressions)

local function createSduiContext()
	-- upvalues: Jest (copy)
	return {
		appPage = "Home",
		dataUpdatedTimestamp = 0,
		dependencies = { logger = { reportError = Jest.fn() } }
	}
end

local Tbl = {
	collectionId = 7,
	collectionComponentType = "CollectionCarousel",
	contentType = "Dialog",
	collectionPosition = 1,
	itemsPerRow = 3,
	totalNumberOfItems = 3
}
DescribeFunction("getImpressionsTag", function()
	-- upvalues: ItFunction (copy), createSduiContext (copy), ExpectFunction (copy), GetImpressionsTagModule (copy), Tbl (copy)
	ItFunction("SHOULD build the tag from the prefix, component type, page, collection id and index", function()
		-- upvalues: createSduiContext (upval), ExpectFunction (upval), GetImpressionsTagModule (upval), Tbl (upval)
		local SduiContext = createSduiContext()
		ExpectFunction(GetImpressionsTagModule(2, Tbl, SduiContext, "Carousel")).toBe("Carousel_CollectionCarousel_Home_7_2")
		ExpectFunction(SduiContext.dependencies.logger.reportError).never.toHaveBeenCalled()
		SduiContext.routeName = "GamesList"
		ExpectFunction(GetImpressionsTagModule(2, Tbl, SduiContext, "Carousel")).toBe("Carousel_CollectionCarousel_GamesList_7_2")
	end)
	ItFunction("SHOULD report missing collection data and use -1 for the collection id", function()
		-- upvalues: createSduiContext (upval), ExpectFunction (upval), GetImpressionsTagModule (upval)
		local SduiContext = createSduiContext()
		ExpectFunction(GetImpressionsTagModule(1, nil, SduiContext, "Carousel")).toBe("Carousel_nil_Home_-1_1")
		ExpectFunction(SduiContext.dependencies.logger.reportError).toHaveBeenCalledWith("GetImpressionsTagMissingCollectionData", { name = "Carousel" }, "Home")
	end)
	ItFunction("SHOULD report a missing collection id and component type", function()
		-- upvalues: createSduiContext (upval), GetImpressionsTagModule (upval), ExpectFunction (upval)
		local SduiContext = createSduiContext()
		ExpectFunction((GetImpressionsTagModule(1, { contentType = "Game" }, SduiContext, "Grid"))).toBe("Grid_nil_Home_-1_1")
		local ReportError = SduiContext.dependencies.logger.reportError
		ExpectFunction(ReportError).toHaveBeenCalledWith("GetImpressionsTagMissingCollectionComponentType", { name = "Grid" }, "Home")
		ExpectFunction(ReportError).toHaveBeenCalledWith("GetImpressionsTagMissingCollectionId", { name = "Grid" }, "Home")
	end)
end)
DescribeFunction("logCollectionImpressions", function()
	-- upvalues: AfterEachFunction (copy), FnResult1 (copy), FnResult (copy), createSduiContext (copy), Tbl (copy), ItFunction (copy), LogCollectionImpressionsModule (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: FnResult1 (upval), FnResult (upval)
		FnResult1:mockClear()
		FnResult:mockClear()
	end)
	local ItemImpressionsDatas = {
		{ id = "1", itemPosition = 1, itemComponentType = "View" }
	}
	
	local function parameters(List)
		-- upvalues: createSduiContext (upval), ItemImpressionsDatas (copy), Tbl (upval), FnResult (upval)
		local config = {
			componentType = "CollectionCarousel",
			startRow = 4,
			impressionsTag = "tag",
			sduiContext = createSduiContext(),
			itemConfigs = { {} },
			itemImpressionsDatas = ItemImpressionsDatas,
			collectionAnalyticsContext = { analyticsData = { collectionId = 7 } },
			collectionAnalyticsData = Tbl,
			sendGameImpressions = FnResult
		}
		
		for i, value in List do
			config[i] = value
		end
		return config
	end
	
	ItFunction("SHOULD report FailedToLogImpressions and send nothing without item configs", function()
		-- upvalues: parameters (copy), LogCollectionImpressionsModule (upval), ExpectFunction (upval), FnResult1 (upval)
		local ParametersResult = parameters({ itemConfigs = {} })
		LogCollectionImpressionsModule({ 1, 2 }, ParametersResult)
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
		ExpectFunction(ParametersResult.sduiContext.dependencies.logger.reportError).toHaveBeenCalledWith("FailedToLogImpressions", {
			componentType = "CollectionCarousel",
			name = "tag",
			message = ExpectFunction.stringContaining("Failed to log impressions. No configs. indexes: 1,2 analytics: ")
		}, "Home")
		local ParametersResult1 = parameters({ itemConfigs = nil })
		LogCollectionImpressionsModule({}, ParametersResult1)
		ExpectFunction(ParametersResult1.sduiContext.dependencies.logger.reportError).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD send Game content's legacy game impressions, then the server-configured event without the event fields", function()
		-- upvalues: Tbl (upval), parameters (copy), LogCollectionImpressionsModule (upval), ExpectFunction (upval), FnResult (upval), ItemImpressionsDatas (copy), FnResult1 (upval)
		local Copy = table.clone(Tbl)
		Copy.contentType = "Game"
		local ParametersResult = parameters({ collectionAnalyticsData = Copy })
		LogCollectionImpressionsModule({ 1 }, ParametersResult)
		ExpectFunction(FnResult).toHaveBeenCalledWith({ 1 }, ItemImpressionsDatas, ParametersResult.itemConfigs, ParametersResult.collectionAnalyticsContext, Copy, 4, ParametersResult.sduiContext, "tag")
		ExpectFunction(FnResult1).toHaveBeenCalledWith(ParametersResult.sduiContext, { 1 }, ItemImpressionsDatas, Copy, 4)
		FnResult1:mockClear()
		FnResult:mockClear()
		local ParametersResult1 = parameters({
			hasGameImpressionsOverride = true,
			collectionAnalyticsData = Copy
		})
		LogCollectionImpressionsModule({ 1 }, ParametersResult1)
		ExpectFunction(FnResult).toHaveBeenCalledWith({ 1 }, ItemImpressionsDatas, ParametersResult1.itemConfigs, ParametersResult1.collectionAnalyticsContext, Copy, 4, ParametersResult1.sduiContext, "tag")
		ExpectFunction(FnResult1).toHaveBeenCalledWith(ParametersResult1.sduiContext, { 1 }, ItemImpressionsDatas, Copy, 4)
		FnResult1:mockClear()
		FnResult:mockClear()
		local ParametersResult2 = parameters({ hasGameImpressionsOverride = true })
		LogCollectionImpressionsModule({ 1 }, ParametersResult2)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(FnResult1).toHaveBeenCalledWith(ParametersResult2.sduiContext, { 1 }, ItemImpressionsDatas, Tbl, 4)
	end)
	ItFunction("SHOULD send only the server-configured event, with no tag, without the legacy game branch", function()
		-- upvalues: Tbl (upval), parameters (copy), LogCollectionImpressionsModule (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval), ItemImpressionsDatas (copy)
		local Copy = table.clone(Tbl)
		Copy.contentType = "Game"
		local ParametersResult = parameters({
			impressionEventName = "custom",
			skipItemImpressionsLog = true,
			collectionAnalyticsData = Copy
		})
		ParametersResult.sendGameImpressions = nil
		LogCollectionImpressionsModule({ 1 }, ParametersResult)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(FnResult1).toHaveBeenCalledWith(ParametersResult.sduiContext, { 1 }, ItemImpressionsDatas, Copy, 4, "custom", true, nil)
	end)
	ItFunction("SHOULD give the server-configured event the tag when the caller asks, still without a legacy branch", function()
		-- upvalues: Tbl (upval), parameters (copy), LogCollectionImpressionsModule (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval), ItemImpressionsDatas (copy)
		local Copy = table.clone(Tbl)
		Copy.contentType = "Game"
		local ParametersResult = parameters({
			impressionEventName = "custom",
			skipItemImpressionsLog = true,
			sendsEventTag = true,
			collectionAnalyticsData = Copy
		})
		ParametersResult.sendGameImpressions = nil
		LogCollectionImpressionsModule({ 1 }, ParametersResult)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(FnResult1).toHaveBeenCalledWith(ParametersResult.sduiContext, { 1 }, ItemImpressionsDatas, Copy, 4, "custom", true, "tag")
	end)
end)