local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local BuildConfigForComponentFunction = require(Parent.SduiBuilder.SduiClientBindingBuilder).buildConfigForComponent
local CreateBuilderConfigModule = require(Parent.SduiBuilder.createBuilderConfig)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local CreateSduiNodeModule = require(Parent.SduiRenderer.createSduiNode)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)

local function prop(Descriptor, WireType, Value)
	return {
		descriptor = { name = Descriptor },
		kind = { type = WireType, value = Value }
	}
end

local Analytics_data = {
	collectionId = prop("AnalyticsDataField", "literal", 1),
	contentType = prop("AnalyticsDataField", "literal", "Games"),
	collectionPosition = prop("AnalyticsDataField", "literal", 0),
	id = prop("AnalyticsDataField", "literal", 1)
}

local function wireProp(p1)
	-- upvalues: prop (copy)
	if p1.arm == "conditional" then
		local Option = p1.option
		
		return (prop(p1.descriptor, "conditional", {
			options = {
				{
					condition = {
						kind = {
							type = "is_not_null",
							value = { field = "clientPageScope.armCondition" }
						}
					},
					kind = { type = Option.type, value = Option.value }
				}
			}
		}))
	else
		return if p1.arm == "binding_path" then prop(p1.descriptor, "binding_path", "clientPageScope.armValue") else prop(p1.descriptor, p1.wireType, p1.value)
	end
end

local function propsOf(p1)
	-- upvalues: prop (copy), wireProp (copy)
	local t = {}
	local Companions = p1.companions or {}
	for _, companion in Companions do
		t[companion.prop] = prop(companion.descriptor, companion.wireType, companion.value)
	end
	t[p1.prop] = wireProp(p1)
	
	return t
end

local function synthetic(Component_type, Props)
	-- upvalues: Analytics_data (copy)
	return {
		kind = {
			type = "Synthetic",
			value = {
				shared = {
					component_type = Component_type,
					data = {},
					analytics_data = Analytics_data
				},
				props = Props
			}
		}
	}
end

local function _()
	-- upvalues: synthetic (copy), prop (copy)
	return (synthetic("UI_COMPONENT_TYPE_TEXT", { text = prop("StringProp", "literal", "SduiPropProbe") }))
end

local _ = function(p2, p3)
	local ReadResult = p2:read(p3, false)
	
	if ReadResult ~= nil then
		return ReadResult.data
	end
	local Prop = p2.props[p3]
	
	if Prop == nil then
		local PropSignal = if p2.propSignals == nil then nil else p2.propSignals[p3]
		
		return if PropSignal == nil then nil else PropSignal(false).data
	else
		return Prop
	end
end

