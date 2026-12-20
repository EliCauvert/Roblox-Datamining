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
		prop = "collection_item_size",
		client = "collectionItemSize",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "XSmall",
		runtime = { "string" }
	},
	{
		prop = "collection_item_size",
		client = "collectionItemSize",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "XSmall",
		runtime = { "string" }
	},
	{
		prop = "collection_item_size",
		client = "collectionItemSize",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "XSmall" }
	},
	{
		prop = "item_height_from_width",
		client = "itemHeightFromWidth",
		descriptor = "UDimProp",
		builder = "UDimTokenValueProp",
		arm = "literal",
		wireType = "literal",
		value = "0,16",
		runtime = { "UDim" }
	},
	{
		prop = "item_height_from_width",
		client = "itemHeightFromWidth",
		descriptor = "UDimProp",
		builder = "UDimTokenValueProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "UDim" }
	},
	{
		prop = "item_height_from_width",
		client = "itemHeightFromWidth",
		descriptor = "UDimProp",
		builder = "UDimTokenValueProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "UDim" },
		option = { type = "literal", value = "0,16" }
	},
	{
		prop = "item_height_from_width",
		client = "itemHeightFromWidth",
		descriptor = "UDimProp",
		builder = "UDimTokenValueProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "0,16",
		runtime = { "UDim" }
	},
	{
		prop = "header_component",
		client = "headerComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "header_component",
		client = "headerComponent",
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
		prop = "scrolling_enabled_override",
		client = "scrollingEnabledOverride",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "scrolling_enabled_override",
		client = "scrollingEnabledOverride",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "scrolling_enabled_override",
		client = "scrollingEnabledOverride",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "max_items_to_show",
		client = "maxItemsToShow",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "max_items_to_show",
		client = "maxItemsToShow",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "max_items_to_show",
		client = "maxItemsToShow",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "max_items_to_show",
		client = "maxItemsToShow",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "should_use_frame_bounds_for_impressions",
		client = "shouldUseFrameBoundsForImpressions",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "should_use_frame_bounds_for_impressions",
		client = "shouldUseFrameBoundsForImpressions",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "should_use_frame_bounds_for_impressions",
		client = "shouldUseFrameBoundsForImpressions",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "on_scroll_to_end",
		client = "onScrollToEnd",
		descriptor = "ActionProp",
		builder = "ActionProp",
		arm = "value",
		wireType = "value",
		value = { kind = { value = { action_type = "ACTION_TYPE_LINK" } } },
		runtime = { "function" }
	},
	{
		prop = "on_scroll_to_end",
		client = "onScrollToEnd",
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
		prop = "scroll_threshold_from_end",
		client = "scrollThresholdFromEnd",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "scroll_threshold_from_end",
		client = "scrollThresholdFromEnd",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "scroll_threshold_from_end",
		client = "scrollThresholdFromEnd",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "scroll_threshold_from_end",
		client = "scrollThresholdFromEnd",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "focus_nav_actions_component",
		client = "focusNavActionsComponent",
		descriptor = "NestedComponentProp",
		builder = "NestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "focus_nav_actions_component",
		client = "focusNavActionsComponent",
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
		prop = "disable_selection_order",
		client = "disableSelectionOrder",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "disable_selection_order",
		client = "disableSelectionOrder",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "disable_selection_order",
		client = "disableSelectionOrder",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "num_items_to_render_off_screen",
		client = "numItemsToRenderOffScreen",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "num_items_to_render_off_screen",
		client = "numItemsToRenderOffScreen",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "num_items_to_render_off_screen",
		client = "numItemsToRenderOffScreen",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "num_items_to_render_off_screen",
		client = "numItemsToRenderOffScreen",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "items",
		client = "items",
		descriptor = "LazyNestedComponentListProp",
		builder = "LazyNestedComponentListProp",
		arm = "item_list",
		wireType = "item_list",
		value = { items = { { roblox_component = "SduiPropProbe" } } },
		runtime = {}
	},
	{
		prop = "items",
		client = "items",
		descriptor = "LazyNestedComponentListProp",
		builder = "LazyNestedComponentListProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = {},
		option = {
			type = "item_list",
			value = { items = { { roblox_component = "SduiPropProbe" } } }
		}
	},
	{
		prop = "item_height_mode",
		client = "itemHeightMode",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Default",
		runtime = { "string" }
	},
	{
		prop = "item_height_mode",
		client = "itemHeightMode",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Default",
		runtime = { "string" }
	},
	{
		prop = "item_height_mode",
		client = "itemHeightMode",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Default" }
	},
	{
		prop = "impression_event_name",
		client = "impressionEventName",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Hello",
		runtime = { "string" }
	},
	{
		prop = "impression_event_name",
		client = "impressionEventName",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Hello",
		runtime = { "string" }
	},
	{
		prop = "impression_event_name",
		client = "impressionEventName",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "string" }
	},
	{
		prop = "impression_event_name",
		client = "impressionEventName",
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
		prop = "impression_event_name",
		client = "impressionEventName",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Hello" }
	},
	{
		prop = "impression_event_name",
		client = "impressionEventName",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	},
	{
		prop = "skip_item_impressions_log",
		client = "skipItemImpressionsLog",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "skip_item_impressions_log",
		client = "skipItemImpressionsLog",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "skip_item_impressions_log",
		client = "skipItemImpressionsLog",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "enable_hover_overflow",
		client = "enableHoverOverflow",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "enable_hover_overflow",
		client = "enableHoverOverflow",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "enable_hover_overflow",
		client = "enableHoverOverflow",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "num_columns_override",
		client = "numColumnsOverride",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "num_columns_override",
		client = "numColumnsOverride",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "num_columns_override",
		client = "numColumnsOverride",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "num_columns_override",
		client = "numColumnsOverride",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "respect_clip_ancestors",
		client = "respectClipAncestors",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "respect_clip_ancestors",
		client = "respectClipAncestors",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "respect_clip_ancestors",
		client = "respectClipAncestors",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "overflow_item",
		client = "overflowItem",
		descriptor = "LazyNestedComponentProp",
		builder = "LazyNestedComponentProp",
		arm = "literal",
		wireType = "literal",
		value = { roblox_component = "SduiPropProbe" },
		runtime = {}
	},
	{
		prop = "overflow_item",
		client = "overflowItem",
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
		prop = "preferred_text_size_line_count",
		client = "preferredTextSizeLineCount",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "preferred_text_size_line_count",
		client = "preferredTextSizeLineCount",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "preferred_text_size_line_count",
		client = "preferredTextSizeLineCount",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "preferred_text_size_line_count",
		client = "preferredTextSizeLineCount",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "test_id",
		client = "testId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Hello",
		runtime = { "string" }
	},
	{
		prop = "test_id",
		client = "testId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Hello",
		runtime = { "string" }
	},
	{
		prop = "test_id",
		client = "testId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "string" }
	},
	{
		prop = "test_id",
		client = "testId",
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
		prop = "test_id",
		client = "testId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Hello" }
	},
	{
		prop = "test_id",
		client = "testId",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	}
}
DescribeFunction("CollectionCarousel props", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), list (copy), ItFunction (copy), runCase (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	
	for _, value in list do
		ItFunction(`{value.prop} {value.arm}`, function()
			-- upvalues: runCase (upval), value (copy)
			runCase(value, "UI_COMPONENT_TYPE_COLLECTION_CAROUSEL")
		end)
	end
end)