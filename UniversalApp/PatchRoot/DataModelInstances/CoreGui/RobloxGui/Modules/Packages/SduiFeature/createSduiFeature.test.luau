local Parent = script:FindFirstAncestor("SduiFeature").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local t = {}
local config = { id = "en-us" }

local function toTemplateLocale(Text: string): string
	return (string.gsub(string.lower(Text), "-", "_"))
end

Jest.mock(Parent.SduiBuilder.templateLocale, function()
	-- upvalues: toTemplateLocale (copy), config (copy)
	return table.freeze({
		FALLBACK = "en_us",
		toTemplateLocale = toTemplateLocale,
		currentLocaleId = function()
			-- upvalues: config (upval)
			return config.id
		end,
		current = function(): string
			-- upvalues: config (upval)
			return (string.gsub(string.lower(config.id), "-", "_"))
		end
	})
end)
Jest.mock(Parent.SduiBuilder.Response.decodeSduiResponse, function()
	-- upvalues: t (copy)
	return function(p1)
		-- upvalues: t (upval)
		return t[buffer.tostring(p1.body)]
	end
end)
local SignalsModule = require(Parent.Signals)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local SduiLoggerModule = require(Parent.SduiBuilder.SduiLogger)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local CreateSduiFeatureModule = require(script.Parent.createSduiFeature)

local function _(p1)
	return p1
end

local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local Component = {
	name = "Probe",
	viewModel = function(p1)
		local Flag = false
		p1.scope.onDispose(function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		
		return {
			disposed = function()
				-- upvalues: Flag (ref)
				return Flag
			end
		}
	end
}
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
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: config (copy), v1 (ref), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), GetSduiLoggerFunction (copy), GetSduiNodeDefinitionsModule (copy), SduiComponentTypeModule (copy), InputsMappingFunction (copy), Component (copy), Jest (copy), SduiLoggerModule (copy)
	config.id = "en-us"
	v1 = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	v1.set.route("SearchLandingPage")
	InstallTestEnvironmentModule({
		getDependencies = function()
			-- upvalues: GetSduiLoggerFunction (upval)
			return { logger = GetSduiLoggerFunction() }
		end
	})
	GetSduiNodeDefinitionsModule().register(SduiComponentTypeModule.Text, function()
		-- upvalues: InputsMappingFunction (upval), Component (upval)
		return {
			mapping = InputsMappingFunction({
				component = Component,
				inputs = function()
					return {}
				end
			})
		}
	end)
	Jest.spyOn(SduiLoggerModule, "reportError").mockImplementation(function() end)
end)

local function response(Title)
	return {
		page_entries = {
			{
				page_entry = { roblox_component = "Title", identifier = "suggestions" },
				input_data = { kind = { type = "Synthetic", value = { title = Title } } }
			}
		}
	}
end

local Templates = {
	templates = { t1 = { roblox_component = "Title", template = Template } },
	component_mappings = {
		{
			display_location = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			roblox_component_to_template_id = { Title = "t1" }
		}
	}
}

local function sduiTelemetrySince(CountTelemetry: number)
	-- upvalues: v1 (ref)
	local List = {}
	
	for i = CountTelemetry + 1, #v1.recorded.telemetry do
		local TelemetryEntry = v1.recorded.telemetry[i]
		
		if string.sub(TelemetryEntry.config.eventName, 1, 5) == "Sdui_" then
			local CustomFields = if TelemetryEntry.data then TelemetryEntry.data.customFields else nil
			table.insert(List, {
				TelemetryEntry.config.eventName,
				if CustomFields then CustomFields.outcome or CustomFields.statusCode else nil
			})
		end
	end
	return List
end

local _ = function(): number
	-- upvalues: v1 (ref)
	local Count = 0
	
	for _, call in v1.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	return Count
end

local _ = function(p1)
	return if p1 then p1.props(false).analyticsContext.localAnalyticsData else nil
end

