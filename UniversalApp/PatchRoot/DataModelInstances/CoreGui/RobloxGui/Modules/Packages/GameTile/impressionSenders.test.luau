local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local ToGameImpressionItemsModule = require(GameTile.toGameImpressionItems)
local GoldenGameImpressionsModule = require(Parent.Dev.GameTileDev.Generated.GoldenGameImpressions)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FeedItemRowDataTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.FeedItemRowDataTelemetry)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
Jest.mock(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics, function()
	-- upvalues: List (ref)
	return {
		reportError = function(ErrorType, Message, Details)
			-- upvalues: List (upval)
			table.insert(List, {
				kind = "reportError",
				errorType = ErrorType,
				message = Message,
				details = Details
			})
		end
	}
end)
Jest.mock(Parent.DiscoveryAnalytics.Events.FeedItemRowDataAnalytics, function()
	-- upvalues: List (ref), FeedItemRowDataTelemetryModule (copy)
	return {
		logFeedItemRowDataHit = function()
			-- upvalues: List (upval), FeedItemRowDataTelemetryModule (upval)
			table.insert(List, {
				kind = "counter",
				eventName = FeedItemRowDataTelemetryModule.eventNames.feedItemRowDataHitCounter
			})
		end,
		logFeedItemRowDataMissing = function()
			-- upvalues: List (upval), FeedItemRowDataTelemetryModule (upval)
			table.insert(List, {
				kind = "counter",
				eventName = FeedItemRowDataTelemetryModule.eventNames.feedItemRowDataMissingCounter
			})
		end
	}
end)
Jest.mock(Parent.DiscoveryAnalytics.Events.GameImpressionsAnalytics, function()
	-- upvalues: List (ref)
	return {
		gameImpressionsEvent = function(EventContext, EventParams)
			-- upvalues: List (upval)
			table.insert(List, {
				kind = "gameImpressionsEvent",
				eventContext = EventContext,
				eventParams = EventParams
			})
		end
	}
end)
Jest.mock(Parent.DiscoveryAnalytics.Events.GameImpressionCountsAnalytics, function()
	-- upvalues: List (ref)
	return {
		reportGameImpressionCounts = function(EventContext, Count, SeeAllFlag)
			-- upvalues: List (upval)
			table.insert(List, {
				kind = "reportGameImpressionCounts",
				eventContext = EventContext,
				count = Count,
				seeAllFlag = SeeAllFlag
			})
		end
	}
end)
local Count = 0
Jest.mock(Parent.DiscoveryAnalytics.Generated.DiscoveryAnalyticsExperiments, function()
	-- upvalues: Count (ref)
	return {
		SponsoredGamePreviewVideo = {
			logExposure = function()
				-- upvalues: Count (upval)
				Count += 1
			end
		}
	}
end)

local function _(p1)
	-- upvalues: DefaultHostFlagsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppGameImpressionsMobileAdsId = p1.LuaAppGameImpressionsMobileAdsId == true
	
	return DefaultHostFlagsModuleResult
end

local ImpressionSendersModule = require(Parent.DiscoveryAnalytics.impressionSenders)
local Callback = FakeRuntimeHostsModule(AfterEach)
local config = {
	entries = true,
	impressionsToSend = true,
	entryPoint = true,
	storage = true,
	pageId = true,
	loadSource = true
}
local config1 = { pageId = true, loadSource = true }

local function withoutNotSent(Calls)
	-- upvalues: config1 (copy)
	local t = {}
	
	for i, call in Calls do
		local Copy = table.clone(call)
		
		if type(call.eventParams) == "table" then
			local Copy1 = table.clone(call.eventParams)
			
			for i1 in config1 do
				Copy1[i1] = nil
			end
			Copy.eventParams = Copy1
		end
		t[i] = Copy
	end
	return t
end

local config2 = { searchParams = "searchFields" }
BeforeEachFunction(function()
	-- upvalues: List (ref), Count (ref)
	List = {}
	Count = 0
end)
local List1 = {}

