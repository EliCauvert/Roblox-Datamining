local Parent = script:FindFirstAncestor("MockSduiFeatures").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local t = {}
JestGlobalsModule.jest.mock(Parent.SduiBuilder.Response.decodeSduiResponse, function()
	-- upvalues: t (copy)
	return function(p1)
		-- upvalues: t (upval)
		return t[buffer.tostring(p1.body)]
	end
end)
local SignalsModule = require(Parent.Signals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local MockSduiFeaturesSduiFeaturesModule = require(script.Parent.Generated.MockSduiFeaturesSduiFeatures)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Component = {
	name = "Probe",
	viewModel = function()
		return {}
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
	-- upvalues: v1 (ref), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), GetSduiLoggerFunction (copy), GetSduiNodeDefinitionsModule (copy), SduiComponentTypeModule (copy), InputsMappingFunction (copy), Component (copy)
	v1 = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	v1.set.route("MockSduiFeatures")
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
end)

local function entry(Identifier, Title)
	return {
		page_entry = {
			roblox_component = "SearchAutocompleteList",
			identifier = Identifier
		},
		input_data = { kind = { type = "Synthetic", value = { title = Title } } }
	}
end

local function requestsTo(Segment): number
	-- upvalues: v1 (ref)
	local Count = 0
	
	for _, call in v1.calls do
		if call.method == "request" and string.sub(call.arguments[1].url, -#Segment) == Segment then
			Count += 1
		end
	end
	return Count
end

ItFunction("SHOULD key a feature by its request fields, show the current key's content and send only what the kind needs", function()
	-- upvalues: v1 (ref), t (copy), Template (copy), entry (copy), CreateViewModelParentModule (copy), MockSduiFeaturesSduiFeaturesModule (copy), SignalsModule (copy), ExpectFunction (copy), requestsTo (copy)
	v1.respond(function(p1)
		return if string.find(p1.url, "/landing-page-api/v1/templates", 1, true) then {
			ok = true,
			status = 200,
			body = "templates",
			headers = {}
		} else {
			ok = true,
			status = 200,
			body = string.match(p1.url, "/([^/]*)$") or "",
			headers = {}
		}
	end)
	t.templates = {
		templates = {
			t1 = {
				roblox_component = "SearchAutocompleteList",
				template = Template
			}
		},
		component_mappings = {
			{
				display_location = "DISPLAY_LOCATION_SEARCH_AUTOCOMPLETE",
				roblox_component_to_template_id = {
					SearchAutocompleteList = "t1",
					SearchAutocompleteSuggestion = "t1"
				}
			}
		}
	}
	t.a = { page_entries = { (entry("suggestions", "A")) } }
	t.ab = { page_entries = { (entry("suggestions", "AB")) } }
	t["7"] = {
		templates = {
			t1 = {
				roblox_component = "SearchAutocompleteList",
				template = Template
			}
		},
		page_entries = { (entry("sheet", "Sheet")) }
	}
	local ViewModelParentModule = CreateViewModelParentModule()
	local MockSuggestions = MockSduiFeaturesSduiFeaturesModule.MockSuggestions
	local A, A2 = SignalsModule.createSignal("a")
	local NewMockSuggestions = MockSuggestions.create(ViewModelParentModule, {
		fields = SignalsModule.createComputed(function(p1)
			-- upvalues: A (copy)
			return { prefix = A(p1) }
		end)
	})
	MockSuggestions.fetch({ prefix = "a" })
	ExpectFunction((requestsTo("/landing-page-api/v1/templates"))).toBe(1)
	ExpectFunction((requestsTo("/get-suggestion/a"))).toBe(1)
	ExpectFunction(NewMockSuggestions.node(false)).never.toBeNil()
	ExpectFunction(MockSuggestions.inputData({ prefix = "a" })).toEqual({ title = "A" })
	A2("ab")
	MockSuggestions.fetch({ prefix = "ab" })
	ExpectFunction((requestsTo("/landing-page-api/v1/templates"))).toBe(1)
	ExpectFunction((requestsTo("/get-suggestion/ab"))).toBe(1)
	ExpectFunction(NewMockSuggestions.displayed(false).prefix).toBe("ab")
	ExpectFunction(MockSuggestions.inputData({ prefix = "ab" })).toEqual({ title = "AB" })
	A2("a")
	ExpectFunction(NewMockSuggestions.displayed(false).prefix).toBe("a")
	MockSuggestions.fetch({ prefix = "a" })
	ExpectFunction((requestsTo("/get-suggestion/a"))).toBe(1)
	local MockGameDetails = MockSduiFeaturesSduiFeaturesModule.MockGameDetails
	local NewMockGameDetails = MockGameDetails.create(ViewModelParentModule, {
		identifier = "sheet",
		fields = SignalsModule.createSignal({ gameId = "7" })
	})
	MockGameDetails.fetch({ gameId = "7" })
	ExpectFunction((requestsTo("/mock-game-details/v1/7"))).toBe(1)
	ExpectFunction((requestsTo("/landing-page-api/v1/templates"))).toBe(1)
	ExpectFunction(NewMockGameDetails.node(false)).never.toBeNil()
	ExpectFunction(NewMockGameDetails.status(false)).toBe("Ready")
	ExpectFunction(NewMockGameDetails.node(false).props(false).analyticsContext.localAnalyticsData.configKey).toBe("MockGameDetails-7")
end)