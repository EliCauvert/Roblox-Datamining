local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
local config = {
	start = function(p1)
		-- upvalues: List (copy)
		table.insert(List, { "start", p1 })
	end,
	logRefreshComplete = function()
		-- upvalues: List (copy)
		table.insert(List, { "logRefreshComplete" })
	end
}
local FnResult = nil
local FnResult1 = Jest.fn(function(p1)
	-- upvalues: List (copy), config (copy), PromiseModule (copy)
	table.insert(List, {
		"refreshItemFromApi", p1.configKey, p1.key, p1.loadTimer == config, p1.input,
		p1.isOmissionExpected
	})
	
	return PromiseModule.resolve(true)
end)
Jest.mock(Parent.SduiPage.sduiLoadTimer, function()
	-- upvalues: Jest (copy), Parent (copy), List (copy), config (copy)
	local Copy = table.clone((Jest.requireActual(Parent.SduiPage.sduiLoadTimer)))
	
	function Copy.create(p1)
		-- upvalues: List (upval), config (upval)
		table.insert(List, { "createLoadTimer", p1 })
		
		return config
	end
	
	return Copy
end)
Jest.mock(Parent.SduiPage.refreshSduiItemFromApi, function()
	-- upvalues: FnResult1 (copy)
	return FnResult1
end)
local SduiRefreshOmniRecommendationFeedItemActionModule = require(DiscoverySdui.Generated.Actions.SduiRefreshOmniRecommendationFeedItemAction)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
BeforeEachFunction(function()
	-- upvalues: List (copy), FnResult1 (copy), FnResult (ref), Jest (copy)
	table.clear(List)
	FnResult1:mockClear()
	FnResult = Jest.fn()
end)

local function run(ActionParams)
	-- upvalues: FnResult (ref), SduiRefreshOmniRecommendationFeedItemActionModule (copy)
	local HandlerResult = SduiRefreshOmniRecommendationFeedItemActionModule.handler({
		actionType = "RefreshOmniRecommendationFeedItem",
		actionParams = ActionParams
	}, {}, {
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	})
	
	if HandlerResult ~= nil then
		HandlerResult:await()
	end
	return HandlerResult
end

local function _(PropName, Message)
	return {
		"InvalidActionParams",
		{
			name = "RefreshOmniRecommendationFeedItem",
			message = Message,
			propName = PropName
		},
		"Home"
	}
end

DescribeFunction("RefreshOmniRecommendationFeedItem", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), List (copy), FnResult (ref), FnResult1 (copy), PromiseModule (copy), SduiRefreshOmniRecommendationFeedItemActionModule (copy)
	ItFunction("SHOULD refresh the item on a feed-item-refresh timer with its topic and complete the timer when it settles", function()
		-- upvalues: run (upval), ExpectFunction (upval), List (upval), FnResult (upval)
		run({
			topicId = "topic-1",
			feedItemKey = "entry-1",
			requestIntent = "optionSelector"
		})
		ExpectFunction(List).toEqual({
			{ "createLoadTimer", "Home" },
			{ "start", "feed-item-refresh" },
			{
				"refreshItemFromApi",
				"Home",
				"entry-1",
				true,
				{ topicId = "topic-1", requestIntent = "optionSelector" },
				nil
			},
			{ "logRefreshComplete" }
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD send the intent, the selected option as a feature and the omission expectation", function()
		-- upvalues: run (upval), ExpectFunction (upval), List (upval), FnResult (upval)
		run({
			topicId = "topic-1",
			feedItemKey = "entry-1",
			requestIntent = "optionSelector",
			selectedOption = "opt-a",
			isOmissionExpected = true
		})
		ExpectFunction(List[3]).toEqual({
			"refreshItemFromApi",
			"Home",
			"entry-1",
			true,
			{
				topicId = "topic-1",
				requestIntent = "optionSelector",
				selected_option = "opt-a"
			},
			true
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report InvalidActionParams and refresh nothing for an empty or non-string topicId or feedItemKey", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), List (upval)
		run({ topicId = "", feedItemKey = "entry-1" })
		run({ topicId = 5, feedItemKey = "entry-1" })
		run({ topicId = "topic-1", feedItemKey = "" })
		run({ topicId = "topic-1", feedItemKey = true })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid or missing topicId: ",
					propName = "topicId"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid or missing topicId: 5",
					propName = "topicId"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid or missing feedItemKey: ",
					propName = "feedItemKey"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid or missing feedItemKey: true",
					propName = "feedItemKey"
				},
				"Home"
			}
		})
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("SHOULD report an invalid requestIntent, selectedOption or isOmissionExpected and refresh without it", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), List (upval)
		run({
			topicId = "topic-1",
			feedItemKey = "entry-1",
			requestIntent = "",
			selectedOption = 7,
			isOmissionExpected = "yes"
		})
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid requestIntent: ",
					propName = "requestIntent"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid selectedOption: 7",
					propName = "selectedOption"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid isOmissionExpected: yes",
					propName = "isOmissionExpected"
				},
				"Home"
			}
		})
		ExpectFunction(List[3]).toEqual({
			"refreshItemFromApi",
			"Home",
			"entry-1",
			true,
			{ topicId = "topic-1" },
			nil
		})
	end)
	ItFunction("SHOULD check topicId before feedItemKey, as lua-apps does, whichever of them is missing or empty", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), List (upval)
		run({ topicId = "", feedItemKey = nil })
		run({ topicId = nil, feedItemKey = nil })
		run({ topicId = "topic-1", feedItemKey = nil })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid or missing topicId: ",
					propName = "topicId"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid or missing topicId: nil",
					propName = "topicId"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid or missing feedItemKey: nil",
					propName = "feedItemKey"
				},
				"Home"
			}
		})
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("SHOULD report a missing requestIntent like an invalid one and still refresh", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval)
		run({ topicId = "topic-1", feedItemKey = "entry-1" })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "RefreshOmniRecommendationFeedItem",
					message = "Invalid requestIntent: nil",
					propName = "requestIntent"
				},
				"Home"
			}
		})
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD return a promise that settles after the timer's completion is logged, applied or failed", function()
		-- upvalues: List (upval), FnResult1 (upval), PromiseModule (upval), SduiRefreshOmniRecommendationFeedItemActionModule (upval), FnResult (upval), ExpectFunction (upval)
		for _, value in { "resolve", "reject" } do
			table.clear(List)
			
			local function v14() end
			
			FnResult1.mockImplementationOnce(function()
				-- upvalues: PromiseModule (upval), v14 (ref), value (copy)
				return PromiseModule.new(function(p1, p2)
					-- upvalues: v14 (upval), value (upval)
					v14 = if value == "resolve" then p1 else p2
				end)
			end)
			local HandlerResult = SduiRefreshOmniRecommendationFeedItemActionModule.handler({
				actionType = "RefreshOmniRecommendationFeedItem",
				actionParams = { topicId = "t", feedItemKey = "k" }
			}, {}, {
				appPage = "Home",
				dependencies = { logger = { reportError = FnResult } }
			})
			ExpectFunction(List).toEqual({
				{ "createLoadTimer", "Home" },
				{ "start", "feed-item-refresh" }
			})
			v14(value ~= "resolve" and "failed")
			HandlerResult:await()
			ExpectFunction(List).toEqual({
				{ "createLoadTimer", "Home" },
				{ "start", "feed-item-refresh" },
				{ "logRefreshComplete" }
			})
		end
	end)
end)