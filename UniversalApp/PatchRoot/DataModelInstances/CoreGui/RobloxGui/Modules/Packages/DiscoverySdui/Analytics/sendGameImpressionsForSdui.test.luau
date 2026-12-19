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
local SendGameImpressionsForSduiModule = require(DiscoverySdui.Analytics.sendGameImpressionsForSdui)

local function sduiContext(AppPage)
	-- upvalues: Jest (copy)
	return {
		appPage = AppPage,
		dependencies = { logger = { reportError = Jest.fn() } }
	}
end

local config1 = {
	[1] = {
		placeId = "1",
		adFlag = true,
		itemComponentType = "GameTile",
		tileType = "TwoByOneTile"
	},
	[3] = { placeId = "3" }
}
local config2 = {
	collectionId = 7,
	collectionPosition = 2,
	itemsPerRow = 3
}
local config3 = {
	componentType = "GameTile",
	props = { imageAspectRatio = 2 }
}
BeforeEachFunction(function()
	-- upvalues: config (copy)
	for _, value in config do
		value:mockClear()
	end
end)
DescribeFunction("sendGameImpressionsForSdui", function()
	-- upvalues: ItFunction (copy), Jest (copy), SendGameImpressionsForSduiModule (copy), config1 (copy), config3 (copy), config2 (copy), sduiContext (copy), ExpectFunction (copy), config (copy)
	ItFunction("SHOULD give a custom sender the entries by cell index and flag wide tiles as grid tiles", function()
		-- upvalues: Jest (upval), SendGameImpressionsForSduiModule (upval), config1 (upval), config3 (upval), config2 (upval), sduiContext (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		SendGameImpressionsForSduiModule({ 1, 3 }, config1, { config3 }, nil, config2, 4, sduiContext("Home"), FnResult, 3)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		local Unpacked, Unpacked2, Unpacked3, Unpacked4, Unpacked5 = table.unpack(FnResult.mock.calls[1])
		ExpectFunction(Unpacked).toEqual({ 1, 3 })
		ExpectFunction(Unpacked2[1].isSponsored).toBe(true)
		ExpectFunction(Unpacked2[1].gameCollectionItemTypeOverride).toBe("TwoByOneTile")
		ExpectFunction(Unpacked2[2]).toBeNil()
		ExpectFunction(Unpacked2[3].isSponsored).toBe(false)
		ExpectFunction(Unpacked3).toBe(3)
		ExpectFunction(Unpacked4).toBe(4)
		ExpectFunction(Unpacked5).toBe(true)
	end)
	ItFunction("SHOULD send search impressions on the search page and topic contents elsewhere", function()
		-- upvalues: SendGameImpressionsForSduiModule (upval), config1 (upval), config2 (upval), sduiContext (upval), ExpectFunction (upval), config (upval)
		SendGameImpressionsForSduiModule({ 1 }, config1, {}, nil, config2, nil, sduiContext("SearchPage"), nil, 3)
		ExpectFunction(config.sendFromSearch).toHaveBeenCalledTimes(1)
		ExpectFunction(config.sendFromTopicContents).never.toHaveBeenCalled()
		SendGameImpressionsForSduiModule({ 1 }, config1, {}, nil, config2, nil, sduiContext("Home"), nil, 3)
		ExpectFunction(config.sendFromTopicContents).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD send nothing without item data", function()
		-- upvalues: SendGameImpressionsForSduiModule (upval), config2 (upval), sduiContext (upval), ExpectFunction (upval), config (upval)
		SendGameImpressionsForSduiModule({ 1 }, nil, {}, nil, config2, nil, sduiContext("Home"), nil, 3)
		ExpectFunction(config.sendFromTopicContents).never.toHaveBeenCalled()
	end)
end)