local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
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
local ItemActionTelemetryModule = require(Parent.ServerConfiguredEvents.Generated.ItemActionTelemetry)
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local HttpService = game:GetService("HttpService")
local CreateFunction = require(Parent.PageRuntime.LoadTimer).create
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local v1 = require(RobloxAppHost.pageFixtures)(require(Parent.DevPages.DevPages))
local MockSduiPageDefinitionModule = require(RobloxAppHost.mockSduiPageDefinition)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function findConfigWithProp(p1, p2)
	-- upvalues: findConfigWithProp (copy)
	if type(p1) ~= "table" then
		return nil
	end
	local List = p1
	
	if p1.__isClientBinding then
		if type(p1.props) == "table" and p1.props[p2] ~= nil then
			return p1
		end
		List = {}
		local Props = p1.props or {}
		for _, prop in Props do
			table.insert(List, prop)
		end
		local NestedComponentConfigListPropSignalNames = p1.nestedComponentConfigListPropSignalNames or {}
		for nestedComponentConfigListPropSignalName in NestedComponentConfigListPropSignalNames do
			table.insert(List, p1.propSignals[nestedComponentConfigListPropSignalName](false).data)
		end
	end
	local ConfigWithProp = nil
	for _, value in List do
		ConfigWithProp = findConfigWithProp(value, p2)
		
		if ConfigWithProp then
			return ConfigWithProp
		end
	end
	return nil
end

DescribeFunction("MockSduiPage fixture", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), TelemetrySinkCheckModule (copy), Parent (copy), InstallAppSduiModule (copy), CreateSduiAdapterModule (copy), MockSduiPageDefinitionModule (copy), HttpService (copy), v1 (copy), findConfigWithProp (copy), ExpectFunction (copy), ItemActionTelemetryModule (copy)
	ItFunction("SHOULD send itemAction and itemActionShadow through the host when its Button is pressed", function()
		-- upvalues: Callback (upval), Flags (upval), TelemetrySinkCheckModule (upval), Parent (upval), InstallAppSduiModule (upval), CreateSduiAdapterModule (upval), MockSduiPageDefinitionModule (upval), HttpService (upval), v1 (upval), findConfigWithProp (upval), ExpectFunction (upval), ItemActionTelemetryModule (upval)
		local CallbackResult = Callback({ flags = Flags })
		TelemetrySinkCheckModule.markInput()
		require(Parent.AppSdui.Generated.SduiTypeRegistrations)()
		InstallAppSduiModule()
		local SduiAdapterModule = CreateSduiAdapterModule(MockSduiPageDefinitionModule, nil)
		local OnActivated = findConfigWithProp(SduiAdapterModule.apply(SduiAdapterModule.decode(HttpService:JSONDecode(v1["/mock-sdui-page/v1/page"].body), MockSduiPageDefinitionModule.data.request), nil).entries[MockSduiPageDefinitionModule.sduiPage.surfaceKey].config, "onActivated")
		ExpectFunction(OnActivated).never.toBeNil()
		table.clear(CallbackResult.recorded.telemetry)
		OnActivated.props.onActivated(nil, nil, nil)
		local EventNames = {}
		
		for _, value in CallbackResult.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			ItemActionTelemetryModule.eventNames.itemAction,
			ItemActionTelemetryModule.eventNames.itemActionShadow
		})
		local Data = CallbackResult.recorded.telemetry[1].data
		ExpectFunction(Data.eventContext).toBe("MockSduiPage")
		ExpectFunction(Data.customFields.actionType).toBe("SetPageScopeField")
		ExpectFunction(Data.customFields.itemId).toBe("mock-sdui-page-greeting-button")
		ExpectFunction(CallbackResult.recorded.telemetry[2].data.customFields).toEqual(Data.customFields)
	end)
