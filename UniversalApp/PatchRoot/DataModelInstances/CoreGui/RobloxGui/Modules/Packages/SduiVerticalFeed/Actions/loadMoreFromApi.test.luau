local SduiVerticalFeed = script:FindFirstAncestor("SduiVerticalFeed")
local Parent = SduiVerticalFeed.Parent
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local v1 = nil
local List = {}
local LoadTimer = {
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
local FnResult1 = Jest.fn(function(): boolean
	return true
end)
local FnResult2 = Jest.fn(function()
	-- upvalues: List (copy), PromiseModule (copy)
	table.insert(List, { "loadMoreFromApi" })
	
	return PromiseModule.resolve()
end)
local Tbl = {}
local ConfigKey = nil
Jest.mock(Parent.SduiPage.getSduiRouteInfo, function()
	-- upvalues: ConfigKey (ref)
	return function()
		-- upvalues: ConfigKey (upval)
		return { route = { configKey = ConfigKey } }
	end
end)
Jest.mock(Parent.SduiPage.pageResources, function()
	-- upvalues: Tbl (copy)
	return {
		find = function(p1)
			-- upvalues: Tbl (upval)
			return if Tbl[p1] then {} else nil
		end
	}
end)
Jest.mock(Parent.SduiPage.sduiLoadTimer, function()
	-- upvalues: Jest (copy), Parent (copy), List (copy), LoadTimer (copy)
	local Copy = table.clone((Jest.requireActual(Parent.SduiPage.sduiLoadTimer)))
	
	function Copy.create(p1)
		-- upvalues: List (upval), LoadTimer (upval)
		table.insert(List, { "createLoadTimer", p1 })
		
		return LoadTimer
	end
	
	return Copy
end)
Jest.mock(Parent.SduiPage.List.canLoadMoreFromApi, function()
	-- upvalues: FnResult1 (copy)
	return FnResult1
end)
Jest.mock(Parent.SduiPage.loadMoreSduiPageFromApi, function()
	-- upvalues: FnResult2 (copy)
	return FnResult2
end)
local SduiLoadMoreFromApiActionModule = require(SduiVerticalFeed.Generated.Actions.SduiLoadMoreFromApiAction)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), List (copy), Tbl (copy), FnResult2 (copy), FnResult1 (copy), FnResult (ref), Jest (copy)
	v1 = Callback()
	table.clear(List)
	table.clear(Tbl)
	FnResult2.mockClear()
	FnResult1.mockClear()
	FnResult = Jest.fn()
end)

local function run(ActionParams, p1)
	-- upvalues: ConfigKey (ref), FnResult (ref), SduiLoadMoreFromApiActionModule (copy)
	ConfigKey = p1
	SduiLoadMoreFromApiActionModule.handler({
		actionType = "LoadMoreFromApi",
		actionParams = ActionParams
	}, {}, {
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	})
end

