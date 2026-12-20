local Parent = script:FindFirstAncestor("SduiRenderer").Parent
local SourceProbeModule = require(Parent.PageRuntime.sourceProbe)
local ViewModelParentModule = require(Parent.PageRuntime.viewModelParent)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local SduiNodeComparatorsModule = require(script.Parent.sduiNodeComparators)
local SduiNodeConstantsModule = require(script.Parent.sduiNodeConstants)
local NONAMES = SduiNodeConstantsModule.NO_NAMES
local NOSLOTNODES = SduiNodeConstantsModule.NO_SLOT_NODES
local NOSLOTLISTSNODES = SduiNodeConstantsModule.NO_SLOT_LISTS_NODES
local NoComponent = SduiNodeConstantsModule.noComponent
local NoSlots = SduiNodeConstantsModule.noSlots
local NoSlotLists = SduiNodeConstantsModule.noSlotLists
local NoViewProps = SduiNodeConstantsModule.noViewProps
local SameSlotNodesFunction = SduiNodeComparatorsModule.sameSlotNodes
local SameSlotListsFunction = SduiNodeComparatorsModule.sameSlotLists
local StableInputsOptionsResult = ViewModelParentModule.stableInputsOptions()
local Frozen = table.freeze({
	viewOnly = true,
	passThrough = true,
	own = function()
		-- upvalues: NoComponent (copy), NoSlots (copy), NoSlotLists (copy), NoViewProps (copy)
		return NoComponent, NoSlots, NoSlotLists, NoViewProps, nil
	end
})

local function IGNORE() end

local function v17(_)
	-- upvalues: IGNORE (copy)
	return IGNORE
end

local function _(p1)
	-- upvalues: SourceProbeModule (copy), SignalsModule (copy), TypedTutilsModule (copy)
	local v1 = nil
	local v2 = false
	local v3 = nil
	local v4 = 0
	local v5 = nil
	local v6 = 0
	local v7 = nil
	local v8 = 0
	local v9 = nil
	
	return function(p2)
		-- upvalues: v9 (ref), v2 (ref), v3 (ref), v4 (ref), v5 (ref), v6 (ref), v7 (ref), v8 (ref), SourceProbeModule (upval), v1 (ref), p1 (copy), SignalsModule (upval), TypedTutilsModule (upval)
		local Callback = v9
		
		if Callback ~= nil then
			return Callback(p2)
		end
		if v2 and (v3 == nil or v3() == v4) and (v5 == nil or v5() == v6) and (v7 == nil or v7() == v8) then
			SourceProbeModule.observe(v3, p2)
			SourceProbeModule.observe(v5, p2)
			SourceProbeModule.observe(v7, p2)
			
			if v3 == nil then
				SourceProbeModule.observe(SourceProbeModule.UNCHANGING, p2)
			end
			return v1
		else
			local TrackResult, TrackResult2, TrackResult3, TrackResult4, TrackResult5 = SourceProbeModule.track(p1, p2 or false)
			
			if TrackResult5 then
				local Computed = SignalsModule.createComputed(function(p3)
					-- upvalues: p1 (upval)
					return p1(p3)
				end, TypedTutilsModule.shallowEqual)
				v9 = Computed
				
				return Computed(p2)
			end
			v2 = true
			v3 = TrackResult2
			v5 = TrackResult3
			v7 = TrackResult4
			v4 = if TrackResult2 == nil then 0 else TrackResult2()
			v6 = if TrackResult3 == nil then 0 else TrackResult3()
			v8 = if TrackResult4 == nil then 0 else TrackResult4()
			
			if TrackResult == nil or v1 == nil or not TypedTutilsModule.shallowEqual(v1, TrackResult) then
				v1 = TrackResult
				
				return TrackResult
			else
				return v1
			end
		end
	end
end

local function createSlotChildren(Slots, ListSlots, Callback: (any) -> (), Callback1: (any) -> ())
	if Slots then
		for _, slot in Slots do
			Callback(slot)
		end
	end
	if ListSlots then
		for _, listSlot in ListSlots do
			Callback1(listSlot)
		end
	end
end

local function listPropSet(Lists, ListNodeProps)
	-- upvalues: NONAMES (copy)
	local t = {}
	local Lists1 = Lists or NONAMES
	for _, value in Lists1 do
		t[value] = true
	end
	local ListNodeProps1 = ListNodeProps or {}
	for i in ListNodeProps1 do
		t[i] = true
	end
	return t
end