end)
DescribeFunction("SDUI page events", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), Parent (copy), InstallAppSduiModule (copy), CreateSduiAdapterModule (copy), MockSduiPageDefinitionModule (copy), v1 (copy), CreateFunction (copy), HttpService (copy), ExpectFunction (copy), SduiPageTelemetryModule (copy)
	local function _(p3)
		local EventNames = {}
		
		for _, value in p3.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		return EventNames
	end
	
	ItFunction("SHOULD send status, payload size and outcome at settle, retries as they happen, and time each send", function()
		-- upvalues: Callback (upval), Flags (upval), Parent (upval), InstallAppSduiModule (upval), CreateSduiAdapterModule (upval), MockSduiPageDefinitionModule (upval), v1 (upval), CreateFunction (upval), HttpService (upval), ExpectFunction (upval), SduiPageTelemetryModule (upval)
		local CallbackResult = Callback({ flags = Flags })
		require(Parent.AppSdui.Generated.SduiTypeRegistrations)()
		InstallAppSduiModule()
		local SduiAdapterModule = CreateSduiAdapterModule(MockSduiPageDefinitionModule, nil)
		local Body: string = v1["/mock-sdui-page/v1/page"].body
		local Request = MockSduiPageDefinitionModule.data.request
		
		local function _()
			-- upvalues: CreateFunction (upval), SduiAdapterModule (copy), Request (copy)
			local CreateResult = CreateFunction()
			CreateResult.addSink(SduiAdapterModule.timing.sink)
			SduiAdapterModule.encodeRequest(Request, nil, CreateResult)
			
			return CreateResult
		end
		
		table.clear(CallbackResult.recorded.telemetry)
		local BodyReadyFunction: (any) -> () = SduiAdapterModule.timing.bodyReady
		local CreateResult = CreateFunction()
		CreateResult.addSink(SduiAdapterModule.timing.sink)
		SduiAdapterModule.encodeRequest(Request, nil, CreateResult)
		BodyReadyFunction(CreateResult)
		CallbackResult.advance(0.25)
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(HttpService:JSONDecode(Body), Request), nil)
		SduiAdapterModule.retry.onRetry(1)
		SduiAdapterModule.onSettled({
			isOk = true,
			response = { statusCode = 200, headers = {}, responseBody = Body }
		})
		local EventNames = {}
		
		for _, value in CallbackResult.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({
			SduiPageTelemetryModule.eventNames.Sdui_RequestRetry,
			SduiPageTelemetryModule.eventNames.Sdui_PageStatus,
			SduiPageTelemetryModule.eventNames.Sdui_PagePayloadSize,
			SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome
		})
		ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields).toEqual({
			pageKey = "MockSduiPage",
			route = "MockSduiPage",
			endpoint = "apis.roblox.com/mock-sdui-page/v1/page",
			attempt = 1
		})
		ExpectFunction(CallbackResult.recorded.telemetry[2].data.customFields).toEqual({
			pageKey = "MockSduiPage",
			route = "MockSduiPage",
			statusCode = 200
		})
		ExpectFunction(CallbackResult.recorded.telemetry[3].value).toBe((string.len(Body)))
		ExpectFunction(CallbackResult.recorded.telemetry[4].data.customFields).toEqual({
			pageKey = "MockSduiPage",
			route = "MockSduiPage",
			endpoint = "apis.roblox.com/mock-sdui-page/v1/page",
			outcome = "success",
			statusCode = 200
		})
		table.clear(CallbackResult.recorded.telemetry)
		ApplyResult.loadTimer.logComponentReady()
		local EventNames1 = {}
		
		for _, value1 in CallbackResult.recorded.telemetry do
			table.insert(EventNames1, value1.config.eventName)
		end
		ExpectFunction(EventNames1).toEqual({ SduiPageTelemetryModule.eventNames.Sdui_PageLoadTimer })
		local CustomFields = CallbackResult.recorded.telemetry[1].data.customFields
		ExpectFunction(CustomFields.pageKey).toBe("MockSduiPage")
		ExpectFunction(CustomFields.route).toBe("MockSduiPage")
		ExpectFunction(CustomFields.requestStatus).toBe("LoadedFromNetwork")
		ExpectFunction(CustomFields.startSource).toBe("UiRequestQueued")
		ExpectFunction(CustomFields.totalDurationMs).toBe(250)
		ExpectFunction(CustomFields.uiRequestDurationMs).toBe(250)
		ExpectFunction(CustomFields.netRoundTripTimeMs).toBeNil()
		table.clear(CallbackResult.recorded.telemetry)
		local CreateResult1 = CreateFunction()
		CreateResult1.addSink(SduiAdapterModule.timing.sink)
		SduiAdapterModule.encodeRequest(Request, nil, CreateResult1)
		CreateResult1.set("netTiming", { roundTripSec = 0.5, receiveSec = 0.25 })
		SduiAdapterModule.onSettled({
			isOk = false,
			response = { statusCode = 503, responseBody = "", headers = {} }
		})
		CreateResult1.finish()
		local EventNames2 = {}
		
		for _, value2 in CallbackResult.recorded.telemetry do
			table.insert(EventNames2, value2.config.eventName)
		end
		ExpectFunction(EventNames2).toEqual({
			SduiPageTelemetryModule.eventNames.Sdui_PageStatus,
			SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome,
			SduiPageTelemetryModule.eventNames.Sdui_PageLoadTimer
		})
		ExpectFunction(CallbackResult.recorded.telemetry[2].data.customFields.outcome).toBe("failure")
		local CustomFields1 = CallbackResult.recorded.telemetry[3].data.customFields
		ExpectFunction(CustomFields1.requestStatus).toBe("FailedToLoad")
		ExpectFunction(CustomFields1.netRoundTripTimeMs).toBe(500)
		ExpectFunction(CustomFields1.netDurationReceiveResponseMs).toBe(250)
		table.clear(CallbackResult.recorded.telemetry)
		local CreateResult2 = CreateFunction()
		CreateResult2.addSink(SduiAdapterModule.timing.sink)
		SduiAdapterModule.encodeRequest(Request, nil, CreateResult2)
		SduiAdapterModule.onSettled({ isOk = false, response = nil })
		CreateResult2.finish()
		local EventNames3 = {}
		
		for _, value3 in CallbackResult.recorded.telemetry do
			table.insert(EventNames3, value3.config.eventName)
		end
		ExpectFunction(EventNames3).toEqual({
			SduiPageTelemetryModule.eventNames.Sdui_PageStatus,
			SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome,
			SduiPageTelemetryModule.eventNames.Sdui_PageLoadTimer
		})
		ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields.statusCode).toBe("unknown")
		ExpectFunction(CallbackResult.recorded.telemetry[3].data.customFields.requestStatus).toBe("FailedToLoad")
	end)
end)