ItFunction("SHOULD keep the previous key's root until the new key settles, drop a response for an old locale and serve a fresh key", function()
	-- upvalues: SignalsModule (copy), CreateSduiFeatureModule (copy), v1 (ref), t (copy), Templates (copy), response (copy), ExpectFunction (copy), SduiLoggerModule (copy), CreateViewModelParentModule (copy), sduiTelemetrySince (copy), SduiPageTelemetryModule (copy)
	local EnUs, EnUs2 = SignalsModule.createSignal("en-us")
	local Ok = false
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "retainUntilSettled",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		localAnalyticsData = { prefix = { field = "prefix" } },
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1, p2): string
			-- upvalues: EnUs (copy)
			return `SearchAutocomplete-{EnUs(p2)}-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	local List = {}
	v1.respond(function(p1)
		-- upvalues: List (copy), Ok (ref)
		table.insert(List, p1.priority)
		
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			return {
				body = "templates",
				ok = Ok,
				status = if Ok then 200 else 404,
				headers = {}
			}
		else
			local Match: string? = string.match(p1.url, "/([^/]*)$")
			
			return {
				ok = Match ~= "x",
				status = if Match == "x" then 404 else 200,
				body = Match,
				headers = {}
			}
		end
	end)
	t.templates = Templates
	t.a = response("A")
	t.ab = response("AB")
	t.abc = response("ABC")
	local List1 = {}
	
	local function fetch(Prefix)
		-- upvalues: SduiFeatureModule (copy), List1 (copy)
		SduiFeatureModule.fetch({ prefix = Prefix }):andThen(function(Result)
			-- upvalues: List1 (upval), Prefix (copy)
			table.insert(List1, { prefix = Prefix, wasFresh = Result })
		end, function(_)
			-- upvalues: List1 (upval), Prefix (copy)
			table.insert(List1, { failed = true, prefix = Prefix })
		end)
	end
	
	fetch("a")
	local Count = 0
	
	for _, call in v1.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(1)
	ExpectFunction(SduiLoggerModule.reportError.mock.calls[1][1]).toBe("FailedToPrewarmTemplates")
	Ok = true
	fetch("a")
	local Count1 = 0
	
	for _, call1 in v1.calls do
		if call1.hostInterface == "transport" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(3)
	local Signal, Signal2 = SignalsModule.createSignal({ prefix = "a" })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local NewSduiFeature = SduiFeatureModule.create(ViewModelParentModule, { fields = Signal })
	local NodeResult = NewSduiFeature.node(false)
	ExpectFunction(NodeResult).never.toBeNil()
	ExpectFunction(if NodeResult then NodeResult.props(false).analyticsContext.localAnalyticsData else nil).toEqual({
		prefix = "a",
		configKey = "SearchAutocomplete-en-us-a",
		appPage = "SearchAutocomplete"
	})
	ExpectFunction(SduiFeatureModule.inputData({ prefix = "a" })).toEqual({ title = "A" })
	ExpectFunction(SduiFeatureModule.isFresh({ prefix = "a" })).toBe(true)
	ExpectFunction((sduiTelemetrySince(0))).toEqual({
		{ SduiPageTelemetryModule.eventNames.Sdui_PageStatus, 404 },
		{
			SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome,
			"failure"
		},
		{ SduiPageTelemetryModule.eventNames.Sdui_PageStatus, 200 },
		{ SduiPageTelemetryModule.eventNames.Sdui_PagePayloadSize },
		{
			SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome,
			"success"
		},
		{ SduiPageTelemetryModule.eventNames.Sdui_PageStatus, 200 },
		{ SduiPageTelemetryModule.eventNames.Sdui_PagePayloadSize },
		{
			SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome,
			"success"
		}
	})
	local Endpoint = nil
	
	for _, value in v1.recorded.telemetry do
		if value.config.eventName == SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome then
			Endpoint = value.data.customFields.endpoint
		end
	end
	ExpectFunction(Endpoint).toBe("apis.roblox.com/games-autocomplete/v2/get-suggestion/{prefix}")
	ExpectFunction(NewSduiFeature.status(false)).toBe("Ready")
	local HoldResult: () -> () = v1.hold()
	Signal2({ prefix = "ab" })
	fetch("ab")
	ExpectFunction(NewSduiFeature.displayed(false).prefix).toBe("a")
	local NodeResult1 = NewSduiFeature.node(false)
	ExpectFunction((if NodeResult1 then NodeResult1.props(false).analyticsContext.localAnalyticsData else nil).prefix).toBe("a")
	HoldResult()
	ExpectFunction(NewSduiFeature.displayed(false).prefix).toBe("ab")
	local NodeResult2 = NewSduiFeature.node(false)
	ExpectFunction((if NodeResult2 then NodeResult2.props(false).analyticsContext.localAnalyticsData else nil).prefix).toBe("ab")
	local HoldResult1: () -> () = v1.hold()
	Signal2({ prefix = "abc" })
	fetch("abc")
	local CountTelemetry = #v1.recorded.telemetry
	EnUs2("de-de")
	HoldResult1()
	ExpectFunction(SduiFeatureModule.status({ prefix = "abc" })(false)).toBe("NotReady")
	EnUs2("en-us")
	ExpectFunction(SduiFeatureModule.status({ prefix = "abc" })(false)).toBe("NotReady")
	ExpectFunction(NewSduiFeature.displayed(false).prefix).toBe("ab")
	ExpectFunction((sduiTelemetrySince(CountTelemetry))).toEqual({
		{ SduiPageTelemetryModule.eventNames.Sdui_PageStatus, 200 },
		{
			SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome,
			"success"
		}
	})
	Signal2({ prefix = "x" })
	fetch("x")
	ExpectFunction(SduiFeatureModule.status({ prefix = "x" })(false)).toBe("Failed")
	ExpectFunction(NewSduiFeature.displayed(false).prefix).toBe("x")
	ExpectFunction(NewSduiFeature.node(false)).toBeNil()
	v1.takeReportedErrors()
	local Count2 = 0
	
	for _, call2 in v1.calls do
		if call2.hostInterface == "transport" then
			Count2 += 1
		end
	end
	Signal2({ prefix = "a" })
	local NodeResult3 = NewSduiFeature.node(false)
	ExpectFunction((if NodeResult3 then NodeResult3.props(false).analyticsContext.localAnalyticsData else nil).prefix).toBe("a")
	fetch("a")
	local Count11 = 0
	
	for _, call3 in v1.calls do
		if call3.hostInterface == "transport" then
			Count11 += 1
		end
	end
	ExpectFunction(Count11).toBe(Count2)
	ExpectFunction(List1).toEqual({
		{ prefix = "a", failed = true },
		{ prefix = "a", wasFresh = false },
		{ prefix = "ab", wasFresh = false },
		{ prefix = "abc", wasFresh = false },
		{ prefix = "x", failed = true },
		{ prefix = "a", wasFresh = true }
	})
	
	for _, value1 in List do
		ExpectFunction(value1).toBe(1)
	end
	local ToBeFunction: (any) -> () = ExpectFunction(#List).toBe
	local Count3 = 0
	
	for _, call4 in v1.calls do
		if call4.hostInterface == "transport" then
			Count3 += 1
		end
	end
	ToBeFunction(Count3)
	local ComponentResult = NewSduiFeature.node(false).component(false)
	ExpectFunction(ComponentResult.disposed()).toBe(false)
	ViewModelParentModule2()
	ExpectFunction(ComponentResult.disposed()).toBe(true)
end)
ItFunction("SHOULD render the templates its response carries, join an in-flight key, send a failed key again and share one key between regions", function()
	-- upvalues: CreateSduiFeatureModule (copy), v1 (ref), t (copy), Template (copy), SignalsModule (copy), CreateViewModelParentModule (copy), ExpectFunction (copy)
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "GameDetails",
		contentIdentifier = "sheet",
		display = "current",
		request = {
			name = "GetGameDetails",
			method = "GET",
			base = "apis",
			path = "/game-details/v1/{gameId}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		keyOf = function(p1): string
			return `GameDetails-{p1.gameId}`
		end
	})
	local Ok = false
	v1.respond(function()
		-- upvalues: Ok (ref)
		return {
			body = "game",
			ok = Ok,
			status = if Ok then 200 else 404,
			headers = {}
		}
	end)
	t.game = {
		templates = { t1 = { roblox_component = "Title", template = Template } },
		page_entries = {
			{
				page_entry = { roblox_component = "Title", identifier = "sheet" },
				input_data = {
					kind = { type = "Synthetic", value = { title = "Sheet" } }
				}
			},
			{
				page_entry = { roblox_component = "Title", identifier = "peek" },
				input_data = {
					kind = { type = "Synthetic", value = { title = "Peek" } }
				}
			}
		}
	}
	local Signal = SignalsModule.createSignal({ gameId = "1" })
	local ViewModelParentModule = CreateViewModelParentModule()
	local NewSduiFeature = SduiFeatureModule.create(ViewModelParentModule, { identifier = "sheet", fields = Signal })
	local NewSduiFeature1 = SduiFeatureModule.create(ViewModelParentModule, { identifier = "peek", fields = Signal })
	SduiFeatureModule.fetch({ gameId = "1" }):andThen(function() end, function() end)
	ExpectFunction(SduiFeatureModule.status({ gameId = "1" })(false)).toBe("Failed")
	ExpectFunction(NewSduiFeature.status(false)).toBe("Failed")
	ExpectFunction(NewSduiFeature.node(false)).toBeNil()
	v1.takeReportedErrors()
	Ok = true
	local Count = 0
	
	for _, call in v1.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	local HoldResult: () -> () = v1.hold()
	SduiFeatureModule.fetch({ gameId = "1" })
	SduiFeatureModule.fetch({ gameId = "1" })
	local Count1 = 0
	
	for _, call1 in v1.calls do
		if call1.hostInterface == "transport" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(Count + 1)
	HoldResult()
	ExpectFunction(SduiFeatureModule.isFresh({ gameId = "1" })).toBe(true)
	local NodeResult = NewSduiFeature.node(false)
	ExpectFunction((if NodeResult then NodeResult.props(false).analyticsContext.localAnalyticsData else nil).configKey).toBe("GameDetails-1")
	ExpectFunction(NewSduiFeature.node(false).component(false)).never.toBe(NewSduiFeature1.node(false).component(false))
	ExpectFunction(NewSduiFeature.status(false)).toBe("Ready")
end)
ItFunction("SHOULD fetch the templates again when a store refresh re-sends the key that failed on them", function()
	-- upvalues: CreateSduiFeatureModule (copy), v1 (ref), t (copy), Templates (copy), response (copy), ExpectFunction (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local Ok = false
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1): string
			return `SearchAutocomplete-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	v1.respond(function(p1)
		-- upvalues: Ok (ref)
		return if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then {
			body = "templates",
			ok = Ok,
			status = if Ok then 200 else 404,
			headers = {}
		} else { ok = true, status = 200, body = "a", headers = {} }
	end)
	t.templates = Templates
	t.a = response("A")
	SduiFeatureModule.fetch({ prefix = "a" })
	ExpectFunction(SduiFeatureModule.isFresh({ prefix = "a" })).toBe(false)
	Ok = true
	GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").refresh("test")
	ExpectFunction(SduiFeatureModule.isFresh({ prefix = "a" })).toBe(true)