DescribeFunction("LoadMoreFromApi", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), FnResult2 (copy), v1 (ref), SduiPageTelemetryModule (copy), LoadTimer (copy), List (copy), FnResult1 (copy), Tbl (copy)
	ItFunction("SHOULD report InvalidActionParams and page nothing without actionParams, configKey or surfaceKey", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), FnResult2 (upval), v1 (upval)
		run(nil)
		run({ surfaceKey = "Home" })
		run({ configKey = "Home", surfaceKey = 7 })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "LoadMoreFromApi",
					message = "Missing actionParams"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "LoadMoreFromApi",
					message = "Invalid or missing configKey: nil",
					propName = "configKey"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "LoadMoreFromApi",
					message = "Invalid or missing surfaceKey: 7",
					propName = "surfaceKey"
				},
				"Home"
			}
		})
		ExpectFunction(FnResult2).never.toHaveBeenCalled()
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
	ItFunction("SHOULD send Sdui_LoadMoreFromApi and page the configKey's page under a loadMore timer", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), SduiPageTelemetryModule (upval), FnResult2 (upval), LoadTimer (upval), List (upval), FnResult (upval)
		run({ configKey = "HomeKey", surfaceKey = "Home" })
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(SduiPageTelemetryModule.eventNames.Sdui_LoadMoreFromApi)
		ExpectFunction(v1.recorded.telemetry[1].data.customFields).toEqual({ surfaceKey = "Home" })
		ExpectFunction(FnResult2).toHaveBeenCalledWith({ configKey = "HomeKey", loadTimer = LoadTimer })
		ExpectFunction(List).toEqual({
			{ "createLoadTimer", "Home" },
			{ "start", "loadMore" },
			{ "loadMoreFromApi" },
			{ "logRefreshComplete" }
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD still ask the page runtime, so it reports an unknown page, but start and finish no timer without a next page", function()
		-- upvalues: FnResult1 (upval), run (upval), ExpectFunction (upval), FnResult2 (upval), LoadTimer (upval), List (upval)
		FnResult1.mockImplementationOnce(function(): boolean
			return false
		end)
		run({ configKey = "HomeKey", surfaceKey = "Home" })
		ExpectFunction(FnResult2).toHaveBeenCalledWith({ configKey = "HomeKey", loadTimer = LoadTimer })
		ExpectFunction(List).toEqual({ { "createLoadTimer", "Home" }, { "loadMoreFromApi" } })
	end)
	ItFunction("SHOULD page the dispatching page's live key when the template's key names no live page", function()
		-- upvalues: Tbl (upval), run (upval), ExpectFunction (upval), FnResult2 (upval), LoadTimer (upval)
		Tbl["ChartsSortDetail-top?device=computer"] = true
		run({
			configKey = "ChartsSortDetail-top",
			surfaceKey = "ChartsSortDetail"
		}, "ChartsSortDetail-top?device=computer")
		ExpectFunction(FnResult2).toHaveBeenCalledWith({
			configKey = "ChartsSortDetail-top?device=computer",
			loadTimer = LoadTimer
		})
	end)
	ItFunction("SHOULD page the dispatching page's filtered key when the unfiltered page of the template's key is also live", function()
		-- upvalues: Tbl (upval), run (upval), ExpectFunction (upval), FnResult2 (upval), LoadTimer (upval)
		Tbl["ChartsSortDetail-top"] = true
		Tbl["ChartsSortDetail-top?device=computer"] = true
		run({
			configKey = "ChartsSortDetail-top",
			surfaceKey = "ChartsSortDetail"
		}, "ChartsSortDetail-top?device=computer")
		ExpectFunction(FnResult2).toHaveBeenCalledWith({
			configKey = "ChartsSortDetail-top?device=computer",
			loadTimer = LoadTimer
		})
	end)
	ItFunction("SHOULD keep the template's key when the live key only shares its prefix, not a filter suffix", function()
		-- upvalues: Tbl (upval), run (upval), ExpectFunction (upval), FnResult2 (upval), LoadTimer (upval)
		Tbl["ChartsSortDetail-1"] = true
		Tbl["ChartsSortDetail-10"] = true
		run({
			configKey = "ChartsSortDetail-1",
			surfaceKey = "ChartsSortDetail"
		}, "ChartsSortDetail-10")
		ExpectFunction(FnResult2).toHaveBeenCalledWith({ configKey = "ChartsSortDetail-1", loadTimer = LoadTimer })
	end)
	ItFunction("SHOULD keep the template's key when it names a live page", function()
		-- upvalues: Tbl (upval), run (upval), ExpectFunction (upval), FnResult2 (upval), LoadTimer (upval)
		Tbl.HomeKey = true
		Tbl.OtherKey = true
		run({ configKey = "HomeKey", surfaceKey = "Home" }, "OtherKey")
		ExpectFunction(FnResult2).toHaveBeenCalledWith({ configKey = "HomeKey", loadTimer = LoadTimer })
	end)
end)