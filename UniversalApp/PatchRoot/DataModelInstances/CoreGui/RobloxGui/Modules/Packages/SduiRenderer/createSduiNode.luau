local Parent = script:FindFirstAncestor("SduiRenderer").Parent
local CreateLoggerModule = require(Parent.Host.createLogger)
local HostScopeModule = require(Parent.Host.HostScope)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local SourceProbeModule = require(Parent.PageRuntime.sourceProbe)
local ViewModelParentModule = require(Parent.PageRuntime.viewModelParent)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local CreateBoundPropsModule = require(script.Parent.createBoundProps)
local DeriveSduiNodeStateModule = require(script.Parent.deriveSduiNodeState)
local GetSduiNodeDefinitionsModule = require(script.Parent.getSduiNodeDefinitions)
local RequiresDataBindingModule = require(script.Parent.requiresDataBinding)
local SduiNodeChildrenModule = require(script.Parent.sduiNodeChildren)
local SduiNodeComparatorsModule = require(script.Parent.sduiNodeComparators)
local SduiNodeConstantsModule = require(script.Parent.sduiNodeConstants)
local SduiNodeMappingsModule = require(script.Parent.sduiNodeMappings)
local ViewContentWidthModule = require(script.Parent.viewContentWidth)
local NOCHILDCONFIGS = SduiNodeConstantsModule.NO_CHILD_CONFIGS
local NOINHERITED = SduiNodeConstantsModule.NO_INHERITED
local NONAMES = SduiNodeConstantsModule.NO_NAMES
local NONESTED = SduiNodeConstantsModule.NO_NESTED
local EMPTYNAMES = SduiNodeConstantsModule.EMPTY_NAMES
local NOSLOTNODES = SduiNodeConstantsModule.NO_SLOT_NODES
local NOSLOTLISTSNODES = SduiNodeConstantsModule.NO_SLOT_LISTS_NODES
local NoComponent = SduiNodeConstantsModule.noComponent
local SduiRenderer = CreateLoggerModule("SduiRenderer")
local NoSlots = SduiNodeConstantsModule.noSlots
local NoSlotLists = SduiNodeConstantsModule.noSlotLists
local NoViewProps = SduiNodeConstantsModule.noViewProps
local SameEntries = SduiNodeComparatorsModule.sameEntries
local SameStateFunction = SduiNodeComparatorsModule.sameState
local SameView = SduiNodeComparatorsModule.sameView
local StableInputsOptionsResult = ViewModelParentModule.stableInputsOptions()
local SduiRendererNodesByHandle = HostScopeModule.declare("SduiRenderer.nodesByHandle", function()
	return (setmetatable({}, { __mode = "kv" }))
end)
local Definition = nil

local function _(p1, p2)
	return (rawequal(p1, p2))
end

local _ = function(p1): boolean
	-- upvalues: SourceProbeModule (copy)
	local _, SourcesResult2 = SourceProbeModule.sources(p1, true)
	
	return SourcesResult2 == nil
end

local _ = function(p1, p2): boolean
	-- upvalues: RequiresDataBindingModule (copy)
	return if RequiresDataBindingModule(p1) or p2.extraLocalPropSignals ~= nil then true elseif getmetatable(p1) == nil then p1.readTokens ~= nil or p1.read ~= nil or p1.isFiltered ~= nil else p1.readsTokens == true
end

