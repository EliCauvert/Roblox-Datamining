local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Tbl = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function _(p1)
	-- upvalues: Callback (copy), Tbl (copy)
	return Callback(p1 or { flags = Tbl })
end

local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local Copy = table.clone(Tbl)
Copy.FIntTimeToInteractiveTrackerSampleRate = 1000
local config = { sortId = "sort-a" }
local MockSduiPageDefinitionModule = require(RobloxAppHost.mockSduiPageDefinition)
local Copy1 = table.clone(MockSduiPageDefinitionModule.sduiPage)
Copy1.surfaceKey = "ChartsSortDetail"
local Copy2 = table.clone(MockSduiPageDefinitionModule)
Copy2.name = "ChartsSortDetail"
Copy2.route = "GamesList"
Copy2.sduiPage = table.freeze(Copy1)
Copy2.surfaceLoadTime = "ChartsSortDetail_SurfaceLoadTime"
local Frozen = table.freeze(Copy2)
local config1 = {
	dataKey = function(_): string
		return "ChartsSortDetail-sort-a?device=phone"
	end
}
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function customFieldsOf(p1, SduiPageLoadTimer)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == SduiPageLoadTimer then
			table.insert(List, value.data.customFields)
		end
	end
	return List
end

local function createPage()
	-- upvalues: Copy (copy), Callback (copy), Tbl (copy), RobloxAppHost (copy), Parent (copy), InstallAppSduiModule (copy), CreatePageFunction (copy), Frozen (copy), CreateSduiAdapterModule (copy), config1 (copy), config (copy)
	local CallbackResult = Callback({ flags = Copy } or { flags = Tbl })
	local Body = require(RobloxAppHost.pageFixtures)(require(Parent.DevPages.DevPages))["/mock-sdui-page/v1/page"].body
	local List = {}
	
	function CallbackResult.transport:request(p2)
		-- upvalues: List (copy)
		table.insert(List, p2)
		
		return function() end
	end
	
	require(Parent.AppSdui.Generated.SduiTypeRegistrations)()
	InstallAppSduiModule()
	
	return CallbackResult, CreatePageFunction({
		definition = Frozen,
		adapter = CreateSduiAdapterModule(Frozen, config1, config)
	}), function()
		-- upvalues: List (copy), Body (copy)
		table.remove(List, 1)({ ok = true, status = 200, body = Body, headers = {} })
	end
end

DescribeFunction("Charts sort detail events", function()
	-- upvalues: ItFunction (copy), createPage (copy), ExpectFunction (copy), customFieldsOf (copy), SduiPageTelemetryModule (copy)
	ItFunction("SHOULD key the status by the surface and the page timers by the page key", function()
		-- upvalues: createPage (upval), ExpectFunction (upval), customFieldsOf (upval), SduiPageTelemetryModule (upval)
		local Page, Page2, Page3 = createPage()
		table.clear(Page.recorded.telemetry)
		Page2.load()
		Page3()
		ExpectFunction((customFieldsOf(Page, SduiPageTelemetryModule.eventNames.Sdui_PageStatus))).toEqual({
			{
				pageKey = "ChartsSortDetail",
				route = "GamesList",
				statusCode = 200
			}
		})
		table.clear(Page.recorded.telemetry)
		Page2.refresh({ cause = "retry" })
		Page3()
		ExpectFunction(#customFieldsOf(Page, SduiPageTelemetryModule.eventNames.Sdui_PageLoadTimer)).toBe(0)
	end)
	ItFunction("SHOULD record the declared surface load time of a navigate session", function()
		-- upvalues: createPage (upval), ExpectFunction (upval)
		local Page, Page2, Page3 = createPage()
		table.clear(Page.recorded.telemetry)
		Page2.preload({
			key = "ChartsSortDetail-1",
			source = "navigate",
			at = Page.clock.now()
		})
		Page2.startPageTimer("ChartsSortDetail-1")
		Page2.markMounted()
		Page3()
		Page.advance(0.25)
		Page2.data(false).loadTimer.logComponentReady()
		local CustomFields = nil
		
		for _, value in Page.recorded.telemetry do
			if value.method == "LogEvent" and value.config.eventName == "marketplacePerformanceMetric" and value.data.customFields.metricName == "ChartsSortDetail_SurfaceLoadTime" then
				CustomFields = value.data.customFields
			end
		end
		ExpectFunction(CustomFields).never.toBeNil()
		ExpectFunction(CustomFields.page).toBe("navigate")
		local List = {}
		
		for _, value1 in Page.recorded.telemetry do
			if value1.method == "LogStat" and value1.config.eventName == "ChartsSortDetail_SurfaceLoadTime" then
				table.insert(List, value1.value)
			end
		end
		ExpectFunction(List).toEqual({ 250 })
	end)
end)