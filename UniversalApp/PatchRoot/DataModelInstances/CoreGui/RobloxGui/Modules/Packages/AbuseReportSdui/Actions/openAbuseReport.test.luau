local AbuseReportSdui = script:FindFirstAncestor("AbuseReportSdui")
local Parent = AbuseReportSdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback({})
	FnResult = Jest.fn()
end)

local function run(SduiOpenAbuseReportActionModule, ActionType, ActionParams)
	-- upvalues: FnResult (ref), Jest (copy)
	SduiOpenAbuseReportActionModule.handler({ actionType = ActionType, actionParams = ActionParams }, {}, {
		appPage = "Home",
		dependencies = {
			logger = { reportError = FnResult, reportCounter = Jest.fn() }
		}
	})
end

local function dialogCalls()
	-- upvalues: v1 (ref)
	local List = {}
	
	for _, call in v1.calls do
		if call.method == "showDialog" then
			table.insert(List, call)
		end
	end
	return List
end

local function expectSurface(Surface)
	-- upvalues: dialogCalls (copy), ExpectFunction (copy)
	local DialogCallsResult = dialogCalls()
	ExpectFunction(#DialogCallsResult).toBe(1)
	ExpectFunction(DialogCallsResult[1].arguments[1].route).toBe("PortPlaceholder")
	ExpectFunction(DialogCallsResult[1].arguments[1].routeParameters).toEqual({ surface = Surface })
end

DescribeFunction("OpenAbuseReport", function()
	-- upvalues: ItFunction (copy), run (copy), AbuseReportSdui (copy), ExpectFunction (copy), FnResult (ref), dialogCalls (copy), expectSurface (copy)
	ItFunction("SHOULD report InvalidActionParams and open nothing without actionParams", function()
		-- upvalues: run (upval), AbuseReportSdui (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(require(AbuseReportSdui.Generated.Actions.SduiOpenAbuseReportAction), "OpenAbuseReport", nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenAbuseReport",
			message = "Missing actionParams"
		}, "Home")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD open the PortPlaceholder Dialog for its surface", function()
		-- upvalues: run (upval), AbuseReportSdui (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(require(AbuseReportSdui.Generated.Actions.SduiOpenAbuseReportAction), "OpenAbuseReport", { targetId = "1", abuseVector = "Badge" })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("DynamicAbuseReport")
	end)
	ItFunction("SHOULD report a group announcement report without a groupId and open nothing", function()
		-- upvalues: run (upval), AbuseReportSdui (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(require(AbuseReportSdui.Generated.Actions.SduiOpenAbuseReportAction), "OpenAbuseReport", { targetId = "1", abuseVector = "group_announcement" })
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenAbuseReport",
			message = "Group announcement reports require a nonempty groupId"
		}, "Home")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD open the placeholder for a group announcement report with a groupId", function()
		-- upvalues: run (upval), AbuseReportSdui (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(require(AbuseReportSdui.Generated.Actions.SduiOpenAbuseReportAction), "OpenAbuseReport", {
			targetId = "1",
			abuseVector = "group_announcement",
			groupId = "2"
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(#dialogCalls()).toBe(1)
	end)
end)