end)

local function templatedDeclaration()
	return {
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1): string
			return `SearchAutocomplete-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	}
end

local _ = function(p1)
	-- upvalues: v1 (ref), t (copy), Templates (copy), response (copy)
	v1.respond(function(p2)
		-- upvalues: p1 (copy)
		if string.find(p2.url, "/landing-page-api/v1/templates", 1, true) then
			local Ok = p1()
			
			return {
				body = "templates",
				ok = Ok,
				status = if Ok then 200 else 404,
				headers = {}
			}
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.templates = Templates
	t.a = response("A")
end

ItFunction("SHOULD report and keep the content send of every re-send after a templates failure", function()
	-- upvalues: CreateSduiFeatureModule (copy), templatedDeclaration (copy), v1 (ref), t (copy), Templates (copy), response (copy), ExpectFunction (copy), sduiTelemetrySince (copy), SduiPageTelemetryModule (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local Flag = false
	local SduiFeatureModule = CreateSduiFeatureModule((templatedDeclaration()))
	
	local function v80()
		-- upvalues: Flag (ref)
		return Flag
	end
	
	v1.respond(function(p1)
		-- upvalues: v80 (copy)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			local Ok = v80()
			
			return {
				body = "templates",
				ok = Ok,
				status = if Ok then 200 else 404,
				headers = {}
			}
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.templates = Templates
	t.a = response("A")
	SduiFeatureModule.fetch({ prefix = "a" })
	Flag = true
	GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").refresh("test")
	ExpectFunction(SduiFeatureModule.isFresh({ prefix = "a" })).toBe(true)
	local CountTelemetry = #v1.recorded.telemetry
	GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").refresh("test")
	local List = {}
	
	for _, value in sduiTelemetrySince(CountTelemetry) do
		if value[1] == SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome then
			table.insert(List, value[2])
		end
	end
	ExpectFunction(List).toEqual({ "success" })
end)
ItFunction("SHOULD fetch the templates again on a refresh after two overlapping fetches both failed on them", function()
	-- upvalues: CreateSduiFeatureModule (copy), templatedDeclaration (copy), v1 (ref), t (copy), Templates (copy), response (copy), ExpectFunction (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local Flag = false
	local SduiFeatureModule = CreateSduiFeatureModule((templatedDeclaration()))
	
	local function v86()
		-- upvalues: Flag (ref)
		return Flag
	end
	
	v1.respond(function(p1)
		-- upvalues: v86 (copy)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			local Ok = v86()
			
			return {
				body = "templates",
				ok = Ok,
				status = if Ok then 200 else 404,
				headers = {}
			}
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.templates = Templates
	t.a = response("A")
	local HoldResult: () -> () = v1.hold()
	SduiFeatureModule.fetch({ prefix = "a" })
	SduiFeatureModule.fetch({ prefix = "a" })
	HoldResult()
	ExpectFunction(SduiFeatureModule.isFresh({ prefix = "a" })).toBe(false)
	Flag = true
	GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").refresh("test")
	ExpectFunction(SduiFeatureModule.isFresh({ prefix = "a" })).toBe(true)
end)
ItFunction("SHOULD recover on a refresh when a fetch failed on the templates while a re-send of its key was in flight", function()
	-- upvalues: CreateSduiFeatureModule (copy), templatedDeclaration (copy), v1 (ref), t (copy), Templates (copy), response (copy), ExpectFunction (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local Flag = false
	local Count = 0
	local SduiFeatureModule = CreateSduiFeatureModule((templatedDeclaration()))
	
	local function v92()
		-- upvalues: Count (ref), Flag (ref)
		Count += 1
		
		return Flag
	end
	
	v1.respond(function(p1)
		-- upvalues: v92 (copy)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			local Ok = v92()
			
			return {
				body = "templates",
				ok = Ok,
				status = if Ok then 200 else 404,
				headers = {}
			}
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.templates = Templates
	t.a = response("A")
	SduiFeatureModule.fetch({ prefix = "a" })
	ExpectFunction(SduiFeatureModule.status({ prefix = "a" })(false)).toBe("Failed")
	local HoldResult: () -> () = v1.hold()
	SduiFeatureModule.fetch({ prefix = "a" })
	GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").refresh("test")
	HoldResult()
	Flag = true
	local Count1: number = Count
	GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").refresh("test")
	ExpectFunction(Count).toBe(Count1 + 1)
	ExpectFunction(SduiFeatureModule.isFresh({ prefix = "a" })).toBe(true)
	ExpectFunction(SduiFeatureModule.status({ prefix = "a" })(false)).toBe("Ready")
end)
ItFunction("SHOULD fetch the templates once per failed fetch and again only on a refresh", function()
	-- upvalues: CreateSduiFeatureModule (copy), templatedDeclaration (copy), v1 (ref), t (copy), Templates (copy), response (copy), SduiLoggerModule (copy), sduiTelemetrySince (copy), SduiPageTelemetryModule (copy), ExpectFunction (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local Flag = false
	local Count = 0
	local SduiFeatureModule = CreateSduiFeatureModule((templatedDeclaration()))
	
	local function v99()
		-- upvalues: Count (ref), Flag (ref)
		Count += 1
		
		return Flag
	end
	
	v1.respond(function(p1)
		-- upvalues: v99 (copy)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			local Ok = v99()
			
			return {
				body = "templates",
				ok = Ok,
				status = if Ok then 200 else 404,
				headers = {}
			}
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.templates = Templates
	t.a = response("A")
	local ReportError = SduiLoggerModule.reportError
	ReportError.mockClear()
	
	local function _(): number
		-- upvalues: ReportError (copy)
		local Count = 0
		
		for _, call in ReportError.mock.calls do
			if call[1] == "FailedToPrewarmTemplates" then
				Count += 1
			end
		end
		return Count
	end
	
	local function outcomesSince(CountTelemetry)
		-- upvalues: sduiTelemetrySince (upval), SduiPageTelemetryModule (upval)
		local List = {}
		
		for _, value in sduiTelemetrySince(CountTelemetry) do
			if value[1] == SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome then
				table.insert(List, value[2])
			end
		end
		return List
	end
	
	local CountTelemetry = #v1.recorded.telemetry
	SduiFeatureModule.fetch({ prefix = "a" })
	ExpectFunction(Count).toBe(1)
	local Count1 = 0
	
	for _, call in ReportError.mock.calls do
		if call[1] == "FailedToPrewarmTemplates" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(1)
	local Count2 = #outcomesSince(CountTelemetry)
	SduiFeatureModule.fetch({ prefix = "a" })
	ExpectFunction(Count).toBe(2)
	local Count3 = 0
	
	for _, call1 in ReportError.mock.calls do
		if call1[1] == "FailedToPrewarmTemplates" then
			Count3 += 1
		end
	end
	ExpectFunction(Count3).toBe(2)
	ExpectFunction(#outcomesSince(CountTelemetry)).toBe(Count2 * 2)
	Flag = true
	GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").refresh("test")
	ExpectFunction(Count).toBe(3)
	ExpectFunction(SduiFeatureModule.isFresh({ prefix = "a" })).toBe(true)
	local OutcomesSinceResult = outcomesSince(CountTelemetry)
	ExpectFunction(#OutcomesSinceResult).toBeGreaterThan(Count2 * 2)
	ExpectFunction(OutcomesSinceResult[#OutcomesSinceResult]).toBe("success")
end)
ItFunction("SHOULD rebuild a key's shown content once, with no send, when a live mapping names another template", function()
	-- upvalues: Parent (copy), CreateSduiFeatureModule (copy), v1 (ref), t (copy), Templates (copy), response (copy), ExpectFunction (copy), SignalsModule (copy), Template (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1): string
			return `SearchAutocomplete-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	v1.respond(function(p1)
		return {
			ok = true,
			status = 200,
			body = if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then "templates" else "a",
			headers = {}
		}
	end)
	t.templates = Templates
	t.a = response("A")
	SduiFeatureModule.fetch({ prefix = "a" })
	local Callback = ExpectFunction
	local DataResult = 0
	
	for _, call in v1.calls do
		if call.hostInterface == "transport" then
			DataResult += 1
		end
	end
	Callback(DataResult).toBe(2)
	local DataFunction = GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").data
	local Count = 0
	DataResult = DataFunction(false)
	local Effect: () -> () = SignalsModule.createEffect(function(p1)
		-- upvalues: DataFunction (copy), DataResult (ref), Count (ref)
		local DataResult1 = DataFunction(p1)
		
		if DataResult1 ~= DataResult then
			DataResult = DataResult1
			Count += 1
		end
	end)
	
	local function live(Title)
		-- upvalues: GetSduiTemplateStoreModule (copy), Template (upval)
		GetSduiTemplateStoreModule().applyLive({
			surfaceKey = "SearchAutocomplete",
			locale = "en_us",
			isCompleteMapping = true,
			templates = { [Title] = Template },
			mapping = { Title = Title }
		})
	end
	
	live("t1")
	ExpectFunction(Count).toBe(0)
	live("t2")
	ExpectFunction(Count).toBe(1)
	local Count1 = 0
	
	for _, call1 in v1.calls do
		if call1.hostInterface == "transport" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(2)
	Effect()