for i in GoldenGameImpressionsModule do
	table.insert(List1, i)
end
table.sort(List1)
DescribeFunction("impressionSenders", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), List1 (copy), GoldenGameImpressionsModule (copy), Callback (copy), DefaultHostFlagsModule (copy), config (copy), config2 (copy), List (ref), ImpressionSendersModule (copy), ToGameImpressionItemsModule (copy), withoutNotSent (copy)
	ItFunction("SHOULD cover every golden case", function()
		-- upvalues: ExpectFunction (upval), List1 (upval)
		ExpectFunction(#List1).toBe(10)
	end)
	
	for _, value in List1 do
		ItFunction(`SHOULD send what lua-apps sends: {value}`, function()
			-- upvalues: GoldenGameImpressionsModule (upval), value (copy), Callback (upval), DefaultHostFlagsModule (upval), config (upval), config2 (upval), List (upval), ImpressionSendersModule (upval), ToGameImpressionItemsModule (upval), ExpectFunction (upval), withoutNotSent (upval)
			local GoldenGameImpressionsModuleEntry = GoldenGameImpressionsModule[value]
			local Input = GoldenGameImpressionsModuleEntry.input
			local Flags = GoldenGameImpressionsModuleEntry.provenance.flags
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagLuaAppGameImpressionsMobileAdsId = Flags.LuaAppGameImpressionsMobileAdsId == true
			local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
			local Storage = Input.storage or {}
			for i, value1 in Storage do
				CallbackResult.storageValues[i] = value1
			end
			local t = {}
			
			for _, entry in Input.entries do
				t[entry.index] = entry.entry
			end
			local t1 = {}
			
			for i1, value2 in Input do
				if not config[i1] then
					t1[config2[i1] or i1] = value2
				end
			end
			if Input.entryPoint == "sendFromTopicContents" then
				function t1.logFailure(Reason)
					-- upvalues: List (upval)
					table.insert(List, { kind = "logFailure", reason = Reason })
				end
			end
			ImpressionSendersModule[Input.entryPoint](Input.impressionsToSend, ToGameImpressionItemsModule(Input.impressionsToSend, t), t1)
			ExpectFunction(List).toEqual((withoutNotSent(GoldenGameImpressionsModuleEntry.calls)))
		end)
	end
end)
DescribeFunction("the sponsored preview video exposure", function()
	-- upvalues: GoldenGameImpressionsModule (copy), Callback (copy), DefaultHostFlagsModule (copy), ImpressionSendersModule (copy), ToGameImpressionItemsModule (copy), ItFunction (copy), ExpectFunction (copy), Count (ref)
	local function sendSeeAll(EventContext)
		-- upvalues: GoldenGameImpressionsModule (upval), Callback (upval), DefaultHostFlagsModule (upval), ImpressionSendersModule (upval), ToGameImpressionItemsModule (upval)
		local SeeAll = GoldenGameImpressionsModule["see-all"]
		local Input = SeeAll.input
		local Flags = SeeAll.provenance.flags
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagLuaAppGameImpressionsMobileAdsId = Flags.LuaAppGameImpressionsMobileAdsId == true
		Callback({ flags = DefaultHostFlagsModuleResult })
		local t = {}
		
		for _, entry in Input.entries do
			t[entry.index] = entry.entry
		end
		ImpressionSendersModule.sendFromSeeAll(Input.impressionsToSend, ToGameImpressionItemsModule(Input.impressionsToSend, t), {
			eventContext = EventContext,
			itemsPerRow = Input.itemsPerRow
		})
	end
	
	ItFunction("SHOULD log once on Home", function()
		-- upvalues: sendSeeAll (copy), ExpectFunction (upval), Count (upval)
		sendSeeAll("Home")
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD NOT log outside Home", function()
		-- upvalues: sendSeeAll (copy), ExpectFunction (upval), Count (upval)
		sendSeeAll("Games")
		ExpectFunction(Count).toBe(0)
	end)
end)