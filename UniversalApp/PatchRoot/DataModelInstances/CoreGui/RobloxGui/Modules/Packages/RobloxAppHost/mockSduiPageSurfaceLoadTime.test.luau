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
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local v1 = require(RobloxAppHost.pageFixtures)(require(Parent.DevPages.DevPages))
local Copy = table.clone(Tbl)
Copy.FIntTimeToInteractiveTrackerSampleRate = 1000
local Copy1 = table.clone(require(RobloxAppHost.mockSduiPageDefinition))
Copy1.surfaceLoadTime = "ChartsPage_SurfaceLoadTime"
local Frozen = table.freeze(Copy1)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function surfaceRow(p1)
	local CustomFields = nil
	for _, value in p1.recorded.telemetry do
		if value.method == "LogEvent" and value.config.eventName == "marketplacePerformanceMetric" then
			CustomFields = value.data.customFields
			
			if CustomFields.metricName == "ChartsPage_SurfaceLoadTime" then
				return CustomFields
			end
		end
	end
	return nil
end

local function milestoneNames(p2)
	local List = {}
	
	for _, value in game:GetService("HttpService"):JSONDecode(p2.milestones_json) do
		table.insert(List, value.name)
	end
	return List
end

local function createPage()
	-- upvalues: Copy (copy), Callback (copy), Tbl (copy), Parent (copy), InstallAppSduiModule (copy), CreatePageFunction (copy), Frozen (copy), CreateSduiAdapterModule (copy), v1 (copy)
	local CallbackResult = Callback({ flags = Copy } or { flags = Tbl })
	local List = {}
	
	function CallbackResult.transport:request(p3)
		-- upvalues: List (copy)
		table.insert(List, p3)
		
		return function() end
	end
	
	require(Parent.AppSdui.Generated.SduiTypeRegistrations)()
	InstallAppSduiModule()
	
	return CallbackResult, CreatePageFunction({
		definition = Frozen,
		adapter = CreateSduiAdapterModule(Frozen, nil)
	}), function()
		-- upvalues: List (copy), v1 (upval)
		table.remove(List, 1)({
			ok = true,
			status = 200,
			body = v1["/mock-sdui-page/v1/page"].body,
			headers = {}
		})
	end
end

DescribeFunction("MockSduiPage surface load time", function()
	-- upvalues: ItFunction (copy), createPage (copy), surfaceRow (copy), ExpectFunction (copy), milestoneNames (copy)
	ItFunction("SHOULD send a navigate session at the Body's ready, SurfaceMounted at the mount before the response", function()
		-- upvalues: createPage (upval), surfaceRow (upval), ExpectFunction (upval), milestoneNames (upval)
		local Page, Page2, Page3 = createPage()
		table.clear(Page.recorded.telemetry)
		Page2.preload({
			key = "MockSduiPage-1",
			source = "navigate",
			at = Page.clock.now()
		})
		Page2.startPageTimer("MockSduiPage-1")
		Page2.markMounted("MockSduiPage-1")
		Page3()
		Page.advance(0.25)
		Page2.data(false).loadTimer.logComponentReady()
		local SurfaceRowResult = surfaceRow(Page)
		ExpectFunction(SurfaceRowResult).never.toBeNil()
		ExpectFunction(SurfaceRowResult.page).toBe("navigate")
		ExpectFunction(SurfaceRowResult.coldStart).toBe(true)
		ExpectFunction(SurfaceRowResult.deltaMs).toBe(250)
		ExpectFunction((milestoneNames(SurfaceRowResult))).toEqual({
			"PrimaryDataStarted", "SurfaceMounted", "PrimaryDataReady",
			"DataProcessingStarted", "DataProcessingCompleted", "FunctionallyReady",
			"SurfaceReady"
		})
		local List = {}
		
		for _, value in Page.recorded.telemetry do
			if value.method == "LogStat" and value.config.eventName == "ChartsPage_SurfaceLoadTime" then
				table.insert(List, value.value)
			end
		end
		ExpectFunction(List).toEqual({ 250 })
	end)
	ItFunction("SHOULD stamp SurfaceMounted after the data milestones when the response arrives before the mount", function()
		-- upvalues: createPage (upval), ExpectFunction (upval), milestoneNames (upval), surfaceRow (upval)
		local Page, Page2, Page3 = createPage()
		table.clear(Page.recorded.telemetry)
		Page2.preload({
			key = "MockSduiPage-1",
			source = "navigate",
			at = Page.clock.now()
		})
		Page3()
		Page2.startPageTimer("MockSduiPage-1")
		Page2.markMounted("MockSduiPage-1")
		Page2.data(false).loadTimer.logComponentReady()
		ExpectFunction((milestoneNames((surfaceRow(Page))))).toEqual({
			"PrimaryDataStarted", "PrimaryDataReady", "DataProcessingStarted",
			"SurfaceMounted", "DataProcessingCompleted", "FunctionallyReady",
			"SurfaceReady"
		})
	end)
end)