Definition = {
	name = "SduiNode",
	transparent = true,
	viewModel = function(p1)
		-- upvalues: GetSduiNodeDefinitionsModule (copy), NOCHILDCONFIGS (copy), RequiresDataBindingModule (copy), CreateBoundPropsModule (copy), DeriveSduiNodeStateModule (copy), TypedTutilsModule (copy), NOINHERITED (copy), NOSLOTNODES (copy), NOSLOTLISTSNODES (copy), SignalsModule (copy), SameStateFunction (copy), SduiComponentTypeModule (copy), ViewContentWidthModule (copy), SduiRenderer (copy), SduiNodeChildrenModule (copy), ViewModelParentModule (copy), StableInputsOptionsResult (copy), Definition (ref), SameEntries (copy), NoSlotLists (copy), NoComponent (copy), NoSlots (copy), NoViewProps (copy), SourceProbeModule (copy), SameView (copy), NONAMES (copy), NONESTED (copy), EMPTYNAMES (copy), SduiRendererNodesByHandle (copy), DeclaresFocusModule (copy)
		local InputsFunction = p1.inputs
		local Config = nil
		local LocalAnalyticsData = nil
		
		local function _(p2)
			-- upvalues: InputsFunction (copy), Config (ref), LocalAnalyticsData (ref)
			local InputsResult = InputsFunction(p2)
			local LocalAnalyticsData1 = InputsResult.localAnalyticsData
			
			if LocalAnalyticsData1 and (InputsResult.config ~= Config or LocalAnalyticsData1 ~= LocalAnalyticsData) then
				Config = InputsResult.config
				LocalAnalyticsData = LocalAnalyticsData1
				InputsResult.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData1)
			end
			return InputsResult
		end
		
		local InputsResult = InputsFunction(false)
		local LocalAnalyticsData1 = InputsResult.localAnalyticsData
		
		if LocalAnalyticsData1 and (InputsResult.config ~= Config or LocalAnalyticsData1 ~= LocalAnalyticsData) then
			Config = InputsResult.config
			LocalAnalyticsData = LocalAnalyticsData1
			InputsResult.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData1)
		end
		local ComponentType = InputsResult.config.componentType
		local GetResult = GetSduiNodeDefinitionsModule().get(ComponentType)
		local Bindings = if GetResult then GetResult.bindings else nil
		local PropInterface = if GetResult then GetResult.propInterface else nil
		local Mapping = if GetResult then GetResult.mapping else nil
		
		if Mapping ~= nil and Mapping.passThrough then
			Mapping = nil
		end
		local SduiContext = nil
		local ErrorContext = nil
		local DerivedContext = nil
		local v1 = nil
		local NOCHILDCONFIGS1 = NOCHILDCONFIGS
		local Props = nil
		local ChildConfigs = nil
		local v2 = "ready"
		local v3 = nil
		
		local function boundSources(p2)
			-- upvalues: InputsFunction (copy), Config (ref), LocalAnalyticsData (ref), RequiresDataBindingModule (upval), v3 (ref), Bindings (copy)
			local InputsResult = InputsFunction(p2)
			local LocalAnalyticsData1 = InputsResult.localAnalyticsData
			
			if LocalAnalyticsData1 and (InputsResult.config ~= Config or LocalAnalyticsData1 ~= LocalAnalyticsData) then
				Config = InputsResult.config
				LocalAnalyticsData = LocalAnalyticsData1
				InputsResult.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData1)
			end
			local Config1 = InputsResult.config
			local PropSignals = if RequiresDataBindingModule(Config1) then Config1.propSignals else nil
			local ExtraLocalPropSignals = InputsResult.extraLocalPropSignals
			local v4 = v3
			
			if v4 == nil or v4.config ~= Config1 or v4.props ~= Config1.props or v4.propSignals ~= PropSignals or v4.extraLocalPropSignals ~= ExtraLocalPropSignals or v4.extraLocalProps ~= InputsResult.extraLocalProps then
				local config = {
					config = Config1,
					props = Config1.props,
					propSignals = PropSignals,
					extraLocalPropSignals = ExtraLocalPropSignals,
					extraLocalProps = InputsResult.extraLocalProps,
					bindings = Bindings
				}
				v3 = config
				
				return config
			else
				return v4
			end
		end
		
		local BoundProps = if Bindings then CreateBoundPropsModule.createBoundProps(boundSources) else nil
		
		local function derive(p2, p3)
			-- upvalues: DerivedContext (ref), SduiContext (ref), ErrorContext (ref), DeriveSduiNodeStateModule (upval), Bindings (copy), BoundProps (copy), v1 (ref), TypedTutilsModule (upval), NOCHILDCONFIGS1 (ref), GetResult (copy), PropInterface (copy), Props (ref), ChildConfigs (ref), v2 (ref), NOINHERITED (upval), NOSLOTNODES (upval), NOSLOTLISTSNODES (upval)
			local Config = p2.config
			local SduiContext1 = p2.sduiContext
			local ErrorContext1 = if getmetatable(Config) == nil then Config.errorContext else Config
			
			if DerivedContext == nil or SduiContext1 ~= SduiContext or ErrorContext1 ~= ErrorContext then
				local NoDerivedContext: boolean = DerivedContext == nil or ErrorContext1 ~= ErrorContext
				SduiContext = SduiContext1
				ErrorContext = ErrorContext1
				DerivedContext = DeriveSduiNodeStateModule.createDerivedContext(SduiContext1, Config)
				
				if NoDerivedContext then
					DeriveSduiNodeStateModule.reportMissingSource(Config, p2)
				end
			end
			local SduiContext2 = DerivedContext
			local Tokens = if Config.readTokens == nil then nil else Config:readTokens(p3)
			local CollectDataBoundResult, CollectDataBoundResult2 = DeriveSduiNodeStateModule.collectDataBound(Config, p2, Bindings, p3, Tokens)
			local MergePropsResult, MergePropsResult2, MergePropsResult3 = DeriveSduiNodeStateModule.mergeProps(Config, p2, CollectDataBoundResult, Bindings, BoundProps, p3, Tokens)
			MergePropsResult.componentConfig = Config
			MergePropsResult.sduiContext = SduiContext2
			MergePropsResult.debugName = p2.debugName
			MergePropsResult.analyticsContext = Config.analyticsContext
			local MergePropsResult1 = if v1 == nil or not TypedTutilsModule.shallowEqual(v1, MergePropsResult) then MergePropsResult else v1
			v1 = MergePropsResult1
			local ChildConfigs1 = DeriveSduiNodeStateModule.buildChildConfigs(MergePropsResult2, MergePropsResult3, NOCHILDCONFIGS1)
			NOCHILDCONFIGS1 = ChildConfigs1
			local ValidatedStatusResult = "ready"
			
			if CollectDataBoundResult2 then
				ValidatedStatusResult = "filtered"
			elseif GetResult == nil then
				ValidatedStatusResult = "unregistered"
			elseif PropInterface then
				if MergePropsResult1 == Props and ChildConfigs1 == ChildConfigs then
					ValidatedStatusResult = v2
				else
					ValidatedStatusResult = DeriveSduiNodeStateModule.validatedStatus(MergePropsResult1, ChildConfigs1, PropInterface)
					Props = MergePropsResult1
					ChildConfigs = ChildConfigs1
					v2 = ValidatedStatusResult
				end
			end
			return {
				component = nil,
				viewProps = nil,
				sduiContext = SduiContext2,
				debugName = p2.debugName,
				inherited = p2.inherited or NOINHERITED,
				props = MergePropsResult1,
				childConfigs = ChildConfigs1,
				status = ValidatedStatusResult,
				nested = NOSLOTNODES,
				lists = NOSLOTLISTSNODES,
				slots = NOSLOTNODES,
				slotLists = NOSLOTLISTSNODES
			}
		end
		
		local v4 = nil
		local v5 = nil
		local v6 = nil
		
		local function state(p2)
			-- upvalues: InputsFunction (copy), Config (ref), LocalAnalyticsData (ref), RequiresDataBindingModule (upval), v4 (ref), SignalsModule (upval), derive (copy), SameStateFunction (upval), v5 (ref), v6 (ref)
			local InputsResult = InputsFunction(false)
			local LocalAnalyticsData1 = InputsResult.localAnalyticsData
			
			if LocalAnalyticsData1 and (InputsResult.config ~= Config or LocalAnalyticsData1 ~= LocalAnalyticsData) then
				Config = InputsResult.config
				LocalAnalyticsData = LocalAnalyticsData1
				InputsResult.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData1)
			end
			local Config1 = InputsResult.config
			
			if if RequiresDataBindingModule(Config1) or InputsResult.extraLocalPropSignals ~= nil then true elseif getmetatable(Config1) == nil then Config1.readTokens ~= nil or (Config1.read ~= nil or Config1.isFiltered ~= nil) else Config1.readsTokens == true then
				local Callback = v4
				
				if Callback == nil then
					Callback = SignalsModule.createComputed(function(p3)
						-- upvalues: derive (upval), InputsFunction (upval), Config (upval), LocalAnalyticsData (upval)
						local InputsResult = InputsFunction(p3)
						local LocalAnalyticsData1 = InputsResult.localAnalyticsData
						
						if LocalAnalyticsData1 and (InputsResult.config ~= Config or LocalAnalyticsData1 ~= LocalAnalyticsData) then
							Config = InputsResult.config
							LocalAnalyticsData = LocalAnalyticsData1
							InputsResult.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData1)
						end
						return (derive(InputsResult, p3))
					end, SameStateFunction)
					v4 = Callback
				end
				return Callback(p2)
			else
				local InputsResult1 = InputsFunction(p2)
				local LocalAnalyticsData2 = InputsResult1.localAnalyticsData
				
				if LocalAnalyticsData2 and (InputsResult1.config ~= Config or LocalAnalyticsData2 ~= LocalAnalyticsData) then
					Config = InputsResult1.config
					LocalAnalyticsData = LocalAnalyticsData2
					InputsResult1.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData2)
				end
				if InputsResult == v5 then
					return v6
				end
				local DeriveResult = derive(InputsResult, false)
				local v7 = v6
				
				if v7 ~= nil and SameStateFunction(v7, DeriveResult) then
					DeriveResult = v7
				end
				v5 = InputsResult
				v6 = DeriveResult
				
				return DeriveResult
			end
		end
		
		local function sduiContext(p2)
			-- upvalues: state (copy)
			return state(p2).sduiContext
		end
		
		local function props(p2)
			-- upvalues: state (copy)
			return state(p2).props
		end
		
		local function status(p2)
			-- upvalues: state (copy)
			return state(p2).status
		end
		
		local function childConfigsOf(p2)
			-- upvalues: state (copy)
			return state(p2).childConfigs
		end
		
		local function ready(p2): boolean
			-- upvalues: state (copy)
			return state(p2).status == "ready"
		end
		
		local function inherited(p2)
			-- upvalues: InputsFunction (copy), Config (ref), LocalAnalyticsData (ref), NOINHERITED (upval)
			local InputsResult = InputsFunction(p2)
			local LocalAnalyticsData1 = InputsResult.localAnalyticsData
			
			if LocalAnalyticsData1 and (InputsResult.config ~= Config or LocalAnalyticsData1 ~= LocalAnalyticsData) then
				Config = InputsResult.config
				LocalAnalyticsData = LocalAnalyticsData1
				InputsResult.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData1)
			end
			return InputsResult.inherited or NOINHERITED
		end
		
		local Computed = nil
		local Page = p1.page
		
		if Page ~= nil and ComponentType == SduiComponentTypeModule.View then
			local ContentWidthFunction = Page.contentWidth
			Computed = SignalsModule.createComputed(function(p2)
				-- upvalues: ContentWidthFunction (copy), ViewContentWidthModule (upval), state (copy)
				local ContentWidthResult = ContentWidthFunction(p2)
				
				return ViewContentWidthModule(state(p2).props, ContentWidthResult) or ContentWidthResult
			end)
		end
		local OptionalChilds = {}
		
		local function nestedNode(Key, p2)
			-- upvalues: OptionalChilds (copy), SduiRenderer (upval), state (copy), SduiNodeChildrenModule (upval), Computed (ref), ViewModelParentModule (upval), StableInputsOptionsResult (upval), p1 (copy), Definition (upval)
			local OptionalChild = OptionalChilds[Key]
			
			if OptionalChild == nil then
				local v7 = nil
				local v8 = nil
				local SduiContext = nil
				local DebugName = nil
				local Inherited = nil
				local OptionalChild1 = p1.createOptionalChild(Definition, function(p3)
					-- upvalues: state (upval), SduiNodeChildrenModule (upval), Key (copy), v7 (ref), v8 (ref), SduiContext (ref), DebugName (ref), Inherited (ref), p2 (copy)
					local v9 = state(p3)
					local NestedConfigOfResult = SduiNodeChildrenModule.nestedConfigOf(v9, Key)
					
					if NestedConfigOfResult == nil then
						return nil
					elseif v7 == nil or NestedConfigOfResult ~= v8 or v9.sduiContext ~= SduiContext or v9.debugName ~= DebugName or v9.inherited ~= Inherited then
						v8 = NestedConfigOfResult
						SduiContext = v9.sduiContext
						DebugName = v9.debugName
						Inherited = v9.inherited
						local NestedChildInputsResult = SduiNodeChildrenModule.nestedChildInputs(NestedConfigOfResult, v9.sduiContext, v9.debugName, Key, v9.inherited, p2)
						v7 = NestedChildInputsResult
						
						return NestedChildInputsResult
					else
						return v7
					end
				end, if Computed == nil then StableInputsOptionsResult else ViewModelParentModule.stableInputsOptions(Computed))
				OptionalChilds[Key] = OptionalChild1
				
				return OptionalChild1
			else
				if p2 ~= nil then
					SduiRenderer.warning(`nested child "{Key}" exists already: its extra props are ignored`)
				end
				return OptionalChild
			end
		end
		
		local t = {}
		
		local function listNode(Key, p2)
			-- upvalues: t (copy), SduiRenderer (upval), SignalsModule (upval), state (copy), SduiNodeChildrenModule (upval), InputsFunction (copy), Config (ref), LocalAnalyticsData (ref), NOINHERITED (upval), SameEntries (upval), p1 (copy), Definition (upval), Computed (ref)
			local Entry = t[Key]
			
			if Entry == nil then
				local Children = p1.createChildren(SignalsModule.createComputed(function(p3)
					-- upvalues: state (upval), SduiNodeChildrenModule (upval), Key (copy), InputsFunction (upval), Config (upval), LocalAnalyticsData (upval), NOINHERITED (upval), p2 (copy)
					local StateResult = state(p3)
					local ListConfigsOfResult = SduiNodeChildrenModule.listConfigsOf(StateResult, Key)
					
					if ListConfigsOfResult == nil then
						return {}
					end
					local ListEntriesFunction = SduiNodeChildrenModule.listEntries
					local SduiContext = StateResult.sduiContext
					local InputsResult = InputsFunction(p3)
					local LocalAnalyticsData1 = InputsResult.localAnalyticsData
					
					if LocalAnalyticsData1 and (InputsResult.config ~= Config or LocalAnalyticsData1 ~= LocalAnalyticsData) then
						Config = InputsResult.config
						LocalAnalyticsData = LocalAnalyticsData1
						InputsResult.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData1)
					end
					local Inherited = InputsResult.inherited or NOINHERITED
					local InputsResult1 = InputsFunction(p3)
					local LocalAnalyticsData2 = InputsResult1.localAnalyticsData
					
					if LocalAnalyticsData2 and (InputsResult1.config ~= Config or LocalAnalyticsData2 ~= LocalAnalyticsData) then
						Config = InputsResult1.config
						LocalAnalyticsData = LocalAnalyticsData2
						InputsResult1.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData2)
					end
					return ListEntriesFunction(ListConfigsOfResult, Key, SduiContext, Inherited, InputsResult1.debugName, p2)
				end, SameEntries), {
					identity = SduiNodeChildrenModule.identityOf,
					definition = Definition,
					inputs = SduiNodeChildrenModule.inputsOf,
					contentWidth = Computed
				})
				t[Key] = Children
				
				return Children
			end
			if p2 ~= nil then
				SduiRenderer.warning(`list "{Key}" exists already: its extra props are ignored`)
			end
			return Entry
		end
		
		local v7 = nil
		local Callback: (any) -> () = nil
		local config = nil
		local v8 = nil
		local NOSLOTNODES1 = NOSLOTNODES
		local NOSLOTLISTSNODES1 = NOSLOTLISTSNODES
		local Flag = nil
		local v9 = nil
		config = {
			componentType = ComponentType,
			definition = GetResult,
			status = status,
			inherited = inherited,
			props = props,
			sduiContext = sduiContext,
			childConfigs = childConfigsOf,
			nested = function(Key, p2)
				-- upvalues: OptionalChilds (copy), state (copy), SduiNodeChildrenModule (upval), Computed (ref), ViewModelParentModule (upval), StableInputsOptionsResult (upval), p1 (copy), Definition (upval)
				local OptionalChild = OptionalChilds[Key]
				local Callback = nil
				
				if OptionalChild == nil then
					local v10 = nil
					local v11 = nil
					local SduiContext = nil
					local DebugName = nil
					local Inherited = nil
					local v12 = nil
					local OptionalChild1 = p1.createOptionalChild(Definition, function(p3)
						-- upvalues: state (upval), SduiNodeChildrenModule (upval), Key (copy), v10 (ref), v11 (ref), SduiContext (ref), DebugName (ref), Inherited (ref), v12 (copy)
						local v13 = state(p3)
						local NestedConfigOfResult = SduiNodeChildrenModule.nestedConfigOf(v13, Key)
						
						if NestedConfigOfResult == nil then
							return nil
						elseif v10 == nil or NestedConfigOfResult ~= v11 or v13.sduiContext ~= SduiContext or v13.debugName ~= DebugName or v13.inherited ~= Inherited then
							v11 = NestedConfigOfResult
							SduiContext = v13.sduiContext
							DebugName = v13.debugName
							Inherited = v13.inherited
							local NestedChildInputsResult = SduiNodeChildrenModule.nestedChildInputs(NestedConfigOfResult, v13.sduiContext, v13.debugName, Key, v13.inherited, v12)
							v10 = NestedChildInputsResult
							
							return NestedChildInputsResult
						else
							return v10
						end
					end, if Computed == nil then StableInputsOptionsResult else ViewModelParentModule.stableInputsOptions(Computed))
					OptionalChilds[Key] = OptionalChild1
					Callback = OptionalChild1
				else
					Callback = OptionalChild
				end
				return Callback(p2)
			end,
			lists = function(p2, p3)
				-- upvalues: state (copy), listNode (copy)
				return if state(p3).childConfigs.lists[p2] == nil then nil else listNode(p2)(p3)
			end,
			nestedProps = function(p2)
				-- upvalues: state (copy), NONAMES (upval)
				local StateResult = state(p2)
				
				return if StateResult.status == "ready" then StateResult.childConfigs.nestedProps else NONAMES
			end,
			listProps = function(p2)
				-- upvalues: state (copy), NONAMES (upval)
				local StateResult = state(p2)
				
				return if StateResult.status == "ready" then StateResult.childConfigs.listProps else NONAMES
			end,
			view = function(p2)
				-- upvalues: Mapping (ref), state (copy), NOCHILDCONFIGS (upval), Flag (ref), config (ref), NoSlotLists (upval), NoComponent (upval), NoSlots (upval), NoViewProps (upval), SourceProbeModule (upval), v9 (ref), NOSLOTNODES (upval), NOSLOTLISTSNODES (upval), v8 (ref), SignalsModule (upval), SduiNodeChildrenModule (upval), NOSLOTNODES1 (ref), NOSLOTLISTSNODES1 (ref), SameView (upval)
				if Mapping == nil and state(false).childConfigs == NOCHILDCONFIGS then
					return state(p2)
				end
				if Flag == nil then
					local SlotLists = config.slotLists
					local ViewPropsFunction = config.viewProps
					Flag = false
					
					if Mapping ~= nil and rawequal(SlotLists, NoSlotLists) then
						local _, SourcesResult2 = SourceProbeModule.sources(function(p3)
							-- upvalues: config (upval), NoComponent (upval), NoSlots (upval), ViewPropsFunction (copy), NoViewProps (upval)
							config.component(not rawequal(config.component, NoComponent) and p3)
							config.slots(not rawequal(config.slots, NoSlots) and p3)
							ViewPropsFunction(not rawequal(ViewPropsFunction, NoViewProps) and p3)
						end, true)
						Flag = SourcesResult2 == nil
					end
				end
				if Flag then
					local ComponentResult = config.component(not rawequal(config.component, NoComponent) and p2)
					local SlotsResult = config.slots(not rawequal(config.slots, NoSlots) and p2)
					local ViewPropsResult = config.viewProps(not rawequal(config.viewProps, NoViewProps) and p2)
					local v10 = v9
					
					if v10 == nil or v10.component ~= ComponentResult or v10.slots ~= SlotsResult or v10.viewProps ~= ViewPropsResult then
						local StateResult = state(false)
						local config1 = {
							status = StateResult.status,
							props = StateResult.props,
							nested = NOSLOTNODES,
							lists = NOSLOTLISTSNODES,
							component = ComponentResult,
							slots = SlotsResult,
							slotLists = NOSLOTLISTSNODES,
							viewProps = ViewPropsResult
						}
						v9 = config1
						
						return config1
					else
						return v10
					end
				else
					local Callback = v8
					
					if Callback == nil then
						Callback = SignalsModule.createComputed(function(p3)
							-- upvalues: state (upval), NOSLOTNODES (upval), NOSLOTLISTSNODES (upval), Mapping (upval), SduiNodeChildrenModule (upval), config (upval), NOSLOTNODES1 (upval), NOSLOTLISTSNODES1 (upval)
							local StateResult = state(p3)
							local Nested = NOSLOTNODES
							local Lists = NOSLOTLISTSNODES
							
							if Mapping == nil then
								Nested, Lists = SduiNodeChildrenModule.passThroughChildren(config, StateResult, p3, NOSLOTNODES1, NOSLOTLISTSNODES1)
							end
							NOSLOTNODES1 = Nested
							NOSLOTLISTSNODES1 = Lists
							
							return {
								status = StateResult.status,
								props = StateResult.props,
								nested = Nested,
								lists = Lists,
								component = config.component(p3),
								slots = config.slots(p3),
								slotLists = config.slotLists(p3),
								viewProps = config.viewProps(p3)
							}
						end, SameView)
						v8 = Callback
					end
					return Callback(p2)
				end
			end,
			component = (if Mapping then function(p2)
				-- upvalues: v7 (ref), SignalsModule (upval), Callback (ref)
				local Callback1: (any) -> () = v7
				
				if Callback1 == nil then
					local Signal, Signal2 = SignalsModule.createSignal(false)
					v7 = Signal
					Callback = Signal2
					Signal(p2)
				else
					Callback1(p2)
				end
				return nil
			end else nil) or NoComponent,
			slots = NoSlots,
			slotLists = NoSlotLists,
			viewProps = NoViewProps
		}
		
		if Mapping then
			config.component, config.slots, config.slotLists, config.viewProps, config.estimatedListHeight = Mapping.own(p1, config, ready, nestedNode, listNode)
			
			if Callback ~= nil then
				Callback(true)
			end
		elseif GetResult ~= nil then
			local InputsResult1 = InputsFunction(false)
			local LocalAnalyticsData2 = InputsResult1.localAnalyticsData
			
			if LocalAnalyticsData2 and (InputsResult1.config ~= Config or LocalAnalyticsData2 ~= LocalAnalyticsData) then
				Config = InputsResult1.config
				LocalAnalyticsData = LocalAnalyticsData2
				InputsResult1.config.analyticsContext:setLocalAnalyticsData(LocalAnalyticsData2)
			end
			local Config1 = InputsResult1.config
			local NestedComponentConfigs = Config1.nestedComponentConfigs or NONESTED
			for nestedComponentConfig in NestedComponentConfigs do
				if OptionalChilds[nestedComponentConfig] == nil then
					local v10 = nil
					local v11 = nil
					local SduiContext1 = nil
					local DebugName = nil
					local Inherited = nil
					local v12 = nil
					OptionalChilds[nestedComponentConfig] = p1.createOptionalChild(Definition, function(p2)
						-- upvalues: state (copy), SduiNodeChildrenModule (upval), nestedComponentConfig (copy), v10 (ref), v11 (ref), SduiContext1 (ref), DebugName (ref), Inherited (ref), v12 (copy)
						local v13 = state(p2)
						local NestedConfigOfResult = SduiNodeChildrenModule.nestedConfigOf(v13, nestedComponentConfig)
						
						if NestedConfigOfResult == nil then
							return nil
						elseif v10 == nil or NestedConfigOfResult ~= v11 or v13.sduiContext ~= SduiContext1 or v13.debugName ~= DebugName or v13.inherited ~= Inherited then
							v11 = NestedConfigOfResult
							SduiContext1 = v13.sduiContext
							DebugName = v13.debugName
							Inherited = v13.inherited
							local NestedChildInputsResult = SduiNodeChildrenModule.nestedChildInputs(NestedConfigOfResult, v13.sduiContext, v13.debugName, nestedComponentConfig, v13.inherited, v12)
							v10 = NestedChildInputsResult
							
							return NestedChildInputsResult
						else
							return v10
						end
					end, if Computed == nil then StableInputsOptionsResult else ViewModelParentModule.stableInputsOptions(Computed))
				end
			end
			local NestedComponentConfigListPropSignalNames = Config1.nestedComponentConfigListPropSignalNames or EMPTYNAMES
			for nestedComponentConfigListPropSignalName in NestedComponentConfigListPropSignalNames do
				listNode(nestedComponentConfigListPropSignalName)
			end
		end
		SduiRendererNodesByHandle.get()[config] = config
		p1.defaultFocus({
			from = function(p2)
				-- upvalues: SduiNodeChildrenModule (upval), config (ref), Mapping (ref)
				return SduiNodeChildrenModule.defaultFocusTargets(config, Mapping ~= nil, p2 or false, Mapping ~= nil and Mapping.viewOnly == true)
			end,
			eligible = DeclaresFocusModule
		})
		
		return config
	end,
	key = function(p2)
		return p2.config.componentType
	end
}

return table.freeze({
	inputsMapping = SduiNodeMappingsModule.inputsMapping,
	viewMapping = SduiNodeMappingsModule.viewMapping,
	childNode = function(p2, p3, p4)
		-- upvalues: Definition (ref)
		return p2.createOptionalChild(Definition, p3, p4)
	end,
	node = function(p2)
		-- upvalues: SduiRendererNodesByHandle (copy)
		local GetResultEntry = SduiRendererNodesByHandle.get()[p2]
		assert(GetResultEntry ~= nil, "SduiRenderer.node: not an SDUI node")
		
		return GetResultEntry
	end,
	childNodes = function(p2, p3, p4)
		-- upvalues: Definition (ref)
		return p2.createChildren(p3, {
			identity = p4.identity,
			definition = Definition,
			inputs = p4.inputs,
			attached = p4.attached,
			attachedAt = p4.attachedAt,
			lazy = p4.lazy,
			contentWidth = p4.contentWidth,
			mounts = p4.mounts
		})
	end
})