local function runCase(p2, Component_type)
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), GetSduiActionHandlerRegistryModule (copy), Parent (copy), GetSduiClientPageScopeModule (copy), CreateBuilderConfigModule (copy), synthetic (copy), prop (copy), BuildConfigForComponentFunction (copy), propsOf (copy), CreateViewModelParentModule (copy), CreateSduiNodeModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	Callback()
	local List = {}
	local SduiContext = {
		appPage = "SduiPropTest",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = {
				reportError = function(p3, p4)
					-- upvalues: List (copy)
					table.insert(List, `{p3}: {tostring(p4 and p4.message)}`)
				end,
				reportCounter = function() end,
				clearSeenErrors = function() end,
				reportSduiV2FeedStats = function() end
			}
		}
	}
	InstallTestEnvironmentModule({
		getDependencies = function(_)
			-- upvalues: SduiContext (copy)
			return SduiContext.dependencies
		end
	})
	GetSduiActionHandlerRegistryModule().register("Link", {
		skipDefaultActionReport = true,
		handler = function() end
	})
	local RegisterAppSduiModule: () -> () = require(Parent.AppSdui.View.React.registerAppSdui)
	
	if RegisterAppSduiModule then
		RegisterAppSduiModule()
	end
	local SduiPropTestPage = GetSduiClientPageScopeModule("SduiPropTestPage")
	SduiPropTestPage.set("armCondition", true)
	
	if p2.data ~= nil then
		SduiPropTestPage.set("armValue", p2.data)
	end
	local ConfigForComponent = BuildConfigForComponentFunction(synthetic(Component_type, (propsOf(p2))), function()
		return {}
	end, (CreateBuilderConfigModule({
		appPage = "SduiPropTest",
		debugName = "SduiPropTest",
		configKey = "SduiPropTestPage",
		getTemplateForRobloxComponent = function(p3)
			-- upvalues: synthetic (upval), prop (upval)
			return if p3 == "SduiPropProbe" then synthetic("UI_COMPONENT_TYPE_TEXT", { text = prop("StringProp", "literal", "SduiPropProbe") }) else nil
		end,
		resolveTranslation = function(): string
			return "Translated"
		end
	})))
	
	if p2.runtime ~= nil and #p2.runtime > 0 then
		local Client = p2.client
		local ReadResult = ConfigForComponent:read(Client, false)
		local Data = nil
		
		if ReadResult == nil then
			local Prop = ConfigForComponent.props[Client]
			
			if Prop == nil then
				local PropSignal = if ConfigForComponent.propSignals == nil then nil else ConfigForComponent.propSignals[Client]
				Data = if PropSignal == nil then nil else PropSignal(false).data
			else
				Data = Prop
			end
		else
			Data = ReadResult.data
		end
		local Runtime = p2.runtime
		
		if Data == nil then
			error(`{p2.builder} built no value for the {p2.arm} arm (it reported: {table.concat(List, "; ")})`)
		end
		if table.find(Runtime, (typeof(Data))) == nil then
			error(`{p2.builder} built a {typeof(Data)} for the {p2.arm} arm; its row says {table.concat(Runtime, " | ")}`)
		end
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local ChildNodeResult = CreateSduiNodeModule.childNode(ViewModelParentModule, (SignalsModule.createSignal({
		debugName = "SduiPropTest",
		config = ConfigForComponent,
		sduiContext = SduiContext
	})))
	local Success, Result = pcall(function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiNodeModule (upval), ChildNodeResult (copy)
		return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Root = TypedReactModule.createElement(SduiNodeModule, { node = ChildNodeResult(false) })
		}))
	end)
	
	if not Success then
		ViewModelParentModule2()
		error(`mounting the {p2.arm} arm threw: {tostring(Result)}`)
	end
	if p2.runtime ~= nil and #p2.runtime == 0 and #Result.queryAllByText("SduiPropProbe") == 0 then
		print(`PROP NOT DRAWN {p2.prop} {p2.arm}`)
	end
	ViewModelParentModule2()
	
	if #List > 0 then
		error(`the {p2.arm} arm reported: {table.concat(List, "; ")}`)
	end
	if SduiPropTestPage.get("armCondition") ~= true then
		error("the armed scope was replaced during the case")
	end
end