local function slotGetters(p1, Slots, ListSlots, SlotNodesResult)
	-- upvalues: NoSlots (copy), NOSLOTNODES (copy), SameSlotNodesFunction (copy), NoSlotLists (copy), SignalsModule (copy), SameSlotListsFunction (copy), NOSLOTLISTSNODES (copy)
	local NoSlots1: (any) -> any = NoSlots
	
	if Slots ~= nil or SlotNodesResult ~= nil then
		local NOSLOTNODES1 = NOSLOTNODES
		
		NoSlots1 = function(p2)
			-- upvalues: Slots (copy), p1 (copy), SlotNodesResult (copy), SameSlotNodesFunction (upval), NOSLOTNODES1 (ref), NOSLOTNODES (upval)
			local P12 = p2 or false
			local NestedResults = {}
			
			if Slots then
				for i, slot in Slots do
					local NestedResult = p1.nested(slot, P12)
					
					if NestedResult then
						NestedResults[i] = NestedResult
					end
				end
			end
			if SlotNodesResult then
				for i1, value in SlotNodesResult do
					local v1 = value(P12)
					
					if v1 then
						NestedResults[i1] = v1
					end
				end
			end
			if SameSlotNodesFunction(NestedResults, NOSLOTNODES1) then
				return NOSLOTNODES1
			else
				NOSLOTNODES1 = if SameSlotNodesFunction(NestedResults, NOSLOTNODES) then NOSLOTNODES else NestedResults
				
				return NOSLOTNODES1
			end
		end
	end
	return NoSlots1, if ListSlots == nil then NoSlotLists else SignalsModule.createComputed(function(p3)
		-- upvalues: ListSlots (copy), p1 (copy), SameSlotListsFunction (upval), NOSLOTLISTSNODES (upval)
		local t = {}
		
		for i, listSlot in ListSlots do
			local ViewModels = {}
			local ListsResult = p1.lists(listSlot, p3)
			
			if ListsResult then
				for _, value in ListsResult do
					ViewModels[value.identity] = value.viewModel
				end
			end
			t[i] = ViewModels
		end
		return if SameSlotListsFunction(t, NOSLOTLISTSNODES) then NOSLOTLISTSNODES else t
	end, SameSlotListsFunction)
end

local function slotsOf(ListNodeProps)
	if ListNodeProps == nil or next(ListNodeProps) == nil then
		return nil
	end
	local Tbl = {}
	
	for i, listNodeProp in ListNodeProps do
		Tbl[listNodeProp] = i
	end
	return table.freeze(Tbl)
end

local function mappingTables(p4)
	-- upvalues: NONAMES (copy), slotsOf (copy)
	local List = {}
	local NodeProps = p4.nodeProps or {}
	for nodeProp in NodeProps do
		table.insert(List, nodeProp)
	end
	local ListNodeProps = p4.listNodeProps or {}
	for listNodeProp in ListNodeProps do
		table.insert(List, listNodeProp)
	end
	local ConfigProps = p4.configProps or NONAMES
	for _, configProp in ConfigProps do
		table.insert(List, configProp)
	end
	return {
		slots = slotsOf(p4.nodeProps),
		listSlots = slotsOf(p4.listNodeProps),
		dropped = List,
		nested = p4.nested or NONAMES,
		lists = p4.lists or NONAMES,
		inherited = p4.inherited,
		context = p4.context,
		configProps = p4.configProps or NONAMES
	}
end

local function renderedConfig(p5, p6, p7)
	local PropsResultEntry = p5.props(p6)[p7]
	
	return if PropsResultEntry == nil then p5.childConfigs(p6).nested[p7] else PropsResultEntry
end

local function mappingBase(Callback, Callback1)
	-- upvalues: renderedConfig (copy)
	return {
		inputs = function(p5, p6)
			-- upvalues: Callback (copy)
			return if Callback == nil then nil else Callback(p5, p6)
		end,
		configs = function(p5, p6)
			-- upvalues: Callback1 (copy), renderedConfig (upval)
			assert(Callback1 ~= nil, "SduiRenderer: configs are read only for a declaration with configProps")
			
			return Callback1(p5, p6, renderedConfig)
		end
	}
end