end)
ItFunction("SHOULD build a key's content from cached templates without waiting for the Template API, which is still sent", function()
	-- upvalues: Parent (copy), CreateSduiFeatureModule (copy), v1 (ref), t (copy), response (copy), ExpectFunction (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	local SduiTemplateBundleModule = require(Parent.SduiBuilder.sduiTemplateBundle)
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1): string
			return `SearchAutocomplete-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	SduiTemplateBundleModule.set({
		bundleId = "test-bundle",
		mappings = { SearchAutocomplete = { Title = "bundled-title" } },
		templates = {
			["bundled-title"] = function()
				-- upvalues: ServiceContractsProtoModule (copy)
				return {
					compression = "none",
					body = buffer.tostring(ServiceContractsProtoModule.apppageplatform.shared.ui_component_schema.UiComponentSchema.jsonDecode({ view = { shared = { component_type = 203 } } }):encode())
				}
			end
		},
		literals = function()
			return {}
		end
	})
	local Count = 0
	v1.respond(function(p1)
		-- upvalues: Count (ref)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			Count += 1
			
			return {
				ok = false,
				status = 404,
				body = "templates",
				headers = {}
			}
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.a = response("A")
	SduiFeatureModule.fetch({ prefix = "a" })
	ExpectFunction(GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").data(false)).never.toBeNil()
	ExpectFunction(Count).toBe(1)
end)
ItFunction("SHOULD still send the Template API when its templates came from a live mapping, and replace them at once when it answers", function()
	-- upvalues: Parent (copy), CreateSduiFeatureModule (copy), Template (copy), v1 (ref), t (copy), Templates (copy), response (copy), ExpectFunction (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1): string
			return `SearchAutocomplete-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	GetSduiTemplateStoreModule().applyLive({
		surfaceKey = "SearchAutocomplete",
		locale = "en_us",
		isCompleteMapping = true,
		templates = { live1 = Template },
		mapping = { Title = "live1" }
	})
	v1.respond(function(p1)
		return {
			ok = true,
			status = 200,
			body = if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then "templates" else "a",
			headers = {}
		}
	end)
	t.templates = Templates
	t.a = response("A")
	local List = {}
	local RequestFunction = v1.transport.request
	
	function v1.transport.request(p1, p2)
		-- upvalues: List (copy), RequestFunction (copy)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			table.insert(List, function()
				-- upvalues: RequestFunction (upval), p1 (copy), p2 (copy)
				RequestFunction(p1, p2)
			end)
			
			return function() end
		else
			return RequestFunction(p1, p2)
		end
	end
	
	SduiFeatureModule.fetch({ prefix = "a" })
	ExpectFunction(#List).toBe(1)
	local DataFunction = GetSduiFeatureStoreModule().entry("SearchAutocomplete-a").data
	local DataResult = DataFunction(false)
	ExpectFunction(DataResult).never.toBeNil()
	ExpectFunction(GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("SearchAutocomplete").Title).toBe("live1")
	List[1]()
	ExpectFunction(GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("SearchAutocomplete").Title).toBe("t1")
	ExpectFunction(DataFunction(false)).never.toBe(DataResult)
end)
ItFunction("SHOULD send the Template API fetch of cached templates once while it fails, not on every fetch", function()
	-- upvalues: Parent (copy), CreateSduiFeatureModule (copy), v1 (ref), t (copy), response (copy), SduiLoggerModule (copy), ExpectFunction (copy)
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	local SduiTemplateBundleModule = require(Parent.SduiBuilder.sduiTemplateBundle)
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1): string
			return `SearchAutocomplete-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	SduiTemplateBundleModule.set({
		bundleId = "test-bundle",
		mappings = { SearchAutocomplete = { Title = "bundled-title" } },
		templates = {
			["bundled-title"] = function()
				-- upvalues: ServiceContractsProtoModule (copy)
				return {
					compression = "none",
					body = buffer.tostring(ServiceContractsProtoModule.apppageplatform.shared.ui_component_schema.UiComponentSchema.jsonDecode({ view = { shared = { component_type = 203 } } }):encode())
				}
			end
		},
		literals = function()
			return {}
		end
	})
	local Count = 0
	v1.respond(function(p1)
		-- upvalues: Count (ref)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			Count += 1
			
			return {
				ok = false,
				status = 404,
				body = "templates",
				headers = {}
			}
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.a = response("A")
	local ReportError = SduiLoggerModule.reportError
	ReportError.mockClear()
	
	for _, Prefix in { "a", "ab", "abc" } do
		SduiFeatureModule.fetch({ prefix = Prefix })
	end
	ExpectFunction(Count).toBe(1)
	local Count1 = 0
	
	for _, call in ReportError.mock.calls do
		if call[1] == "FailedToPrewarmTemplates" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(1)
	v1.advance(61)
	SduiFeatureModule.fetch({ prefix = "abcd" })
	SduiFeatureModule.fetch({ prefix = "abcde" })
	ExpectFunction(Count).toBe(2)
end)
ItFunction("SHOULD fail the key when its templates are not cached and the Template API fails", function()
	-- upvalues: CreateSduiFeatureModule (copy), v1 (ref), t (copy), response (copy), ExpectFunction (copy)
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1): string
			return `SearchAutocomplete-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	local Count = 0
	v1.respond(function(p1)
		-- upvalues: Count (ref)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			return {
				ok = false,
				status = 404,
				body = "templates",
				headers = {}
			}
		else
			Count += 1
			
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.a = response("A")
	SduiFeatureModule.fetch({ prefix = "a" })
	ExpectFunction(SduiFeatureModule.status({ prefix = "a" })(false)).toBe("Failed")
	ExpectFunction(Count).toBe(0)
end)
ItFunction("SHOULD fetch the Template API once more for a new device locale, not on every fetch", function()
	-- upvalues: Parent (copy), CreateSduiFeatureModule (copy), v1 (ref), t (copy), Templates (copy), response (copy), ExpectFunction (copy), config (copy)
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	local SduiTemplateBundleModule = require(Parent.SduiBuilder.sduiTemplateBundle)
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1): string
			return `SearchAutocomplete-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	SduiTemplateBundleModule.set({
		bundleId = "test-bundle",
		mappings = { SearchAutocomplete = { Title = "bundled-title" } },
		templates = {
			["bundled-title"] = function()
				-- upvalues: ServiceContractsProtoModule (copy)
				return {
					compression = "none",
					body = buffer.tostring(ServiceContractsProtoModule.apppageplatform.shared.ui_component_schema.UiComponentSchema.jsonDecode({ view = { shared = { component_type = 203 } } }):encode())
				}
			end
		},
		literals = function()
			return {}
		end
	})
	local Count = 0
	v1.respond(function(p1)
		-- upvalues: Count (ref)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			Count += 1
			
			return {
				ok = true,
				status = 200,
				body = "templates",
				headers = {}
			}
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.templates = Templates
	t.a = response("A")
	SduiFeatureModule.fetch({ prefix = "a" })
	SduiFeatureModule.fetch({ prefix = "ab" })
	ExpectFunction(Count).toBe(1)
	config.id = "de-de"
	SduiFeatureModule.fetch({ prefix = "abc" })
	SduiFeatureModule.fetch({ prefix = "abcd" })
	ExpectFunction(Count).toBe(2)
	config.id = "en-us"
end)
ItFunction("SHOULD leave a key sent under another locale as built when live data rebuilds the current locale's keys", function()
	-- upvalues: Parent (copy), config (copy), CreateSduiFeatureModule (copy), v1 (ref), t (copy), Templates (copy), response (copy), ExpectFunction (copy), SignalsModule (copy), Template (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		},
		keyOf = function(p1): string
			-- upvalues: config (upval)
			return `SearchAutocomplete-{config.id}-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	v1.respond(function(p1)
		return {
			ok = true,
			status = 200,
			body = if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then "templates" else "a",
			headers = {}
		}
	end)
	t.templates = Templates
	t.a = response("A")
	SduiFeatureModule.fetch({ prefix = "a" })
	config.id = "ja-jp"
	SduiFeatureModule.fetch({ prefix = "a" })
	local t1 = {}
	local Effects = {}
	
	for _, value in {
		"SearchAutocomplete-en-us-a",
		"SearchAutocomplete-ja-jp-a"
	} do
		local DataFunction = GetSduiFeatureStoreModule().entry(value).data
		local DataResult = DataFunction(false)
		ExpectFunction(DataResult).never.toBeNil()
		t1[value] = 0
		table.insert(Effects, SignalsModule.createEffect(function(p1)
			-- upvalues: DataFunction (copy), DataResult (ref), t1 (copy), value (copy)
			local DataResult1 = DataFunction(p1)
			
			if DataResult1 ~= DataResult then
				DataResult = DataResult1
				t1[value] += 1
			end
		end))
	end
	GetSduiTemplateStoreModule().applyLive({
		surfaceKey = "SearchAutocomplete",
		locale = "ja_jp",
		isCompleteMapping = true,
		templates = { t2 = Template },
		mapping = { Title = "t2" }
	})
	ExpectFunction(t1).toEqual({
		["SearchAutocomplete-en-us-a"] = 0,
		["SearchAutocomplete-ja-jp-a"] = 1
	})
	
	for _, effect in Effects do
		effect()
	end
	config.id = "en-us"
end)
local Components = { "Title" }

