local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local config = {
	sendFromTopicContents = Jest.fn(),
	sendFromSearch = Jest.fn(),
	sendFromGameDetails = Jest.fn(),
	sendFromSeeAll = Jest.fn()
}
Jest.mock(Parent.DiscoveryAnalytics.impressionSenders, function()
	-- upvalues: config (copy)
	return config
end)
local GameImpressionsModule = require(DiscoverySdui.Impressions.gameImpressions)
local FnResult = nil

local function sduiContext(AppPage)
	-- upvalues: FnResult (ref)
	return {
		appPage = AppPage,
		dependencies = { logger = { reportError = FnResult } }
	}
end

BeforeEachFunction(function()
	-- upvalues: FnResult (ref), Jest (copy), config (copy)
	FnResult = Jest.fn()
	
	for _, value in config do
		value:mockClear()
	end
end)
local config1 = {
	[1] = {
		placeId = "1",
		adFlag = true,
		itemComponentType = "GameTile",
		tileType = "TwoByOneTile"
	},
	[3] = { placeId = "3", universeId = "30" }
}
local config2 = {
	collectionId = 7,
	collectionPosition = 2,
	itemsPerRow = 3,
	sortSubId = 5,
	extra = "x"
}
DescribeFunction("gameImpressions", function()
	-- upvalues: ItFunction (copy), GameImpressionsModule (copy), sduiContext (copy), config1 (copy), config2 (copy), ExpectFunction (copy), config (copy), FnResult (ref)
	ItFunction("SHOULD send topic contents with the collection's fields and the items by cell index", function()
		-- upvalues: GameImpressionsModule (upval), sduiContext (upval), config1 (upval), config2 (upval), ExpectFunction (upval), config (upval)
		GameImpressionsModule.handle(sduiContext("Home"), { 1, 3 }, config1, config2, 4)
		ExpectFunction(config.sendFromTopicContents).toHaveBeenCalledTimes(1)
		local Unpacked, Unpacked2, Unpacked3 = table.unpack(config.sendFromTopicContents.mock.calls[1])
		ExpectFunction(Unpacked).toEqual({ 1, 3 })
		ExpectFunction(Unpacked2[1]).toEqual(ExpectFunction.objectContaining({
			placeId = "1",
			isSponsored = true,
			tileType = "TwoByOneTile",
			sponsoredGamePreviewVideoEligible = false,
			analyticsData = {
				placeId = "1",
				adFlag = "true",
				itemComponentType = "GameTile",
				tileType = "TwoByOneTile"
			}
		}))
		ExpectFunction(Unpacked2[2]).toBeNil()
		ExpectFunction(Unpacked2[3].isSponsored).toBe(false)
		ExpectFunction(Unpacked3).toEqual(ExpectFunction.objectContaining({
			eventContext = "Home",
			gameSortId = "7",
			sortPos = 2,
			startRow = 4,
			itemsPerRow = 3,
			isGridTiles = false,
			componentType = "GameTile",
			sortSubId = "5",
			sortAnalyticsData = {
				collectionId = "7",
				collectionPosition = "2",
				itemsPerRow = "3",
				sortSubId = "5",
				extra = "x"
			}
		}))
	end)
	ItFunction("SHOULD route search, game details and see-all", function()
		-- upvalues: GameImpressionsModule (upval), sduiContext (upval), config1 (upval), config (upval), ExpectFunction (upval)
		GameImpressionsModule.handle(sduiContext("SearchPage"), { 1 }, config1, { collectionId = 7, searchUuid = "uuid" }, 1)
		local _, _, Unpacked3 = table.unpack(config.sendFromSearch.mock.calls[1])
		ExpectFunction(Unpacked3.searchFields).toEqual({
			searchUuid = "uuid",
			emphasisFlag = 0,
			seeAllFlag = 0,
			gameSetTypeId = "7"
		})
		GameImpressionsModule.handle(sduiContext("GameDetail"), { 1 }, config1, { refId = 9, seeAllFlag = 1 })
		ExpectFunction(config.sendFromGameDetails.mock.calls[1][3]).toEqual({ refId = "9" })
		GameImpressionsModule.handle(sduiContext("Games"), { 1 }, config1, { collectionId = 7, seeAllFlag = 1 })
		ExpectFunction(config.sendFromSeeAll.mock.calls[1][3]).toEqual(ExpectFunction.objectContaining({
			eventContext = "Games",
			gameSortId = "7",
			isGridTiles = false
		}))
		ExpectFunction(config.sendFromTopicContents).never.toHaveBeenCalled()
		GameImpressionsModule.handle(sduiContext("Home"), { 1 }, config1, { collectionId = 7, seeAllFlag = 1 })
		ExpectFunction(config.sendFromSeeAll.mock.calls[2][3]).toEqual(ExpectFunction.objectContaining({ eventContext = "Home" }))
	end)
	ItFunction("SHOULD report FailedToLogGameImpressions without collection data or entries", function()
		-- upvalues: GameImpressionsModule (upval), sduiContext (upval), config1 (upval), config2 (upval), ExpectFunction (upval), FnResult (upval), config (upval)
		GameImpressionsModule.handle(sduiContext("Home"), { 1 }, config1, nil)
		GameImpressionsModule.handle(sduiContext("Home"), { 1 }, {}, config2)
		ExpectFunction(FnResult).toHaveBeenCalledWith("FailedToLogGameImpressions", {
			name = "SduiGameImpressionsHandler",
			message = "Missing collectionAnalyticsData"
		}, "Home")
		ExpectFunction(FnResult).toHaveBeenCalledWith("FailedToLogGameImpressions", {
			name = "SduiGameImpressionsHandler",
			message = "No entries to log: impressionIndexes=1, gameImpressionEntries=0"
		}, "Home")
		
		for _, value in config do
			ExpectFunction(value).never.toHaveBeenCalled()
		end
	end)
end)