return table.freeze({
	inputsMapping = function(p5)
		-- upvalues: mappingTables (copy), mappingBase (copy), listPropSet (copy), v17 (copy), SourceProbeModule (copy), SignalsModule (copy), TypedTutilsModule (copy), StableInputsOptionsResult (copy), createSlotChildren (copy), slotGetters (copy), NoViewProps (copy)
		local MappingTablesResult = mappingTables(p5)
		local MappingBaseResult = mappingBase(p5.renderedInputs, p5.renderedConfigs)
		local ListPropSetResult = listPropSet(p5.lists, p5.listNodeProps)
		local EstimatedListHeightFunction = p5.estimatedListHeight
		
		return table.freeze({
			own = function(p6, p7, Callback2, Callback1: (any, any) -> (), Callback: (any, any) -> ())
				-- upvalues: p5 (copy), MappingBaseResult (copy), ListPropSetResult (copy), v17 (upval), SourceProbeModule (upval), SignalsModule (upval), TypedTutilsModule (upval), StableInputsOptionsResult (upval), createSlotChildren (upval), MappingTablesResult (copy), slotGetters (upval), EstimatedListHeightFunction (copy), NoViewProps (upval)
				local CreateResult = if p5.create then p5.create(p7, MappingBaseResult) else nil
				local NestedChildPropsResult = if p5.nestedChildProps then p5.nestedChildProps(p7) else nil
				
				if NestedChildPropsResult ~= nil then
					for i, value in NestedChildPropsResult do
						if ListPropSetResult[i] then
							Callback(i, value)
						else
							Callback1(i, value)
						end
					end
				end
				local Inputs = if CreateResult and CreateResult.inputs then CreateResult.inputs else p5.inputs
				
				local function componentInputs(p8)
					-- upvalues: Callback2 (copy), Inputs (copy), p7 (copy), v17 (upval), p5 (upval)
					if not Callback2(p8) then
						return nil
					elseif Inputs == nil then
						assert(p5.renderedInputs ~= nil, "SduiRenderer: a mapping with no owned inputs needs renderedInputs")
						
						return p5.renderedInputs(p7, p8 or v17)
					else
						return Inputs(p7, p8 or v17)
					end
				end
				
				local v2 = nil
				local v3 = false
				local v4 = nil
				local v5 = 0
				local v6 = nil
				local v7 = 0
				local v8 = nil
				local v9 = 0
				local v10 = nil
				local OptionalChild = p6.createOptionalChild(p5.component, function(p8)
					-- upvalues: v10 (ref), v3 (ref), v4 (ref), v5 (ref), v6 (ref), v7 (ref), v8 (ref), v9 (ref), SourceProbeModule (upval), v2 (ref), componentInputs (copy), SignalsModule (upval), TypedTutilsModule (upval)
					local Callback = v10
					
					if Callback ~= nil then
						return Callback(p8)
					end
					if v3 and (v4 == nil or v4() == v5) and (v6 == nil or v6() == v7) and (v8 == nil or v8() == v9) then
						SourceProbeModule.observe(v4, p8)
						SourceProbeModule.observe(v6, p8)
						SourceProbeModule.observe(v8, p8)
						
						if v4 == nil then
							SourceProbeModule.observe(SourceProbeModule.UNCHANGING, p8)
						end
						return v2
					else
						local TrackResult, TrackResult2, TrackResult3, TrackResult4, TrackResult5 = SourceProbeModule.track(componentInputs, p8 or false)
						
						if TrackResult5 then
							local Computed = SignalsModule.createComputed(function(p9)
								-- upvalues: componentInputs (upval)
								return componentInputs(p9)
							end, TypedTutilsModule.shallowEqual)
							v10 = Computed
							
							return Computed(p8)
						end
						v3 = true
						v4 = TrackResult2
						v6 = TrackResult3
						v8 = TrackResult4
						v5 = if TrackResult2 == nil then 0 else TrackResult2()
						v7 = if TrackResult3 == nil then 0 else TrackResult3()
						v9 = if TrackResult4 == nil then 0 else TrackResult4()
						
						if TrackResult == nil or v2 == nil or not TypedTutilsModule.shallowEqual(v2, TrackResult) then
							v2 = TrackResult
							
							return TrackResult
						else
							return v2
						end
					end
				end, StableInputsOptionsResult)
				createSlotChildren(MappingTablesResult.slots, MappingTablesResult.listSlots, Callback1, Callback)
				local SlotGettersResult, SlotGettersResult2 = slotGetters(p7, MappingTablesResult.slots, MappingTablesResult.listSlots, if CreateResult and CreateResult.slotNodes then CreateResult.slotNodes(p6, p7, OptionalChild) else nil)
				
				return OptionalChild, SlotGettersResult, SlotGettersResult2, NoViewProps, if EstimatedListHeightFunction == nil then nil else function(p8)
					-- upvalues: OptionalChild (copy), EstimatedListHeightFunction (copy)
					local OptionalChildResult = OptionalChild(p8)
					
					return if OptionalChildResult == nil then nil else EstimatedListHeightFunction(OptionalChildResult, p8)
				end
			end
		})
	end,
	viewMapping = function(p6)
		-- upvalues: mappingTables (copy), Frozen (copy), mappingBase (copy), createSlotChildren (copy), slotGetters (copy), v17 (copy), NoComponent (copy), SourceProbeModule (copy), SignalsModule (copy), TypedTutilsModule (copy)
		local MappingTablesResult = mappingTables(p6)
		local Inputs = p6.inputs
		local CreateFunction = p6.create
		local RenderedInputsFunction = p6.renderedInputs
		
		if Inputs == nil and p6.nested == nil and p6.lists == nil and p6.inherited == nil and p6.context == nil and p6.nodeProps == nil and p6.listNodeProps == nil and p6.configProps == nil and CreateFunction == nil then
			return Frozen
		else
			local MappingBaseResult = mappingBase(p6.renderedInputs, p6.renderedConfigs)
			
			return table.freeze({
				viewOnly = true,
				own = function(p7, p8, Callback3, p9, p10)
					-- upvalues: CreateFunction (copy), MappingBaseResult (copy), Inputs (copy), createSlotChildren (upval), MappingTablesResult (copy), slotGetters (upval), v17 (upval), RenderedInputsFunction (copy), NoComponent (upval), SourceProbeModule (upval), SignalsModule (upval), TypedTutilsModule (upval)
					local CreateResult = if CreateFunction then CreateFunction(p8, MappingBaseResult) else nil
					local Inputs1 = if CreateResult and CreateResult.inputs then CreateResult.inputs else Inputs
					createSlotChildren(MappingTablesResult.slots, MappingTablesResult.listSlots, p9, p10)
					local SlotGettersResult, SlotGettersResult2 = slotGetters(p8, MappingTablesResult.slots, MappingTablesResult.listSlots, if CreateResult and CreateResult.slotNodes then CreateResult.slotNodes(p7, p8) else nil)
					
					local function viewProps(p11)
						-- upvalues: Callback3 (copy), Inputs1 (copy), p8 (copy), v17 (upval), RenderedInputsFunction (upval)
						return if Callback3(p11) then if Inputs1 == nil then if RenderedInputsFunction == nil then nil else RenderedInputsFunction(p8, p11 or v17) else Inputs1(p8, p11 or v17) else nil
					end
					
					local v2 = nil
					local v3 = false
					local Callback = nil
					local v4 = 0
					local Callback1 = nil
					local v5 = 0
					local Callback2 = nil
					local v6 = 0
					local v7 = nil
					
					return NoComponent, SlotGettersResult, SlotGettersResult2, function(p11)
						-- upvalues: v7 (ref), v3 (ref), Callback (ref), v4 (ref), Callback1 (ref), v5 (ref), Callback2 (ref), v6 (ref), SourceProbeModule (upval), v2 (ref), viewProps (copy), SignalsModule (upval), TypedTutilsModule (upval)
						local Callback = v7
						
						if Callback ~= nil then
							return Callback(p11)
						end
						if v3 and (Callback == nil or Callback() == v4) and (Callback1 == nil or Callback1() == v5) and (Callback2 == nil or Callback2() == v6) then
							SourceProbeModule.observe(Callback, p11)
							SourceProbeModule.observe(Callback1, p11)
							SourceProbeModule.observe(Callback2, p11)
							
							if Callback == nil then
								SourceProbeModule.observe(SourceProbeModule.UNCHANGING, p11)
							end
							return v2
						else
							local TrackResult, TrackResult2, TrackResult3, TrackResult4, TrackResult5 = SourceProbeModule.track(viewProps, p11 or false)
							
							if TrackResult5 then
								local Computed = SignalsModule.createComputed(function(p12)
									-- upvalues: viewProps (upval)
									return viewProps(p12)
								end, TypedTutilsModule.shallowEqual)
								v7 = Computed
								
								return Computed(p11)
							end
							v3 = true
							Callback = TrackResult2
							Callback1 = TrackResult3
							Callback2 = TrackResult4
							v4 = if TrackResult2 == nil then 0 else TrackResult2()
							v5 = if TrackResult3 == nil then 0 else TrackResult3()
							v6 = if TrackResult4 == nil then 0 else TrackResult4()
							
							if TrackResult == nil or v2 == nil or not TypedTutilsModule.shallowEqual(v2, TrackResult) then
								v2 = TrackResult
								
								return TrackResult
							else
								return v2
							end
						end
					end, nil
				end
			})
		end
	end
})