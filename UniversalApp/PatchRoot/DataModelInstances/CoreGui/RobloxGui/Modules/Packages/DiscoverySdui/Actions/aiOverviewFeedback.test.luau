local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn()
Jest.mock(Parent.GameTile.postUserSignal, function()
	-- upvalues: FnResult (copy)
	return FnResult
end)
local FnResult1 = Jest.fn()
local FnResult2 = Jest.fn()
Jest.mock(DiscoverySdui.Generated.AiOverviewFeedbackTelemetry, function()
	-- upvalues: Jest (copy), DiscoverySdui (copy), FnResult1 (copy), FnResult2 (copy)
	local Copy = table.clone((Jest.requireActual(DiscoverySdui.Generated.AiOverviewFeedbackTelemetry)))
	Copy.sendAiOverviewSentiment = FnResult1
	Copy.sendAiOverviewExplicitFeedback = FnResult2
	
	return Copy
end)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local PromiseModule = require(Parent.Promise)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType
local TextFeedbackFormDialog = require(Parent.GameTile.Generated.GameTileSheetRoutes).TextFeedbackFormDialog
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiAiOverviewFeedbackActionModule = require(DiscoverySdui.Generated.Actions.SduiAiOverviewFeedbackAction)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local FnResult3 = Jest.fn()
local config = {
	analyticsData = { searchQuery = "obby" },
	ancestorAnalyticsData = { searchSessionId = "session-1", universeIds = "11,22" }
}
BeforeEachFunction(function()
	-- upvalues: FnResult (copy), PromiseModule (copy), FnResult1 (copy), FnResult2 (copy), FnResult3 (copy)
	FnResult.mockReset()
	FnResult.mockImplementation(function()
		-- upvalues: PromiseModule (upval)
		return PromiseModule.resolve({})
	end)
	FnResult1.mockClear()
	FnResult2.mockClear()
	FnResult3.mockReset()
end)
AfterEachFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function run(p1, ActionParams, p2)
	-- upvalues: FnResult3 (copy), Jest (copy), SduiAiOverviewFeedbackActionModule (copy), config (copy), TextFeedbackFormDialog (copy), ExpectFunction (copy)
	SduiAiOverviewFeedbackActionModule.handler({ actionParams = ActionParams }, p2 or config, {
		appPage = "Charts",
		dependencies = {
			logger = { reportError = FnResult3, reportCounter = Jest.fn() }
		}
	}, nil)
	local List = {}
	
	for _, call in p1.calls do
		if (call.method == "showDialog" or call.method == "showDialogRoute") and call.arguments[1] == TextFeedbackFormDialog then
			table.insert(List, call.arguments)
		end
	end
	ExpectFunction(#List <= 1).toBe(true)
	local Entry = List[1]
	
	if Entry == nil then
		return nil, nil
	else
		return Entry[3], Entry[4]
	end
end

local ActionParams = {
	sentiment = "thumbs_up",
	dialogTitle = "Tell us more",
	dialogText = "What went wrong?",
	placeholderText = "Type here"
}
DescribeFunction("AiOverviewFeedback", function()
	-- upvalues: ItFunction (copy), Callback (copy), run (copy), ActionParams (copy), ExpectFunction (copy), FnResult (copy), FnResult1 (copy), FnResult2 (copy), FnResult3 (copy), SduiErrorType (copy), SduiActionTypeModule (copy), PromiseModule (copy)
	ItFunction("SHOULD send the sentiment signal and event and open the dialog once on a press", function()
		-- upvalues: Callback (upval), run (upval), ActionParams (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval), FnResult2 (upval), FnResult3 (upval)
		local RunResult, RunResult2 = run(Callback(), ActionParams)
		ExpectFunction(RunResult).never.toBeNil()
		ExpectFunction(RunResult2.dialogTitle).toBe("Tell us more")
		ExpectFunction(RunResult2.dialogText).toBe("What went wrong?")
		ExpectFunction(RunResult2.placeholderText).toBe("Type here")
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult).toHaveBeenCalledWith({
			searchSessionId = "session-1",
			productSurface = "Unknown",
			signalType = "AiOverviewSentiment",
			payload = {
				sentiment = "thumbs_up",
				query = "obby",
				universe_ids = "11,22"
			}
		})
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult1).toHaveBeenCalledWith("Charts", {
			sentiment = "thumbs_up",
			searchSessionId = "session-1",
			query = "obby",
			universeIds = "11,22"
		})
		ExpectFunction(FnResult2).never.toHaveBeenCalled()
		ExpectFunction(FnResult3).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD default the dialog title and the analytics fields to empty", function()
		-- upvalues: Callback (upval), run (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval)
		local _, RunResult2 = run(Callback(), { sentiment = "thumbs_down" }, {})
		ExpectFunction(RunResult2.dialogTitle).toBe("")
		local CallEntry = FnResult.mock.calls[1][1]
		ExpectFunction(CallEntry.searchSessionId).toBe("")
		ExpectFunction(CallEntry.payload.query).toBe("")
		ExpectFunction(CallEntry.payload.universe_ids).toBeNil()
		ExpectFunction(FnResult1).toHaveBeenCalledWith("Charts", {
			sentiment = "thumbs_down",
			searchSessionId = "",
			query = "",
			universeIds = nil
		})
	end)
	ItFunction("SHOULD send nothing and open nothing for an unknown sentiment", function()
		-- upvalues: Callback (upval), run (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval), FnResult3 (upval), SduiErrorType (upval), SduiActionTypeModule (upval)
		local RunResult, RunResult2 = run(Callback(), { sentiment = "meh" })
		ExpectFunction(RunResult).toBeNil()
		ExpectFunction(RunResult2).toBeNil()
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
		ExpectFunction(FnResult3).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult3.mock.calls[1][1]).toBe(SduiErrorType.InvalidActionParams)
		ExpectFunction(FnResult3.mock.calls[1][2].name).toBe(SduiActionTypeModule.AiOverviewFeedback)
		ExpectFunction(FnResult3.mock.calls[1][2].propName).toBe("sentiment")
		ExpectFunction(FnResult3.mock.calls[1][3]).toBe("Charts")
	end)
	ItFunction("SHOULD send the explicit-feedback signal and event with the text on a submit", function()
		-- upvalues: Callback (upval), run (upval), ActionParams (upval), ExpectFunction (upval), FnResult (upval), FnResult2 (upval)
		local _, RunResult2 = run(Callback(), ActionParams)
		RunResult2.onSubmit("great overview")
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		ExpectFunction(FnResult.mock.calls[2][1]).toEqual({
			searchSessionId = "session-1",
			productSurface = "Unknown",
			signalType = "AiOverviewExplicitFeedback",
			payload = {
				sentiment = "thumbs_up",
				feedback_text = "great overview",
				query = "obby"
			}
		})
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult2).toHaveBeenCalledWith("Charts", {
			sentiment = "thumbs_up",
			searchSessionId = "session-1",
			query = "obby",
			didSubmit = true,
			feedbackText = "great overview"
		})
	end)
	ItFunction("SHOULD send the empty-text signal and event with didSubmit false when the user dismisses without a submit", function()
		-- upvalues: Callback (upval), run (upval), ActionParams (upval), ExpectFunction (upval), FnResult (upval), FnResult2 (upval)
		run(Callback(), ActionParams).onDismissed("user")
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		ExpectFunction(FnResult.mock.calls[2][1]).toEqual({
			searchSessionId = "session-1",
			productSurface = "Unknown",
			signalType = "AiOverviewExplicitFeedback",
			payload = {
				sentiment = "thumbs_up",
				feedback_text = "",
				query = "obby"
			}
		})
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult2).toHaveBeenCalledWith("Charts", {
			sentiment = "thumbs_up",
			searchSessionId = "session-1",
			query = "obby",
			didSubmit = false
		})
	end)
	ItFunction("SHOULD send nothing for the owner dismissal a submit causes, then the submission once", function()
		-- upvalues: Callback (upval), run (upval), ActionParams (upval), ExpectFunction (upval), FnResult (upval), FnResult2 (upval)
		local RunResult, RunResult2 = run(Callback(), ActionParams)
		RunResult.onDismissed("owner")
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult2).never.toHaveBeenCalled()
		RunResult2.onSubmit("text")
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult2.mock.calls[1][2].didSubmit).toBe(true)
	end)
	ItFunction("SHOULD send nothing more for a user dismissal after a submit", function()
		-- upvalues: Callback (upval), run (upval), ActionParams (upval), ExpectFunction (upval), FnResult (upval), FnResult2 (upval)
		local RunResult, RunResult2 = run(Callback(), ActionParams)
		RunResult2.onSubmit("text")
		RunResult.onDismissed("user")
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult2.mock.calls[1][2].didSubmit).toBe(true)
	end)
	ItFunction("SHOULD send the dismissal only once when the user dismisses twice", function()
		-- upvalues: Callback (upval), run (upval), ActionParams (upval), ExpectFunction (upval), FnResult (upval), FnResult2 (upval)
		local RunResult = run(Callback(), ActionParams)
		RunResult.onDismissed("user")
		RunResult.onDismissed("user")
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD report ActionNetworkRequestFailed when the signal is rejected", function()
		-- upvalues: Callback (upval), FnResult (upval), PromiseModule (upval), FnResult3 (upval), run (upval), ActionParams (upval), ExpectFunction (upval), SduiErrorType (upval), SduiActionTypeModule (upval), FnResult1 (upval)
		local CallbackResult = Callback()
		FnResult.mockImplementation(function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.reject("offline")
		end)
		local NewPromise = PromiseModule.new(function(Callback)
			-- upvalues: FnResult3 (upval)
			FnResult3.mockImplementation(function()
				-- upvalues: Callback (copy)
				Callback()
			end)
		end)
		run(CallbackResult, ActionParams)
		NewPromise:expect()
		ExpectFunction(FnResult3).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult3.mock.calls[1][1]).toBe(SduiErrorType.ActionNetworkRequestFailed)
		ExpectFunction(FnResult3.mock.calls[1][2].name).toBe(SduiActionTypeModule.AiOverviewFeedback)
		ExpectFunction(FnResult3.mock.calls[1][3]).toBe("Charts")
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD report the response code and error text of a rejected request", function()
		-- upvalues: Callback (upval), FnResult (upval), PromiseModule (upval), FnResult3 (upval), run (upval), ActionParams (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		FnResult.mockImplementation(function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.reject({ responseCode = 503, errorMessage = "unavailable" })
		end)
		local NewPromise = PromiseModule.new(function(Callback)
			-- upvalues: FnResult3 (upval)
			FnResult3.mockImplementation(function()
				-- upvalues: Callback (copy)
				Callback()
			end)
		end)
		run(CallbackResult, ActionParams)
		NewPromise:expect()
		ExpectFunction(FnResult3.mock.calls[1][2].message).toBe("503: unavailable")
	end)
	ItFunction("SHOULD report ActionNetworkRequestFailed when posting the signal throws", function()
		-- upvalues: Callback (upval), FnResult (upval), run (upval), ActionParams (upval), ExpectFunction (upval), FnResult3 (upval), SduiErrorType (upval), SduiActionTypeModule (upval), FnResult1 (upval)
		local CallbackResult = Callback()
		FnResult.mockImplementation(function()
			error("boom")
		end)
		ExpectFunction((run(CallbackResult, ActionParams))).never.toBeNil()
		ExpectFunction(FnResult3).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult3.mock.calls[1][1]).toBe(SduiErrorType.ActionNetworkRequestFailed)
		ExpectFunction(FnResult3.mock.calls[1][2].name).toBe(SduiActionTypeModule.AiOverviewFeedback)
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD send the Unknown product surface, which the proto cannot carry", function()
		-- upvalues: run (upval), Callback (upval), ExpectFunction (upval), FnResult (upval)
		run(Callback(), { sentiment = "thumbs_up" })
		ExpectFunction(FnResult.mock.calls[1][1].productSurface).toBe("Unknown")
	end)
end)