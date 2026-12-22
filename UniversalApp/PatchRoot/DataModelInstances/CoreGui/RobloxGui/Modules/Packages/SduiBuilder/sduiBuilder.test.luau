local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SignalsModule = require(Parent.Signals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
local GetServiceFunction = game.GetService
local config = { RobloxLocaleId = "en-us" }
Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
	-- upvalues: config (copy), GetServiceFunction (copy)
	return if p1 == "LocalizationService" then config else GetServiceFunction(game, p1)
end)
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local CreateBuilderConfigModule = require(SduiBuilder.createBuilderConfig)
local GetSduiActionHandlerRegistryModule = require(SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiClientPageScopeModule = require(SduiBuilder.getSduiClientPageScope)
local GetSduiTelemetryHandlerNameRegistryModule = require(SduiBuilder.getSduiTelemetryHandlerNameRegistry)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiLoggerTelemetryModule = require(SduiBuilder.Generated.SduiLoggerTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function prop(Name, p1, Value)
	return {
		descriptor = { name = Name },
		kind = { type = p1, value = Value }
	}
end

local function template(Component_type, Props, p1)
	return {
		kind = {
			type = "Synthetic",
			value = {
				shared = { component_type = Component_type, data = p1 or {} },
				props = Props
			}
		}
	}
end

local FnResult = Jest.fn(function(p1, _)
	-- upvalues: SignalsModule (copy)
	return {
		data = SignalsModule.createSignal({ name = `Badge {p1}` }),
		status = SignalsModule.createSignal("Ready")
	}
end)
local config1 = {
	Image = "rbxasset://star-sheet",
	ImageRectSize = Vector2.new(16, 16),
	ImageRectOffset = Vector2.new(0, 0)
}
local config2 = { logger = SduiLoggerModule }

local function environmentInputs()
	-- upvalues: FnResult (copy), config1 (copy), config2 (copy)
	return {
		hydrationSources = { badge = { read = FnResult } },
		getImageData = function(p1)
			-- upvalues: config1 (upval)
			return if p1 == "icons/test/star" then config1 else nil
		end,
		getDependencies = function()
			-- upvalues: config2 (upval)
			return config2
		end
	}
end

local config3 = {
	Child = template("UI_COMPONENT_TYPE_TEXT", { text = prop("StringProp", "literal", "child") })
}

local function builderConfig()
	-- upvalues: CreateBuilderConfigModule (copy), config3 (copy)
	return CreateBuilderConfigModule({
		appPage = "Acceptance",
		debugName = "Acceptance",
		configKey = "AcceptancePage",
		getTemplateForRobloxComponent = function(p1)
			-- upvalues: config3 (upval)
			return config3[p1]
		end,
		resolveTranslation = function()
			return nil
		end
	})
end

local UICOMPONENTTYPEVIEW = template("UI_COMPONENT_TYPE_VIEW", {
	title = prop("StringProp", "literal", "Hello"),
	badge_name = prop("StringProp", "binding_path", "badge.name"),
	selected_tab = prop("StringProp", "binding_path", "clientPageScope.selected"),
	player_count = prop("StringProp", "format", {
		str = "{count} playing",
		args = {
			count = {
				kind = { type = "literal", value = 1234567 },
				formatter = { type = "TYPE_NUMBER_LOCALIZE" }
			}
		}
	}),
	icon = prop("IconProp", "literal", "icons/test/star"),
	image = prop("ImageStringProp", "literal", "rbxassetid://123"),
	style = prop("TableProp", "literal", { label = prop("StringProp", "literal", "styled") }),
	values = prop("ArrayOfFloatProp", "literal", {
		array = {
			prop("FloatProp", "literal", 1.5),
			(prop("FloatProp", "literal", 2.5))
		}
	}),
	child = prop("NestedComponentProp", "literal", { roblox_component = "Child" }),
	lazy_child = prop("LazyNestedComponentProp", "literal", { roblox_component = "Child" }),
	rows = prop("LazyNestedComponentListProp", "component_list", {
		source = {
			type = "literal",
			value = {
				items = {
					{ roblox_component = "Child", identifier = "a" },
					{ roblox_component = "Child", identifier = "b" }
				}
			}
		}
	})
}, {
	{
		content_type = "HYDRATION_CONTENT_TYPE_BADGE",
		client_fetch = true,
		id_binding = { kind = { type = "literal", value = "42" } }
	}
})

local function read(ConfigForComponent, p1)
	if ConfigForComponent.props and ConfigForComponent.props[p1] ~= nil then
		return ConfigForComponent.props[p1]
	end
	local ReadFunction = ConfigForComponent.read
	local ReadResult = if ReadFunction == nil then nil else ReadFunction(ConfigForComponent, p1, false)
	
	if ReadResult then
		return ReadResult.data
	else
		local PropSignal = ConfigForComponent.propSignals and ConfigForComponent.propSignals[p1]
		
		return if PropSignal then PropSignal(false).data else nil
	end
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), AllOnHostFlagsModuleResult (copy), FnResult (copy), SduiLoggerModule (copy)
	v1 = Callback({ flags = AllOnHostFlagsModuleResult })
	FnResult.mockClear()
	SduiLoggerModule.clearSeenErrors()
end)
DescribeFunction("the SDUI V2 builder with registered sources", function()
	-- upvalues: BeforeEachFunction (copy), InstallTestEnvironmentModule (copy), environmentInputs (copy), ItFunction (copy), GetSduiClientPageScopeModule (copy), SduiClientBindingBuilderModule (copy), UICOMPONENTTYPEVIEW (copy), builderConfig (copy), ExpectFunction (copy), read (copy), FnResult (copy), config1 (copy), config (copy), template (copy), prop (copy), v1 (ref), SduiLoggerTelemetryModule (copy), SduiErrorsModule (copy), Jest (copy), GetSduiActionHandlerRegistryModule (copy), GetSduiTelemetryHandlerNameRegistryModule (copy)
	BeforeEachFunction(function()
		-- upvalues: InstallTestEnvironmentModule (upval), environmentInputs (upval)
		InstallTestEnvironmentModule((environmentInputs()))
	end)
	ItFunction("SHOULD build a client-binding config with every prop kind", function()
		-- upvalues: GetSduiClientPageScopeModule (upval), SduiClientBindingBuilderModule (upval), UICOMPONENTTYPEVIEW (upval), builderConfig (upval), ExpectFunction (upval), read (upval), FnResult (upval), config1 (upval)
		local AcceptancePage = GetSduiClientPageScopeModule("AcceptancePage")
		AcceptancePage.set("selected", "tab-2")
		local ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent(UICOMPONENTTYPEVIEW, function()
			return {}
		end, builderConfig())
		ExpectFunction(ConfigForComponent.__isClientBinding).toBe(true)
		ExpectFunction(ConfigForComponent.componentType).toBe("View")
		ExpectFunction((read(ConfigForComponent, "title"))).toBe("Hello")
		ExpectFunction((read(ConfigForComponent, "badgeName"))).toBe("Badge 42")
		ExpectFunction(FnResult).toHaveBeenCalledWith("42", true)
		ExpectFunction((read(ConfigForComponent, "selectedTab"))).toBe(AcceptancePage.get("selected"))
		ExpectFunction((read(ConfigForComponent, "playerCount"))).toBe("1,234,567 playing")
		ExpectFunction((read(ConfigForComponent, "icon"))).toBe(config1)
		ExpectFunction((read(ConfigForComponent, "image"))).toBe("rbxassetid://123")
		ExpectFunction(read(ConfigForComponent, "style").label).toBe("styled")
		ExpectFunction((read(ConfigForComponent, "values"))).toEqual({ 1.5, 2.5 })
		ExpectFunction(ConfigForComponent.nestedComponentConfigs.child.componentType).toBe("Text")
		ExpectFunction((read(ConfigForComponent, "lazyChild"))).never.toBeNil()
		local Rows = read(ConfigForComponent, "rows")
		ExpectFunction(#Rows).toBe(2)
		ExpectFunction(Rows[1].componentType).toBe("Text")
	end)
	ItFunction("SHOULD format numbers per locale (en-us, fr-fr, zh-cn)", function()
		-- upvalues: config (upval), SduiClientBindingBuilderModule (upval), UICOMPONENTTYPEVIEW (upval), builderConfig (upval), ExpectFunction (upval), read (upval)
		for RobloxLocaleId, value in {
			["en-us"] = "1,234,567 playing",
			["fr-fr"] = "1 234 567 playing",
			["zh-cn"] = "1,234,567 playing"
		} do
			config.RobloxLocaleId = RobloxLocaleId
			ExpectFunction((read(SduiClientBindingBuilderModule.buildConfigForComponent(UICOMPONENTTYPEVIEW, function()
				return {}
			end, builderConfig()), "playerCount"))).toBe(value)
		end
		config.RobloxLocaleId = "en-us"
	end)
	ItFunction("SHOULD fail an unregistered action at build and count an invalid press", function()
		-- upvalues: template (upval), prop (upval), SduiClientBindingBuilderModule (upval), builderConfig (upval), v1 (upval), ExpectFunction (upval), SduiLoggerTelemetryModule (upval), SduiErrorsModule (upval), read (upval)
		local ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent(template("UI_COMPONENT_TYPE_BUTTON", {
			on_activated = prop("ActionProp", "value", {
				kind = {
					value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
				}
			})
		}), function()
			return {}
		end, builderConfig())
		local List = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(List, value.config.eventName)
		end
		ExpectFunction(table.find(List, SduiLoggerTelemetryModule.eventNames.DiscoverySdui_ErrorCounter)).never.toBeNil()
		ExpectFunction(v1.recorded.telemetry[table.find(List, SduiLoggerTelemetryModule.eventNames.DiscoverySdui_ErrorCounter)].data.customFields.errorType).toBe(SduiErrorsModule.SduiErrorType.FailedToParseProp)
		table.clear(v1.recorded.telemetry)
		local OnActivated: (any) -> () = read(ConfigForComponent, "onActivated")
		
		if OnActivated then
			OnActivated({})
			ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(`DiscoverySdui_Counter_{SduiErrorsModule.SduiCounterName.ExecutedInvalidAction}`)
		end
	end)
	ItFunction("SHOULD run named telemetry, then the handler with merged params, for a registered action", function()
		-- upvalues: Jest (upval), GetSduiActionHandlerRegistryModule (upval), GetSduiTelemetryHandlerNameRegistryModule (upval), template (upval), prop (upval), SduiClientBindingBuilderModule (upval), builderConfig (upval), read (upval), ExpectFunction (upval)
		local List = {}
		local FnResult = Jest.fn(function()
			-- upvalues: List (copy)
			table.insert(List, "handler")
		end)
		GetSduiActionHandlerRegistryModule().register("Link", { handler = FnResult })
		GetSduiTelemetryHandlerNameRegistryModule().register("acceptance", {
			handler = function()
				-- upvalues: List (copy)
				table.insert(List, "telemetry")
			end
		})
		read(SduiClientBindingBuilderModule.buildConfigForComponent(template("UI_COMPONENT_TYPE_BUTTON", {
			on_activated = prop("ActionProp", "value", {
				kind = {
					value = {
						action_type = "ACTION_TYPE_LINK",
						action_params = {
							url = prop("StringProp", "literal", "https://example.com")
						}
					}
				},
				telemetry_handler = prop("StringProp", "literal", "acceptance")
			})
		}), function()
			return {}
		end, builderConfig()), "onActivated")({}, nil, { extra = true })
		ExpectFunction(List).toEqual({ "telemetry", "handler" })
		local CallEntry = FnResult.mock.calls[1][1]
		ExpectFunction(CallEntry.actionParams.url).toBe("https://example.com")
		ExpectFunction(CallEntry.actionParams.extra).toBe(true)
	end)
end)