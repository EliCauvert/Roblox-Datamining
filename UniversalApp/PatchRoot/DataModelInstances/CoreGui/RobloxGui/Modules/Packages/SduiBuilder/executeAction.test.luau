local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local BeforeEachFunction = JestGlobalsModule.beforeEach
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn()
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy), SduiBuilder (copy), FnResult (copy)
	Callback()
	require(SduiBuilder.getSduiDefaultActionHandler)().set(FnResult)
end)
local FnResult1 = Jest.fn()
local FnResult2 = Jest.fn()
local FnResult3 = Jest.fn()
Jest.mock(SduiBuilder.getSduiActionHandlerRegistry, function()
	-- upvalues: FnResult3 (copy)
	return function()
		-- upvalues: FnResult3 (upval)
		return { get = FnResult3 }
	end
end)
local ExecuteActionModule = require(SduiBuilder.executeAction)
local SduiContextRouteInfoModule = require(SduiBuilder.sduiContextRouteInfo)

local function createMockSduiContext()
	-- upvalues: Jest (copy)
	return {
		appPage = "TestPage",
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
end

local function createMockAnalyticsContext()
	return { analyticsData = {}, ancestorAnalyticsData = {} }
end

DescribeFunction("executeAction", function()
	-- upvalues: BeforeEachFunction (copy), Jest (copy), ItFunction (copy), ExecuteActionModule (copy), createMockAnalyticsContext (copy), createMockSduiContext (copy), ExpectFunction (copy), FnResult3 (copy), FnResult (copy), FnResult1 (copy), SduiContextRouteInfoModule (copy), DescribeFunction (copy), FnResult2 (copy)
	BeforeEachFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	ItFunction("SHOULD return early if actionConfig is nil", function()
		-- upvalues: ExecuteActionModule (upval), createMockAnalyticsContext (upval), createMockSduiContext (upval), ExpectFunction (upval), FnResult3 (upval), FnResult (upval)
		ExecuteActionModule(nil, createMockAnalyticsContext(), (createMockSduiContext()))
		ExpectFunction(FnResult3).never.toHaveBeenCalled()
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD return early if no actionHandlerConfig found", function()
		-- upvalues: FnResult3 (upval), ExecuteActionModule (upval), createMockAnalyticsContext (upval), createMockSduiContext (upval), ExpectFunction (upval), FnResult (upval)
		FnResult3.mockReturnValueOnce(nil)
		ExecuteActionModule({ actionType = "Unknown" }, createMockAnalyticsContext(), (createMockSduiContext()))
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD call reportServerConfiguredAction when skipDefaultActionReport is false and no telemetryHandler", function()
		-- upvalues: FnResult3 (upval), FnResult1 (upval), createMockAnalyticsContext (upval), createMockSduiContext (upval), ExecuteActionModule (upval), ExpectFunction (upval), FnResult (upval)
		FnResult3.mockReturnValueOnce({ skipDefaultActionReport = false, handler = FnResult1 })
		ExecuteActionModule({ actionType = "Link" }, createMockAnalyticsContext(), (createMockSduiContext()))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD NOT call reportServerConfiguredAction when skipDefaultActionReport is true", function()
		-- upvalues: FnResult3 (upval), FnResult1 (upval), ExecuteActionModule (upval), createMockAnalyticsContext (upval), createMockSduiContext (upval), ExpectFunction (upval), FnResult (upval)
		FnResult3.mockReturnValueOnce({ skipDefaultActionReport = true, handler = FnResult1 })
		ExecuteActionModule({ actionType = "OpenGameDetails" }, createMockAnalyticsContext(), (createMockSduiContext()))
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD call handler with correct arguments", function()
		-- upvalues: FnResult3 (upval), FnResult1 (upval), createMockAnalyticsContext (upval), createMockSduiContext (upval), ExecuteActionModule (upval), ExpectFunction (upval)
		FnResult3.mockReturnValueOnce({ skipDefaultActionReport = false, handler = FnResult1 })
		local config = { actionType = "Link" }
		local MockAnalyticsContext = createMockAnalyticsContext()
		local MockSduiContext = createMockSduiContext()
		local t = {}
		ExecuteActionModule(config, MockAnalyticsContext, MockSduiContext, t)
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		local Call = FnResult1.mock.calls[1]
		ExpectFunction(Call[1]).toBe(config)
		ExpectFunction(Call[2]).toBe(MockAnalyticsContext)
		ExpectFunction(Call[3].appPage).toBe(MockSduiContext.appPage)
		ExpectFunction(Call[3].dependencies.logger).never.toBe(MockSduiContext.dependencies.logger)
		ExpectFunction(Call[4]).toBe(t)
	end)
	ItFunction("SHOULD keep the owners link through the action clone", function()
		-- upvalues: FnResult3 (upval), FnResult1 (upval), SduiContextRouteInfoModule (upval), createMockSduiContext (upval), ExecuteActionModule (upval), createMockAnalyticsContext (upval), ExpectFunction (upval)
		FnResult3.mockReturnValueOnce({ skipDefaultActionReport = true, handler = FnResult1 })
		local Frozen = table.freeze({})
		ExecuteActionModule({ actionType = "Link" }, createMockAnalyticsContext(), (SduiContextRouteInfoModule.freeze(createMockSduiContext(), Frozen)))
		local CallEntry = FnResult1.mock.calls[1][3]
		ExpectFunction(SduiContextRouteInfoModule.routeInfoOf(CallEntry)).toBe(Frozen)
		ExpectFunction(table.isfrozen(CallEntry)).toBe(true)
	end)
	DescribeFunction("telemetryHandler", function()
		-- upvalues: ItFunction (upval), FnResult3 (upval), FnResult1 (upval), FnResult2 (upval), createMockAnalyticsContext (upval), createMockSduiContext (upval), ExecuteActionModule (upval), ExpectFunction (upval), FnResult (upval)
		ItFunction("SHOULD pass correct arguments to telemetryHandler", function()
			-- upvalues: FnResult3 (upval), FnResult1 (upval), FnResult2 (upval), createMockAnalyticsContext (upval), createMockSduiContext (upval), ExecuteActionModule (upval), ExpectFunction (upval)
			FnResult3.mockReturnValueOnce({
				skipDefaultActionReport = false,
				handler = FnResult1,
				telemetryHandler = FnResult2
			})
			local config = { actionType = "Link" }
			local MockAnalyticsContext = createMockAnalyticsContext()
			local MockSduiContext = createMockSduiContext()
			ExecuteActionModule(config, MockAnalyticsContext, MockSduiContext)
			local Call = FnResult2.mock.calls[1]
			ExpectFunction(Call[1]).toBe(config)
			ExpectFunction(Call[2]).toBe(MockAnalyticsContext)
			ExpectFunction(Call[3].appPage).toBe(MockSduiContext.appPage)
			ExpectFunction(Call[3]).toBe(FnResult1.mock.calls[1][3])
		end)
		ItFunction("SHOULD fall back to reportServerConfiguredAction when no telemetryHandler and skipDefaultActionReport is false", function()
			-- upvalues: FnResult3 (upval), FnResult1 (upval), ExecuteActionModule (upval), createMockAnalyticsContext (upval), createMockSduiContext (upval), ExpectFunction (upval), FnResult2 (upval), FnResult (upval)
			FnResult3.mockReturnValueOnce({ skipDefaultActionReport = false, handler = FnResult1 })
			ExecuteActionModule({ actionType = "Link" }, createMockAnalyticsContext(), (createMockSduiContext()))
			ExpectFunction(FnResult2).never.toHaveBeenCalled()
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
			ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		end)
		ItFunction("SHOULD fire telemetryHandler and reportServerConfiguredAction when handler is nil (telemetry-only action)", function()
			-- upvalues: FnResult3 (upval), FnResult2 (upval), createMockAnalyticsContext (upval), createMockSduiContext (upval), ExecuteActionModule (upval), ExpectFunction (upval), FnResult1 (upval), FnResult (upval)
			FnResult3.mockReturnValueOnce({
				handler = nil,
				skipDefaultActionReport = false,
				telemetryHandler = FnResult2
			})
			ExecuteActionModule({ actionType = "Link" }, createMockAnalyticsContext(), (createMockSduiContext()))
			ExpectFunction(FnResult2).toHaveBeenCalledTimes(1)
			ExpectFunction(FnResult1).never.toHaveBeenCalled()
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		end)
	end)
end)