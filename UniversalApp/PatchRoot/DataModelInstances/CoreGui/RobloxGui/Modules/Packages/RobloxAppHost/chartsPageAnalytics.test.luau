local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function _(p1)
	-- upvalues: Callback (copy), Flags (copy)
	return Callback(p1 or { flags = Flags })
end

local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateFunction = require(Parent.SduiPage.sduiLoadTimer).create
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local MockSduiPageDefinitionModule = require(RobloxAppHost.mockSduiPageDefinition)
local Copy = table.clone(MockSduiPageDefinitionModule.sduiPage)
Copy.surfaceKey = "Games"
Copy.configKey = "ChartsPage"
local Frozen = table.freeze({
	name = "Charts",
	route = "Games",
	adapter = MockSduiPageDefinitionModule.adapter,
	data = MockSduiPageDefinitionModule.data,
	sduiPage = table.freeze(Copy)
})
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

DescribeFunction("Charts page events", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), RobloxAppHost (copy), Parent (copy), InstallAppSduiModule (copy), CreateSduiAdapterModule (copy), Frozen (copy), CreatePageFunction (copy), ExpectFunction (copy), customFieldsOf (copy), SduiPageTelemetryModule (copy), CreateFunction (copy)
	ItFunction("SHOULD key the status by the surface, and the page timers (a retry's startSource refresh) and the filter refetch timer by the configKey", function()
		-- upvalues: Callback (upval), Flags (upval), RobloxAppHost (upval), Parent (upval), InstallAppSduiModule (upval), CreateSduiAdapterModule (upval), Frozen (upval), CreatePageFunction (upval), ExpectFunction (upval), customFieldsOf (upval), SduiPageTelemetryModule (upval), CreateFunction (upval)
		local CallbackResult = Callback({ flags = Flags })
		local Body = require(RobloxAppHost.pageFixtures)(require(Parent.DevPages.DevPages))["/mock-sdui-page/v1/page"].body
		CallbackResult.respond(function()
			-- upvalues: Body (copy)
			return { ok = true, status = 200, body = Body, headers = {} }
		end)
		require(Parent.AppSdui.Generated.SduiTypeRegistrations)()
		InstallAppSduiModule()
		local Page = CreatePageFunction({
			definition = Frozen,
			adapter = CreateSduiAdapterModule(Frozen, nil)
		})
		table.clear(CallbackResult.recorded.telemetry)
		Page.load()
		ExpectFunction((customFieldsOf(CallbackResult, SduiPageTelemetryModule.eventNames.Sdui_PageStatus))).toEqual({
			{
				route = "Games",
				statusCode = 200,
				pageKey = Frozen.sduiPage.surfaceKey
			}
		})
		table.clear(CallbackResult.recorded.telemetry)
		Page.refresh({ cause = "retry" })
		ExpectFunction(#customFieldsOf(CallbackResult, SduiPageTelemetryModule.eventNames.Sdui_PageLoadTimer)).toBe(0)
		table.clear(CallbackResult.recorded.telemetry)
		local CreateResult = CreateFunction(Frozen.sduiPage.configKey, (require(Parent.SduiBuilder.sduiContextRouteInfo).freeze({ appPage = "Games" }, {
			route = {},
			pageData = {},
			entry = { key = "Games-1", name = "Games", scope = {} }
		})))
		CreateResult.start("filter_refetch")
		CreateResult.logRefreshComplete()
		local CustomFieldsOfResult = customFieldsOf(CallbackResult, SduiPageTelemetryModule.eventNames.Sdui_PageLoadTimer)
		ExpectFunction(#CustomFieldsOfResult).toBe(1)
		ExpectFunction(CustomFieldsOfResult[1].pageKey).toBe(Frozen.sduiPage.configKey)
		ExpectFunction(CustomFieldsOfResult[1].startSource).toBe("filter_refetch")
		ExpectFunction(CustomFieldsOfResult[1].route).toBe("Games")
	end)
end)