local Parent = script:FindFirstAncestor("SduiPage").Parent
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local t = {}
Jest.mock(Parent.SduiBuilder.Response.decodeSduiResponse, function()
	-- upvalues: t (copy)
	return function(p1)
		-- upvalues: t (upval)
		return t[buffer.tostring(p1.body)]
	end
end)
local Count = 0
local v1 = nil
Jest.mock(script.Parent.getSduiTemplateFetchStore, function()
	-- upvalues: Jest (copy), Count (ref), v1 (ref)
	local RequireActualResult = Jest.requireActual(script.Parent.getSduiTemplateFetchStore)
	
	return function()
		-- upvalues: Count (upval), v1 (upval), RequireActualResult (copy)
		Count += 1
		
		if v1 ~= nil and v1 < Count then
			error("pre-warm reads the template fetch store without end")
		end
		return RequireActualResult()
	end
end)
local SignalsModule = require(Parent.Signals)
local SduiLoggerModule = require(Parent.SduiBuilder.SduiLogger)
local SduiUsageRecorderModule = require(Parent.SduiBuilder.Analytics.SduiUsageRecorder)
local AllOnModule = require(Parent.Dev.PlatformFlagsDev.allOn)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local FetchSduiTemplatesModule = require(script.Parent.fetchSduiTemplates)
local SduiProtoModule = require(script.Parent.sduiProto)
local StartSduiLaunchPrewarmModule = require(script.Parent.startSduiLaunchPrewarm)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Template = {
	kind = {
		type = "Synthetic",
		value = {
			shared = { component_type = "UI_COMPONENT_TYPE_TEXT", data = {} },
			props = {
				text = {
					descriptor = { name = "StringProp" },
					kind = { type = "binding_path", value = "title" }
				}
			}
		}
	}
}

local function templatesResponse(p1)
	-- upvalues: Template (copy)
	local LandingName: string = `landing-{p1}`
	local SuggestionsName: string = `suggestions-{p1}`
	
	return {
		templates = {
			[LandingName] = { roblox_component = "Header", template = Template },
			[SuggestionsName] = { roblox_component = "Title", template = Template }
		},
		component_mappings = {
			{
				display_location = "DISPLAY_LOCATION_SEARCH_LANDING",
				roblox_component_to_template_id = { Header = LandingName }
			},
			{
				display_location = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
				roblox_component_to_template_id = { Title = SuggestionsName }
			}
		}
	}
end

local config = {
	request = {
		name = "GetSduiTemplates",
		method = "POST",
		base = "apis",
		path = "/landing-page-api/v1/templates",
		bodyField = "message",
		encoding = "protobuf",
		shouldSendAnalytics = false
	},
	entries = {
		{
			surfaceKey = "MockSearchLanding",
			displayLocation = "DISPLAY_LOCATION_SEARCH_LANDING"
		},
		{
			surfaceKey = "MockSuggestions",
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE"
		}
	}
}
local v2 = nil
BeforeEachFunction(function()
	-- upvalues: v2 (ref), Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), GetSduiLoggerFunction (copy), Jest (copy), SduiLoggerModule (copy)
	v2 = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
	v2.set.route("Home")
	InstallTestEnvironmentModule({
		getDependencies = function()
			-- upvalues: GetSduiLoggerFunction (upval)
			return { logger = GetSduiLoggerFunction() }
		end
	})
	local ReportError = Jest.spyOn(SduiLoggerModule, "reportError")
	ReportError.mockImplementation(function() end)
	ReportError.mockClear()
end)

local function _(): number
	-- upvalues: v2 (ref)
	local Count = 0
	
	for _, call in v2.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	return Count
end

local function timerKeys()
	-- upvalues: v2 (ref), SduiPageTelemetryModule (copy)
	local List = {}
	
	for _, value in v2.recorded.telemetry do
		if value.config.eventName == SduiPageTelemetryModule.eventNames.Sdui_PageLoadTimer then
			table.insert(List, value.data.customFields.pageKey)
		end
	end
	return List
end

local function requestedLocations()
	-- upvalues: v2 (ref), SduiProtoModule (copy)
	for _, call in v2.calls do
		if call.hostInterface == "transport" then
			return SduiProtoModule.resolveMessage("apppageplatform.templates.template_api_messages", "GetTemplatesRequest").decode(buffer.fromstring(call.arguments[1].body)).display_locations
		end
	end
	return nil
end

local function mappingOf(p1)
	-- upvalues: GetSduiTemplateStoreModule (copy)
	return GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId(p1)
end