local function prewarmDeclaration(p1)
	-- upvalues: Components (copy)
	return {
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = if p1 then {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = Components,
			request = {
				name = "GetSduiTemplates",
				method = "POST",
				base = "apis",
				path = "/landing-page-api/v1/templates",
				bodyField = "message",
				encoding = "protobuf",
				analytics = false
			}
		} else nil,
		keyOf = function(p2): string
			return `SearchAutocomplete-{p2.prefix}`
		end,
		valuesOf = function(p2)
			return { prefix = p2.prefix }
		end
	}
end

local function respondCountingTemplates(p1)
	-- upvalues: v1 (ref), t (copy), Templates (copy), response (copy)
	local Count = 0
	v1.respond(function(p2)
		-- upvalues: Count (ref), p1 (copy)
		if string.find(p2.url, "/landing-page-api/v1/templates", 1, true) then
			Count += 1
			
			return if p1 then {
				ok = true,
				status = 200,
				body = "templates",
				headers = {}
			} else { ok = false, status = 500, body = "", headers = {} }
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.templates = Templates
	t.a = response("A")
	
	return function()
		-- upvalues: Count (ref)
		return Count
	end
end

ItFunction("SHOULD fetch the declared templates on prewarm without sending any content request", function()
	-- upvalues: CreateSduiFeatureModule (copy), prewarmDeclaration (copy), respondCountingTemplates (copy), ExpectFunction (copy), v1 (ref)
	local SduiFeatureModule = CreateSduiFeatureModule((prewarmDeclaration(true)))
	local RespondCountingTemplatesResult = respondCountingTemplates(true)
	local Flag = false
	SduiFeatureModule.prewarm():andThen(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	ExpectFunction(Flag).toBe(true)
	ExpectFunction(RespondCountingTemplatesResult()).toBe(1)
	local Count = 0
	
	for _, call in v1.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(1)
	SduiFeatureModule.fetch({ prefix = "a" })
	ExpectFunction(RespondCountingTemplatesResult()).toBe(1)
	local Count1 = 0
	
	for _, call1 in v1.calls do
		if call1.hostInterface == "transport" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(2)
end)
ItFunction("SHOULD reject prewarm when the templates cannot be fetched", function()
	-- upvalues: CreateSduiFeatureModule (copy), prewarmDeclaration (copy), respondCountingTemplates (copy), ExpectFunction (copy), v1 (ref)
	local SduiFeatureModule = CreateSduiFeatureModule((prewarmDeclaration(true)))
	local RespondCountingTemplatesResult = respondCountingTemplates(false)
	local Flag = false
	SduiFeatureModule.prewarm():catch(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	ExpectFunction(Flag).toBe(true)
	ExpectFunction(RespondCountingTemplatesResult()).toBe(1)
	v1.takeReportedErrors()
end)
ItFunction("SHOULD resolve prewarm at once and send nothing when the feature declares no templates", function()
	-- upvalues: CreateSduiFeatureModule (copy), prewarmDeclaration (copy), respondCountingTemplates (copy), ExpectFunction (copy), v1 (ref)
	local SduiFeatureModule = CreateSduiFeatureModule((prewarmDeclaration(false)))
	local RespondCountingTemplatesResult = respondCountingTemplates(true)
	local Flag = false
	SduiFeatureModule.prewarm():andThen(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	ExpectFunction(Flag).toBe(true)
	ExpectFunction(RespondCountingTemplatesResult()).toBe(0)
	local Count = 0
	
	for _, call in v1.calls do
		if call.hostInterface == "transport" then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(0)
end)
ItFunction("SHOULD send no Template API request of its own once the launch pre-warm has fetched its templates", function()
	-- upvalues: Parent (copy), CreateSduiFeatureModule (copy), v1 (ref), t (copy), Templates (copy), response (copy), SignalsModule (copy), ExpectFunction (copy)
	local StartSduiLaunchPrewarmModule = require(Parent.SduiPage.startSduiLaunchPrewarm)
	local Request = {
		name = "GetSduiTemplates",
		method = "POST",
		base = "apis",
		path = "/landing-page-api/v1/templates",
		bodyField = "message",
		encoding = "protobuf",
		analytics = false
	}
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "SearchAutocomplete",
		contentIdentifier = "suggestions",
		display = "current",
		request = {
			name = "GetSearchAutocomplete",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		templates = {
			displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
			components = { "Title" },
			request = Request
		},
		keyOf = function(p1): string
			return `SearchAutocomplete-{p1.prefix}`
		end,
		valuesOf = function(p1)
			return { prefix = p1.prefix }
		end
	})
	local Count = 0
	v1.respond(function(p1)
		-- upvalues: Count (ref)
		if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then
			Count += 1
			
			return {
				ok = true,
				status = 200,
				body = "templates",
				headers = {}
			}
		else
			return { ok = true, status = 200, body = "a", headers = {} }
		end
	end)
	t.templates = Templates
	t.a = response("A")
	local Callback: () -> () = StartSduiLaunchPrewarmModule(SignalsModule.createSignal(true), {
		request = Request,
		entries = {
			{
				surfaceKey = "SearchAutocomplete",
				displayLocation = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE"
			}
		}
	})
	ExpectFunction(Count).toBe(1)
	SduiFeatureModule.fetch({ prefix = "a" })
	ExpectFunction(Count).toBe(1)
	local Count1 = 0
	
	for _, call in v1.calls do
		if call.hostInterface == "transport" then
			Count1 += 1
		end
	end
	ExpectFunction(Count1).toBe(2)
	Callback()
end)
ItFunction("SHOULD look up the root's dependencies by appPage, hold the client page scope and be fresh with two page entries", function()
	-- upvalues: Parent (copy), InstallTestEnvironmentModule (copy), GetSduiLoggerFunction (copy), CreateSduiFeatureModule (copy), v1 (ref), t (copy), Template (copy), ExpectFunction (copy), CreateViewModelParentModule (copy), SignalsModule (copy)
	local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
	local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
	local List = {}
	InstallTestEnvironmentModule({
		getDependencies = function(p1)
			-- upvalues: List (copy), GetSduiLoggerFunction (upval)
			table.insert(List, p1)
			
			return { logger = GetSduiLoggerFunction() }
		end
	})
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "GameDetails",
		appPage = "GameDetailsSheet",
		display = "current",
		request = {
			name = "GetGameDetails",
			method = "GET",
			base = "apis",
			path = "/game-details/v1/{gameId}",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		keyOf = function(p1): string
			return `GameDetails-{p1.gameId}`
		end
	})
	v1.respond(function()
		return { ok = true, status = 200, body = "game", headers = {} }
	end)
	t.game = {
		templates = { t1 = { roblox_component = "Title", template = Template } },
		page_entries = {
			{
				page_entry = { roblox_component = "Title", identifier = "sheet" },
				input_data = {
					kind = { type = "Synthetic", value = { title = "Sheet" } }
				}
			},
			{
				page_entry = { roblox_component = "Title", identifier = "peek" },
				input_data = {
					kind = { type = "Synthetic", value = { title = "Peek" } }
				}
			}
		}
	}
	local List1 = {}
	SduiFeatureModule.fetch({ gameId = "1" }):andThen(function(Result)
		-- upvalues: List1 (copy)
		table.insert(List1, Result)
	end)
	SduiFeatureModule.fetch({ gameId = "1" }):andThen(function(Result)
		-- upvalues: List1 (copy)
		table.insert(List1, Result)
	end)
	ExpectFunction(SduiFeatureModule.isFresh({ gameId = "1" })).toBe(true)
	ExpectFunction(List1).toEqual({ false, true })
	ExpectFunction(GetSduiFeatureStoreModule().entry("GameDetails-1").data(false).pageScope).toBe(GetSduiClientPageScopeModule("GameDetails-1"))
	ExpectFunction(SduiFeatureModule.create(CreateViewModelParentModule(), {
		identifier = "sheet",
		fields = SignalsModule.createSignal({ gameId = "1" })
	}).node(false)).never.toBeNil()
	ExpectFunction(#List).toBeGreaterThan(0)
	
	for _, value in List do
		ExpectFunction(value).toBe("GameDetailsSheet")
	end
end)
ItFunction("SHOULD report FailedToDecodeResponse and fail the key when a protobuf send is answered with a 2xx JSON body", function()
	-- upvalues: CreateSduiFeatureModule (copy), Jest (copy), GetSduiLoggerFunction (copy), v1 (ref), ExpectFunction (copy), SduiErrorsModule (copy)
	local SduiFeatureModule = CreateSduiFeatureModule({
		surfaceKey = "JsonBodyFeature",
		display = "current",
		request = {
			name = "GetJsonBodyFeature",
			method = "GET",
			base = "apis",
			path = "/json-body-feature/v1",
			responseEncoding = "protobuf"
		},
		proto = {
			package = "apppageplatform.search.search_autocomplete",
			response = "GetSearchAutocompleteResponse"
		},
		keyOf = function(): string
			return "JsonBodyFeature"
		end
	})
	local ReportError = Jest.spyOn(GetSduiLoggerFunction(), "reportError")
	ReportError.mockImplementation(function() end)
	v1.respond(function()
		return {
			ok = true,
			status = 200,
			body = "{\"kill\":\"switch\"}",
			headers = { ["Content-Type"] = "application/json" }
		}
	end)
	SduiFeatureModule.fetch({}):andThen(function() end, function() end)
	ExpectFunction(SduiFeatureModule.status({})(false)).toBe("Failed")
	local List = {}
	
	for _, call in ReportError.mock.calls do
		table.insert(List, call[1])
	end
	local Count = 0
	
	for _, value in List do
		if value == SduiErrorsModule.SduiErrorType.FailedToDecodeResponse then
			Count += 1
		end
	end
	ExpectFunction(Count).toBe(1)
	v1.takeReportedErrors()
end)