local list = {
	{
		prop = "image_aspect_ratio",
		client = "imageAspectRatio",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "image_aspect_ratio",
		client = "imageAspectRatio",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "image_aspect_ratio",
		client = "imageAspectRatio",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "image_aspect_ratio",
		client = "imageAspectRatio",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "title_text",
		client = "titleText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Hello",
		runtime = { "string" }
	},
	{
		prop = "title_text",
		client = "titleText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Hello",
		runtime = { "string" }
	},
	{
		prop = "title_text",
		client = "titleText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "string" }
	},
	{
		prop = "title_text",
		client = "titleText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "format",
		wireType = "format",
		value = {
			str = "Hi {n}",
			args = { n = { kind = { type = "literal", value = "A" } } }
		},
		runtime = { "string" }
	},
	{
		prop = "title_text",
		client = "titleText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Hello" }
	},
	{
		prop = "title_text",
		client = "titleText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	},
	{
		prop = "image",
		client = "image",
		descriptor = "ImageStringProp",
		builder = "ImageStringProp",
		arm = "literal",
		wireType = "literal",
		value = "rbxassetid://123",
		runtime = { "string" }
	},
	{
		prop = "image",
		client = "image",
		descriptor = "ImageStringProp",
		builder = "ImageStringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "rbxassetid://123",
		runtime = { "string" }
	},
	{
		prop = "image",
		client = "image",
		descriptor = "ImageStringProp",
		builder = "ImageStringProp",
		arm = "format",
		wireType = "format",
		value = {
			str = "rbxassetid://{n}",
			args = { n = { kind = { type = "literal", value = "1" } } }
		},
		runtime = { "string" }
	},
	{
		prop = "image",
		client = "image",
		descriptor = "ImageStringProp",
		builder = "ImageStringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "rbxassetid://123" }
	},
	{
		prop = "image",
		client = "image",
		descriptor = "ImageStringProp",
		builder = "ImageStringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	},
	{
		prop = "is_contained",
		client = "isContained",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "is_contained",
		client = "isContained",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "is_contained",
		client = "isContained",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "on_activated",
		client = "onActivated",
		descriptor = "ActionProp",
		builder = "ActionProp",
		arm = "value",
		wireType = "value",
		value = { kind = { value = { action_type = "ACTION_TYPE_LINK" } } },
		runtime = { "function" }
	},
	{
		prop = "on_activated",
		client = "onActivated",
		descriptor = "ActionProp",
		builder = "ActionProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "function" },
		option = {
			type = "value",
			value = { kind = { value = { action_type = "ACTION_TYPE_LINK" } } }
		}
	},
	{
		prop = "background_image",
		client = "backgroundImage",
		descriptor = "ImageSetProp",
		builder = "ImageSetProp",
		arm = "literal",
		wireType = "literal",
		value = "rbxassetid://123",
		runtime = { "string", "table" }
	},
	{
		prop = "background_image",
		client = "backgroundImage",
		descriptor = "ImageSetProp",
		builder = "ImageSetProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "rbxassetid://123",
		runtime = { "string", "table" }
	},
	{
		prop = "background_image",
		client = "backgroundImage",
		descriptor = "ImageSetProp",
		builder = "ImageSetProp",
		arm = "format",
		wireType = "format",
		value = {
			str = "rbxassetid://{n}",
			args = { n = { kind = { type = "literal", value = "1" } } }
		},
		runtime = { "string", "table" }
	},
	{
		prop = "background_image",
		client = "backgroundImage",
		descriptor = "ImageSetProp",
		builder = "ImageSetProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string", "table" },
		option = { type = "literal", value = "rbxassetid://123" }
	},
	{
		prop = "background_image",
		client = "backgroundImage",
		descriptor = "ImageSetProp",
		builder = "ImageSetProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string", "table" }
	},
	{
		prop = "containment_padding",
		client = "containmentPadding",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "containment_padding",
		client = "containmentPadding",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "containment_padding",
		client = "containmentPadding",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "containment_padding",
		client = "containmentPadding",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "corner_radius",
		client = "cornerRadius",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "corner_radius",
		client = "cornerRadius",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "corner_radius",
		client = "cornerRadius",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "corner_radius",
		client = "cornerRadius",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "title_lines",
		client = "titleLines",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "title_lines",
		client = "titleLines",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "title_lines",
		client = "titleLines",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "title_lines",
		client = "titleLines",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "background_image_component",
		client = "backgroundImageComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "background_image_component",
		client = "backgroundImageComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "cta_button_component",
		client = "ctaButtonComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "cta_button_component",
		client = "ctaButtonComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "footer_component",
		client = "footerComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "footer_component",
		client = "footerComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "image_component",
		client = "imageComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "image_component",
		client = "imageComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "thumbnail_overlay_component",
		client = "thumbnailOverlayComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "thumbnail_overlay_component",
		client = "thumbnailOverlayComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "title_component",
		client = "titleComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "title_component",
		client = "titleComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "focus_navigation_actions_component",
		client = "focusNavigationActionsComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "focus_navigation_actions_component",
		client = "focusNavigationActionsComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "thumbnail_background_style",
		client = "thumbnailBackgroundStyle",
		descriptor = "ColorProp",
		builder = "ColorStyleFromColorProp",
		arm = "literal",
		wireType = "literal",
		value = "#FF0000",
		runtime = { "table" }
	},
	{
		prop = "thumbnail_background_style",
		client = "thumbnailBackgroundStyle",
		descriptor = "ColorProp",
		builder = "ColorStyleFromColorProp",
		arm = "token",
		wireType = "token",
		value = "Color.Content.Default",
		runtime = { "table" }
	},
	{
		prop = "thumbnail_background_style",
		client = "thumbnailBackgroundStyle",
		descriptor = "ColorProp",
		builder = "ColorStyleFromColorProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "table" },
		option = { type = "literal", value = "#FF0000" }
	},
	{
		prop = "thumbnail_background_style",
		client = "thumbnailBackgroundStyle",
		descriptor = "ColorProp",
		builder = "ColorStyleFromColorProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "#FF0000",
		runtime = { "table" }
	},
	{
		prop = "title_font",
		client = "titleFont",
		descriptor = "TypographyProp",
		builder = "TypographyProp",
		arm = "token",
		wireType = "token",
		value = "Typography.BodySmall",
		runtime = { "table" }
	},
	{
		prop = "title_font",
		client = "titleFont",
		descriptor = "TypographyProp",
		builder = "TypographyProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "table" },
		option = { type = "token", value = "Typography.BodySmall" }
	},
	{
		prop = "enable_legacy_hover_state",
		client = "enableLegacyHoverState",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "enable_legacy_hover_state",
		client = "enableLegacyHoverState",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "enable_legacy_hover_state",
		client = "enableLegacyHoverState",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "bottom_button_component",
		client = "bottomButtonComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "bottom_button_component",
		client = "bottomButtonComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "bottom_button_gap",
		client = "bottomButtonGap",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "bottom_button_gap",
		client = "bottomButtonGap",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "bottom_button_gap",
		client = "bottomButtonGap",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "bottom_button_gap",
		client = "bottomButtonGap",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "hold_action_config",
		client = "holdActionConfig",
		descriptor = "HoldActionConfigProp",
		builder = "HoldActionConfigProp",
		arm = "literal",
		wireType = "literal",
		value = {
			key_code = prop("KeyCodeProp", "literal", "KEY_CODE_RETURN")
		},
		runtime = { "table" }
	},
	{
		prop = "hold_action_config",
		client = "holdActionConfig",
		descriptor = "HoldActionConfigProp",
		builder = "HoldActionConfigProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		runtime = { "table" },
		data = {
			key_code = prop("KeyCodeProp", "literal", "KEY_CODE_RETURN")
		}
	},
	{
		prop = "hold_action_config",
		client = "holdActionConfig",
		descriptor = "HoldActionConfigProp",
		builder = "HoldActionConfigProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "table" },
		option = {
			type = "literal",
			value = {
				key_code = prop("KeyCodeProp", "literal", "KEY_CODE_RETURN")
			}
		}
	},
	{
		prop = "background_style",
		client = "backgroundStyle",
		descriptor = "ColorStyleProp",
		builder = "ColorStyleProp",
		arm = "token",
		wireType = "token",
		value = "Color.Content.Default",
		runtime = { "table" }
	},
	{
		prop = "background_style",
		client = "backgroundStyle",
		descriptor = "ColorStyleProp",
		builder = "ColorStyleProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "table" },
		option = { type = "token", value = "Color.Content.Default" }
	},
	{
		prop = "title_text_x_alignment",
		client = "titleTextXAlignment",
		descriptor = "TextXAlignmentProp",
		builder = "TextXAlignmentProp",
		arm = "literal",
		wireType = "literal",
		value = "TEXT_X_ALIGNMENT_CENTER",
		runtime = { "EnumItem" }
	},
	{
		prop = "title_text_x_alignment",
		client = "titleTextXAlignment",
		descriptor = "TextXAlignmentProp",
		builder = "TextXAlignmentProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "TEXT_X_ALIGNMENT_CENTER",
		runtime = { "EnumItem" }
	},
	{
		prop = "title_text_x_alignment",
		client = "titleTextXAlignment",
		descriptor = "TextXAlignmentProp",
		builder = "TextXAlignmentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "EnumItem" },
		option = { type = "literal", value = "TEXT_X_ALIGNMENT_CENTER" }
	},
	{
		prop = "image_padding",
		client = "imagePadding",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "image_padding",
		client = "imagePadding",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "image_padding",
		client = "imagePadding",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "image_padding",
		client = "imagePadding",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "image_corner_radius",
		client = "imageCornerRadius",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "image_corner_radius",
		client = "imageCornerRadius",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "image_corner_radius",
		client = "imageCornerRadius",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "image_corner_radius",
		client = "imageCornerRadius",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "universe_id",
		client = "universeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Hello",
		runtime = { "string" }
	},
	{
		prop = "universe_id",
		client = "universeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Hello",
		runtime = { "string" }
	},
	{
		prop = "universe_id",
		client = "universeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "string" }
	},
	{
		prop = "universe_id",
		client = "universeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "format",
		wireType = "format",
		value = {
			str = "Hi {n}",
			args = { n = { kind = { type = "literal", value = "A" } } }
		},
		runtime = { "string" }
	},
	{
		prop = "universe_id",
		client = "universeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Hello" }
	},
	{
		prop = "universe_id",
		client = "universeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	},
	{
		prop = "place_id",
		client = "placeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Hello",
		runtime = { "string" }
	},
	{
		prop = "place_id",
		client = "placeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Hello",
		runtime = { "string" }
	},
	{
		prop = "place_id",
		client = "placeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "string" }
	},
	{
		prop = "place_id",
		client = "placeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "format",
		wireType = "format",
		value = {
			str = "Hi {n}",
			args = { n = { kind = { type = "literal", value = "A" } } }
		},
		runtime = { "string" }
	},
	{
		prop = "place_id",
		client = "placeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Hello" }
	},
	{
		prop = "place_id",
		client = "placeId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	},
	{
		prop = "disable_hold_to_play",
		client = "disableHoldToPlay",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "disable_hold_to_play",
		client = "disableHoldToPlay",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "disable_hold_to_play",
		client = "disableHoldToPlay",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "rating_text",
		client = "ratingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Hello",
		runtime = { "string" }
	},
	{
		prop = "rating_text",
		client = "ratingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Hello",
		runtime = { "string" }
	},
	{
		prop = "rating_text",
		client = "ratingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "string" }
	},
	{
		prop = "rating_text",
		client = "ratingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "format",
		wireType = "format",
		value = {
			str = "Hi {n}",
			args = { n = { kind = { type = "literal", value = "A" } } }
		},
		runtime = { "string" }
	},
	{
		prop = "rating_text",
		client = "ratingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Hello" }
	},
	{
		prop = "rating_text",
		client = "ratingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	},
	{
		prop = "player_count",
		client = "playerCount",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "player_count",
		client = "playerCount",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "player_count",
		client = "playerCount",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "player_count",
		client = "playerCount",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "open_game_details_on_purchase_required",
		client = "openGameDetailsOnPurchaseRequired",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "open_game_details_on_purchase_required",
		client = "openGameDetailsOnPurchaseRequired",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "open_game_details_on_purchase_required",
		client = "openGameDetailsOnPurchaseRequired",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "age_rating_text",
		client = "ageRatingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Hello",
		runtime = { "string" }
	},
	{
		prop = "age_rating_text",
		client = "ageRatingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Hello",
		runtime = { "string" }
	},
	{
		prop = "age_rating_text",
		client = "ageRatingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "string" }
	},
	{
		prop = "age_rating_text",
		client = "ageRatingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "format",
		wireType = "format",
		value = {
			str = "Hi {n}",
			args = { n = { kind = { type = "literal", value = "A" } } }
		},
		runtime = { "string" }
	},
	{
		prop = "age_rating_text",
		client = "ageRatingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Hello" }
	},
	{
		prop = "age_rating_text",
		client = "ageRatingText",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	},
	{
		prop = "disable_default_footer_logic",
		client = "disableDefaultFooterLogic",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "disable_default_footer_logic",
		client = "disableDefaultFooterLogic",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "disable_default_footer_logic",
		client = "disableDefaultFooterLogic",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "video_player",
		client = "videoPlayer",
		descriptor = "LazyNestedComponentProp",
		builder = "LazyNestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "video_player",
		client = "videoPlayer",
		descriptor = "LazyNestedComponentProp",
		builder = "LazyNestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "disable_default_play_button_on_hover",
		client = "disableDefaultPlayButtonOnHover",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "disable_default_play_button_on_hover",
		client = "disableDefaultPlayButtonOnHover",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "disable_default_play_button_on_hover",
		client = "disableDefaultPlayButtonOnHover",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "collection_id",
		client = "collectionId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Hello",
		runtime = { "string" }
	},
	{
		prop = "collection_id",
		client = "collectionId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Hello",
		runtime = { "string" }
	},
	{
		prop = "collection_id",
		client = "collectionId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "string" }
	},
	{
		prop = "collection_id",
		client = "collectionId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "format",
		wireType = "format",
		value = {
			str = "Hi {n}",
			args = { n = { kind = { type = "literal", value = "A" } } }
		},
		runtime = { "string" }
	},
	{
		prop = "collection_id",
		client = "collectionId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Hello" }
	},
	{
		prop = "collection_id",
		client = "collectionId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	},
	{
		prop = "overflow_menu_component",
		client = "overflowMenuComponent",
		descriptor = "LazyNestedComponentProp",
		builder = "LazyNestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "overflow_menu_component",
		client = "overflowMenuComponent",
		descriptor = "LazyNestedComponentProp",
		builder = "LazyNestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "hidden_state_component",
		client = "hiddenStateComponent",
		descriptor = "LazyNestedComponentProp",
		builder = "LazyNestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "hidden_state_component",
		client = "hiddenStateComponent",
		descriptor = "LazyNestedComponentProp",
		builder = "LazyNestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "metadata_font_style",
		client = "metadataFontStyle",
		descriptor = "TypographyProp",
		builder = "TypographyProp",
		arm = "token",
		wireType = "token",
		value = "Typography.BodySmall",
		runtime = { "table" }
	},
	{
		prop = "metadata_font_style",
		client = "metadataFontStyle",
		descriptor = "TypographyProp",
		builder = "TypographyProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "table" },
		option = { type = "token", value = "Typography.BodySmall" }
	},
	{
		prop = "direct_action_component",
		client = "directActionComponent",
		descriptor = "LazyNestedComponentProp",
		builder = "LazyNestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "direct_action_component",
		client = "directActionComponent",
		descriptor = "LazyNestedComponentProp",
		builder = "LazyNestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "use_footer_component_as_default",
		client = "useFooterComponentAsDefault",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "use_footer_component_as_default",
		client = "useFooterComponentAsDefault",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "use_footer_component_as_default",
		client = "useFooterComponentAsDefault",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "footer_trailing_component",
		client = "footerTrailingComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "footer_trailing_component",
		client = "footerTrailingComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	},
	{
		prop = "active_friends_footer_component",
		client = "activeFriendsFooterComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "active_friends_footer_component",
		client = "activeFriendsFooterComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "literal",
			value = { roblox_component = "SduiPropProbe" }
		}
	}
}
DescribeFunction("GameTile props", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), list (copy), ItFunction (copy), runCase (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	
	for _, value in list do
		ItFunction(`{value.prop} {value.arm}`, function()
			-- upvalues: runCase (upval), value (copy)
			runCase(value, "UI_COMPONENT_TYPE_GAME_TILE")
		end)
	end
end)