ItFunction("SHOULD pre-warm every launch-list surface in one request once interactive, again on each sign-in, and report a failure once", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy), requestedLocations (copy), mappingOf (copy), GetSduiTemplateStoreModule (copy), timerKeys (copy), SduiLoggerModule (copy)
	local Ok = true
	local Body = "first"
	v2.respond(function(_)
		-- upvalues: Ok (ref), Body (ref)
		return {
			ok = Ok,
			status = if Ok then 200 else 404,
			body = Body,
			headers = {}
		}
	end)
	t.first = templatesResponse("1")
	t.second = templatesResponse("2")
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(Signal, config)
	local Count = 0
	
	for _, call in v2.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(0)
	Signal2(true)
	local Count1 = 0
	
	for _, call1 in v2.calls do
		if call1.hostInterface == "transport" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(1)
	ExpectFunction((requestedLocations())).toEqual({
		"DISPLAY_LOCATION_SEARCH_LANDING",
		"DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE"
	})
	ExpectFunction(mappingOf("MockSearchLanding")).toEqual({ Header = "landing-1" })
	ExpectFunction(mappingOf("MockSuggestions")).toEqual({ Title = "suggestions-1" })
	ExpectFunction(GetSduiTemplateStoreModule().getTemplate("suggestions-1")).never.toBeNil()
	ExpectFunction((timerKeys())).toEqual({ "MockSearchLandingPrewarm" })
	v2.set.identity(nil, "signedOut")
	local Count2 = 0
	
	for _, call2 in v2.calls do
		if call2.hostInterface == "transport" then
			Count2 += 1
		end
	end
	ExpectFunction(Count2).toBe(1)
	Body = "second"
	v2.set.identity(2, "signedIn")
	local Count3 = 0
	
	for _, call3 in v2.calls do
		if call3.hostInterface == "transport" then
			Count3 += 1
		end
	end
	ExpectFunction(Count3).toBe(2)
	ExpectFunction(mappingOf("MockSearchLanding")).toEqual({ Header = "landing-2" })
	ExpectFunction(mappingOf("MockSuggestions")).toEqual({ Title = "suggestions-2" })
	Ok = false
	v2.set.identity(nil, "signedOut")
	v2.set.identity(3, "signedIn")
	local Count4 = 0
	
	for _, call4 in v2.calls do
		if call4.hostInterface == "transport" then
			Count4 += 1
		end
	end
	ExpectFunction(Count4).toBe(3)
	local Calls = SduiLoggerModule.reportError.mock.calls
	ExpectFunction(#Calls).toBe(1)
	ExpectFunction(Calls[1][1]).toBe("FailedToPrewarmTemplates")
	ExpectFunction(Calls[1][2].name).toBe("MockSearchLanding,MockSuggestions")
	ExpectFunction(mappingOf("MockSuggestions")).toEqual({ Title = "suggestions-2" })
	StartSduiLaunchPrewarmModuleResult()
end)
ItFunction("SHOULD pre-warm again when the signed-in account switches without a sign-out", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy)
	v2.respond(function(_)
		return { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	local Count = 0
	
	for _, call in v2.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(1)
	v2.set.identity(2, "signedIn")
	local Count1 = 0
	
	for _, call1 in v2.calls do
		if call1.hostInterface == "transport" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(2)
	StartSduiLaunchPrewarmModuleResult()
end)
ItFunction("SHOULD send no load timer and no report for a pre-warm a sign-out cancels in flight", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy), timerKeys (copy), SduiLoggerModule (copy), mappingOf (copy)
	v2.respond(function(_)
		return { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	local HoldResult: () -> () = v2.hold()
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	local Count = 0
	
	for _, call in v2.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(1)
	v2.set.identity(nil, "signedOut")
	HoldResult()
	ExpectFunction((timerKeys())).toEqual({})
	ExpectFunction(SduiLoggerModule.reportError.mock.calls).toEqual({})
	ExpectFunction(mappingOf("MockSearchLanding")).toEqual({})
	StartSduiLaunchPrewarmModuleResult()
end)
ItFunction("SHOULD apply, time and report nothing of an in-flight pre-warm once the runner is stopped", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy), mappingOf (copy), GetSduiTemplateStoreModule (copy), SduiLoggerModule (copy)
	v2.respond(function(_)
		return { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	local HoldResult: () -> () = v2.hold()
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	local Count = 0
	
	for _, call in v2.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(1)
	local CountTelemetry = #v2.recorded.telemetry
	StartSduiLaunchPrewarmModuleResult()
	HoldResult()
	ExpectFunction(mappingOf("MockSearchLanding")).toEqual({})
	ExpectFunction(GetSduiTemplateStoreModule().getTemplate("landing-1")).toBeNil()
	ExpectFunction(#v2.recorded.telemetry).toBe(CountTelemetry)
	ExpectFunction(SduiLoggerModule.reportError.mock.calls).toEqual({})
end)
ItFunction("SHOULD record no template usage for either surface of the group's pre-warm", function()
	-- upvalues: Jest (copy), SduiUsageRecorderModule (copy), v2 (ref), t (copy), templatesResponse (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy), mappingOf (copy)
	local RecordComponentType = Jest.spyOn(SduiUsageRecorderModule, "recordComponentType")
	local IsTypeSamplingEnabled = Jest.spyOn(SduiUsageRecorderModule, "isTypeSamplingEnabled")
	IsTypeSamplingEnabled.mockReturnValue(true)
	v2.respond(function(_)
		return { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	ExpectFunction(mappingOf("MockSearchLanding")).toEqual({ Header = "landing-1" })
	ExpectFunction(mappingOf("MockSuggestions")).toEqual({ Title = "suggestions-1" })
	ExpectFunction(RecordComponentType.mock.calls).toEqual({})
	StartSduiLaunchPrewarmModuleResult()
	RecordComponentType.mockRestore()
	IsTypeSamplingEnabled.mockRestore()
end)
ItFunction("SHOULD apply the new user's mappings after an account switch whose transport answers later", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy), mappingOf (copy)
	v2.respond(function(_)
		return { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	t.second = templatesResponse("2")
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	ExpectFunction(mappingOf("MockSearchLanding")).toEqual({ Header = "landing-1" })
	local HoldResult: () -> () = v2.hold()
	v2.respond(function(_)
		return { ok = true, status = 200, body = "second", headers = {} }
	end)
	v2.set.identity(2, "signedIn")
	HoldResult()
	ExpectFunction(mappingOf("MockSearchLanding")).toEqual({ Header = "landing-2" })
	ExpectFunction(mappingOf("MockSuggestions")).toEqual({ Title = "suggestions-2" })
	StartSduiLaunchPrewarmModuleResult()
end)
ItFunction("SHOULD send no load timer for a stopped pre-warm that joined a feature's in-flight fetch", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), FetchSduiTemplatesModule (copy), config (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), ExpectFunction (copy), timerKeys (copy)
	v2.respond(function(_)
		return { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	local HoldResult: () -> () = v2.hold()
	FetchSduiTemplatesModule.forSurfaces({ request = config.request, surfaces = config.entries })
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	local Count = 0
	
	for _, call in v2.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(1)
	StartSduiLaunchPrewarmModuleResult()
	HoldResult()
	ExpectFunction((timerKeys())).toEqual({})
end)
ItFunction("SHOULD send no retry counter for a stopped pre-warm's request", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy), SduiPageTelemetryModule (copy)
	local Count = 0
	v2.respond(function(_)
		-- upvalues: Count (ref)
		Count += 1
		
		return if Count == 1 then { ok = false, status = 503, body = "", headers = {} } else { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	local Count1 = 0
	
	for _, call in v2.calls do
		if call.hostInterface == "transport" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(1)
	StartSduiLaunchPrewarmModuleResult()
	v2.advance(60)
	local Count2 = 0
	
	for _, call1 in v2.calls do
		if call1.hostInterface == "transport" then
			Count2 += 1
		end
	end
	ExpectFunction(Count2).toBe(2)
	
	for _, value in v2.recorded.telemetry do
		ExpectFunction(value.config.eventName).never.toBe(SduiPageTelemetryModule.eventNames.Sdui_RequestRetry)
	end
end)
ItFunction("SHOULD start a dropped pre-warm again at most once when the host is replaced while it is in flight", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy), Count (ref), v1 (ref), Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy)
	v2.respond(function(_)
		return { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	local HoldResult: () -> () = v2.hold()
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	local Count1 = 0
	
	for _, call in v2.calls do
		if call.hostInterface == "transport" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(1)
	Count = 0
	v1 = 20
	Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
	HoldResult()
	v1 = nil
	ExpectFunction(Count).toBe(1)
	StartSduiLaunchPrewarmModuleResult()
end)

local function retryCounters()
	-- upvalues: v2 (ref), SduiPageTelemetryModule (copy)
	local List = {}
	
	for _, value in v2.recorded.telemetry do
		if value.config.eventName == SduiPageTelemetryModule.eventNames.Sdui_RequestRetry then
			table.insert(List, `{value.data.customFields.pageKey}:{value.data.customFields.attempt}`)
		end
	end
	return List
end

local _ = function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy)
	local v3 = 0
	v2.respond(function(_)
		-- upvalues: v3 (ref)
		v3 += 1
		
		return if v3 == 1 then { ok = false, status = 503, body = "", headers = {} } else { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
end

ItFunction("SHOULD send the retry counter for a live pre-warm's retried request", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy), retryCounters (copy)
	local v3 = 0
	v2.respond(function(_)
		-- upvalues: v3 (ref)
		v3 += 1
		
		return if v3 == 1 then { ok = false, status = 503, body = "", headers = {} } else { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	v2.advance(60)
	ExpectFunction((retryCounters())).toEqual({ "TemplatePrewarm:1" })
	StartSduiLaunchPrewarmModuleResult()
end)
ItFunction("SHOULD send the retry counter for a feature's fetch that has no owner check", function()
	-- upvalues: v2 (ref), t (copy), templatesResponse (copy), FetchSduiTemplatesModule (copy), config (copy), ExpectFunction (copy), retryCounters (copy)
	local v3 = 0
	v2.respond(function(_)
		-- upvalues: v3 (ref)
		v3 += 1
		
		return if v3 == 1 then { ok = false, status = 503, body = "", headers = {} } else { ok = true, status = 200, body = "first", headers = {} }
	end)
	t.first = templatesResponse("1")
	FetchSduiTemplatesModule.forSurfaces({ request = config.request, surfaces = config.entries })
	v2.advance(60)
	ExpectFunction((retryCounters())).toEqual({ "TemplatePrewarm:1" })
end)
ItFunction("SHOULD send the template request at the SduiPageRequestPriority flag's value", function()
	-- upvalues: AllOnModule (copy), DefaultHostFlagsModule (copy), v2 (ref), Callback (copy), t (copy), templatesResponse (copy), StartSduiLaunchPrewarmModule (copy), SignalsModule (copy), config (copy), ExpectFunction (copy), mappingOf (copy)
	local Copy = table.clone(AllOnModule(DefaultHostFlagsModule()))
	Copy.FIntSduiPageRequestPriority = 5
	v2 = Callback({ flags = Copy })
	v2.set.route("Home")
	v2.respond(function(p1)
		return {
			ok = true,
			status = 200,
			body = `p{p1.priority}`,
			headers = {}
		}
	end)
	t.p5 = templatesResponse("1")
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	ExpectFunction(mappingOf("MockSearchLanding")).toEqual({ Header = "landing-1" })
	StartSduiLaunchPrewarmModuleResult()
end)
ItFunction("SHOULD retry a transport failure whose kind is ConnectFail", function()
	-- upvalues: v2 (ref), StartSduiLaunchPrewarmModule (copy), SignalsModule (copy), config (copy), ExpectFunction (copy)
	local Count = 0
	v2.respond(function(_)
		-- upvalues: Count (ref)
		Count += 1
		
		return {
			ok = false,
			status = 0,
			body = "offline",
			headers = {},
			httpError = Enum.HttpError.ConnectFail
		}
	end)
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	v2.advance(60)
	StartSduiLaunchPrewarmModuleResult()
	ExpectFunction(Count).toBe(3)
end)
ItFunction("SHOULD end a transport failure with no kind at once", function()
	-- upvalues: v2 (ref), StartSduiLaunchPrewarmModule (copy), SignalsModule (copy), config (copy), ExpectFunction (copy)
	local Count = 0
	v2.respond(function(_)
		-- upvalues: Count (ref)
		Count += 1
		
		return { ok = false, status = 0, body = "offline", headers = {} }
	end)
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	v2.advance(60)
	StartSduiLaunchPrewarmModuleResult()
	ExpectFunction(Count).toBe(1)
end)
ItFunction("SHOULD report FailedToDecodeResponse when the Template API answers a 2xx JSON body", function()
	-- upvalues: SduiLoggerModule (copy), v2 (ref), SignalsModule (copy), StartSduiLaunchPrewarmModule (copy), config (copy), ExpectFunction (copy)
	SduiLoggerModule.reportError.mockClear()
	v2.respond(function(_)
		return {
			ok = true,
			status = 200,
			body = "{}",
			headers = { ["Content-Type"] = "application/json" }
		}
	end)
	local StartSduiLaunchPrewarmModuleResult: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), config)
	local List = {}
	
	for _, call in SduiLoggerModule.reportError.mock.calls do
		table.insert(List, call[1])
	end
	local Count = 0
	
	for _, value in List do
		if value == "FailedToDecodeResponse" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(1)
	StartSduiLaunchPrewarmModuleResult()
end)