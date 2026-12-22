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
		prop = "anchor_point",
		client = "anchorPoint",
		descriptor = "Vector2Prop",
		builder = "Vector2TokenValueProp",
		arm = "literal",
		wireType = "literal",
		value = "0.5,0.5",
		runtime = { "Vector2" }
	},
	{
		prop = "anchor_point",
		client = "anchorPoint",
		descriptor = "Vector2Prop",
		builder = "Vector2TokenValueProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "Vector2" }
	},
	{
		prop = "anchor_point",
		client = "anchorPoint",
		descriptor = "Vector2Prop",
		builder = "Vector2TokenValueProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "Vector2" },
		option = { type = "literal", value = "0.5,0.5" }
	},
	{
		prop = "anchor_point",
		client = "anchorPoint",
		descriptor = "Vector2Prop",
		builder = "Vector2TokenValueProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "0.5,0.5",
		runtime = { "Vector2" }
	},
	{
		prop = "clips_descendants",
		client = "clipsDescendants",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "clips_descendants",
		client = "clipsDescendants",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "clips_descendants",
		client = "clipsDescendants",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "layout_order",
		client = "layoutOrder",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "layout_order",
		client = "layoutOrder",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "layout_order",
		client = "layoutOrder",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "layout_order",
		client = "layoutOrder",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "position",
		client = "position",
		descriptor = "UDim2Prop",
		builder = "UDim2TokenValueProp",
		arm = "literal",
		wireType = "literal",
		value = "0,100,0,50",
		runtime = { "UDim2" }
	},
	{
		prop = "position",
		client = "position",
		descriptor = "UDim2Prop",
		builder = "UDim2TokenValueProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "UDim2" }
	},
	{
		prop = "position",
		client = "position",
		descriptor = "UDim2Prop",
		builder = "UDim2TokenValueProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "UDim2" },
		option = { type = "literal", value = "0,100,0,50" }
	},
	{
		prop = "position",
		client = "position",
		descriptor = "UDim2Prop",
		builder = "UDim2TokenValueProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "0,100,0,50",
		runtime = { "UDim2" }
	},
	{
		prop = "size",
		client = "size",
		descriptor = "UDim2Prop",
		builder = "UDim2TokenValueProp",
		arm = "literal",
		wireType = "literal",
		value = "0,100,0,50",
		runtime = { "UDim2" }
	},
	{
		prop = "size",
		client = "size",
		descriptor = "UDim2Prop",
		builder = "UDim2TokenValueProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "UDim2" }
	},
	{
		prop = "size",
		client = "size",
		descriptor = "UDim2Prop",
		builder = "UDim2TokenValueProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "UDim2" },
		option = { type = "literal", value = "0,100,0,50" }
	},
	{
		prop = "size",
		client = "size",
		descriptor = "UDim2Prop",
		builder = "UDim2TokenValueProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "0,100,0,50",
		runtime = { "UDim2" }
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
		prop = "on_secondary_activated",
		client = "onSecondaryActivated",
		descriptor = "ActionProp",
		builder = "ActionProp",
		arm = "value",
		wireType = "value",
		value = { kind = { value = { action_type = "ACTION_TYPE_LINK" } } },
		runtime = { "function" }
	},
	{
		prop = "on_secondary_activated",
		client = "onSecondaryActivated",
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
		prop = "tag",
		client = "tag",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "Hello",
		runtime = { "string" }
	},
	{
		prop = "tag",
		client = "tag",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "Hello",
		runtime = { "string" }
	},
	{
		prop = "tag",
		client = "tag",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "string" }
	},
	{
		prop = "tag",
		client = "tag",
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
		prop = "tag",
		client = "tag",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "Hello" }
	},
	{
		prop = "tag",
		client = "tag",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "translation",
		wireType = "translation",
		value = { map_key = "K", namespace = "n", key = "k" },
		runtime = { "string" }
	},
	{
		prop = "visible",
		client = "visible",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "visible",
		client = "visible",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "visible",
		client = "visible",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "is_disabled",
		client = "isDisabled",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "is_disabled",
		client = "isDisabled",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "is_disabled",
		client = "isDisabled",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "selectable",
		client = "selectable",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "selectable",
		client = "selectable",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "selectable",
		client = "selectable",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "selection_group",
		client = "selectionGroup",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "literal",
		wireType = "literal",
		value = true,
		runtime = { "boolean" }
	},
	{
		prop = "selection_group",
		client = "selectionGroup",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = true,
		runtime = { "boolean" }
	},
	{
		prop = "selection_group",
		client = "selectionGroup",
		descriptor = "BoolProp",
		builder = "BoolProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "boolean" },
		option = { type = "literal", value = true }
	},
	{
		prop = "rotation",
		client = "rotation",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "rotation",
		client = "rotation",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "rotation",
		client = "rotation",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "rotation",
		client = "rotation",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "scale",
		client = "scale",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "scale",
		client = "scale",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "scale",
		client = "scale",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "scale",
		client = "scale",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "group_transparency",
		client = "groupTransparency",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "group_transparency",
		client = "groupTransparency",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "group_transparency",
		client = "groupTransparency",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "group_transparency",
		client = "groupTransparency",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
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
		prop = "corner_radius",
		client = "cornerRadius",
		descriptor = "UDimProp",
		builder = "UDimTokenValueProp",
		arm = "literal",
		wireType = "literal",
		value = "0,16",
		runtime = { "UDim" }
	},
	{
		prop = "corner_radius",
		client = "cornerRadius",
		descriptor = "UDimProp",
		builder = "UDimTokenValueProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "UDim" }
	},
	{
		prop = "corner_radius",
		client = "cornerRadius",
		descriptor = "UDimProp",
		builder = "UDimTokenValueProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "UDim" },
		option = { type = "literal", value = "0,16" }
	},
	{
		prop = "corner_radius",
		client = "cornerRadius",
		descriptor = "UDimProp",
		builder = "UDimTokenValueProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "0,16",
		runtime = { "UDim" }
	},
	{
		prop = "cursor_type",
		client = "cursorType",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "SelectedKnob",
		runtime = { "string" }
	},
	{
		prop = "cursor_type",
		client = "cursorType",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "SelectedKnob",
		runtime = { "string" }
	},
	{
		prop = "cursor_type",
		client = "cursorType",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "SelectedKnob" }
	},
	{
		prop = "aspect_ratio",
		client = "aspectRatio",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "aspect_ratio",
		client = "aspectRatio",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "aspect_ratio",
		client = "aspectRatio",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "aspect_ratio",
		client = "aspectRatio",
		descriptor = "FloatProp",
		builder = "FloatProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "size_constraint",
		client = "sizeConstraint",
		descriptor = "SizeConstraintProp",
		builder = "SizeConstraintProp",
		arm = "literal",
		wireType = "literal",
		value = "SIZE_CONSTRAINT_RELATIVE_XY",
		runtime = { "EnumItem" }
	},
	{
		prop = "size_constraint",
		client = "sizeConstraint",
		descriptor = "SizeConstraintProp",
		builder = "SizeConstraintProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "SIZE_CONSTRAINT_RELATIVE_XY",
		runtime = { "EnumItem" }
	},
	{
		prop = "size_constraint",
		client = "sizeConstraint",
		descriptor = "SizeConstraintProp",
		builder = "SizeConstraintProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "EnumItem" },
		option = { type = "literal", value = "SIZE_CONSTRAINT_RELATIVE_XY" }
	},
	{
		prop = "automatic_size",
		client = "automaticSize",
		descriptor = "AutomaticSizeProp",
		builder = "AutomaticSizeProp",
		arm = "literal",
		wireType = "literal",
		value = "AUTOMATIC_SIZE_XY",
		runtime = { "EnumItem" }
	},
	{
		prop = "automatic_size",
		client = "automaticSize",
		descriptor = "AutomaticSizeProp",
		builder = "AutomaticSizeProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "AUTOMATIC_SIZE_XY",
		runtime = { "EnumItem" }
	},
	{
		prop = "automatic_size",
		client = "automaticSize",
		descriptor = "AutomaticSizeProp",
		builder = "AutomaticSizeProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "EnumItem" },
		option = { type = "literal", value = "AUTOMATIC_SIZE_XY" }
	},
	{
		prop = "padding",
		client = "padding",
		descriptor = "StructProp",
		builder = "StructProp",
		arm = "literal",
		wireType = "literal",
		value = { a = 1 },
		runtime = { "table" }
	},
	{
		prop = "padding",
		client = "padding",
		descriptor = "StructProp",
		builder = "StructProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		runtime = { "table" },
		data = { a = 1 }
	},
	{
		prop = "padding",
		client = "padding",
		descriptor = "StructProp",
		builder = "StructProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "table" },
		option = { type = "literal", value = { a = 1 } }
	},
	{
		prop = "z_index",
		client = "zIndex",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "literal",
		wireType = "literal",
		value = 8,
		runtime = { "number" }
	},
	{
		prop = "z_index",
		client = "zIndex",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = 8,
		runtime = { "number" }
	},
	{
		prop = "z_index",
		client = "zIndex",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "token",
		wireType = "token",
		value = "Padding.Small",
		runtime = { "number" }
	},
	{
		prop = "z_index",
		client = "zIndex",
		descriptor = "Int32Prop",
		builder = "Int32Prop",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "number" },
		option = { type = "literal", value = 8 }
	},
	{
		prop = "children",
		client = "children",
		descriptor = "NestedComponentListProp",
		builder = "NestedComponentListProp",
		arm = "item_list",
		wireType = "item_list",
		value = { items = { { roblox_component = "SduiPropProbe" } } },
		runtime = {}
	},
	{
		prop = "children",
		client = "children",
		descriptor = "NestedComponentListProp",
		builder = "NestedComponentListProp",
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
		prop = "state_layer_affordance",
		client = "stateLayerAffordance",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "literal",
		wireType = "literal",
		value = "None",
		runtime = { "string" }
	},
	{
		prop = "state_layer_affordance",
		client = "stateLayerAffordance",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "binding_path",
		wireType = "binding_path",
		value = nil,
		data = "None",
		runtime = { "string" }
	},
	{
		prop = "state_layer_affordance",
		client = "stateLayerAffordance",
		descriptor = "StringProp",
		builder = "StringProp",
		arm = "conditional",
		wireType = "conditional",
		value = nil,
		runtime = { "string" },
		option = { type = "literal", value = "None" }
	}
}
DescribeFunction("View props", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), list (copy), ItFunction (copy), runCase (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	
	for _, value in list do
		ItFunction(`{value.prop} {value.arm}`, function()
			-- upvalues: runCase (upval), value (copy)
			runCase(value, "UI_COMPONENT_TYPE_VIEW")
		end)
	end
end)