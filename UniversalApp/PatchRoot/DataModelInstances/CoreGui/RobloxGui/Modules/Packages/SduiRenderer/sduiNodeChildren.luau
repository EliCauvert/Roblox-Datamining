local SduiNodeComparatorsModule = require(script.Parent.sduiNodeComparators)
local SduiNodeConstantsModule = require(script.Parent.sduiNodeConstants)
local SduiRendererLayoutOrders = require(script:FindFirstAncestor("SduiRenderer").Parent.Host.HostScope).declare("SduiRenderer.layoutOrders", function()
	return {}
end)

local function _(LayoutOrder)
	-- upvalues: SduiRendererLayoutOrders (copy)
	local GetResult = SduiRendererLayoutOrders.get()
	local GetResultEntry = GetResult[LayoutOrder]
	
	if GetResultEntry == nil then
		local config = { layoutOrder = LayoutOrder }
		table.freeze(config)
		GetResult[LayoutOrder] = config
		
		return config
	else
		return GetResultEntry
	end
end

local _ = function(Text: string): number
	return tonumber(string.match(Text, "_(%d+)_[^_]*$")) or 0
end

return table.freeze({
	identityOf = function(p1)
		return p1.identity
	end,
	inputsOf = function(p1)
		return p1.inputs
	end,
	nestedConfigOf = function(p1, p2)
		return if p1.status == "ready" then p1.childConfigs.nested[p2] else nil
	end,
	nestedChildInputs = function(Config, SduiContext, p1, p2, Inherited, ExtraLocalPropSignals)
		return {
			config = Config,
			sduiContext = SduiContext,
			debugName = `{p1}.{p2}`,
			inherited = Inherited,
			extraLocalPropSignals = ExtraLocalPropSignals
		}
	end,
	listConfigsOf = function(p1, p2)
		return if p1.status == "ready" then p1.childConfigs.lists[p2] else nil
	end,
	listEntries = function(List, p1, SduiContext, Inherited, p2, ExtraLocalPropSignals)
		-- upvalues: SduiRendererLayoutOrders (copy)
		local List1 = {}
		
		for LayoutOrder, Config in List do
			local config = { identity = `{p1}_{LayoutOrder}_{Config.componentType}` }
			local Inputs = { config = Config, sduiContext = SduiContext }
			local GetResult = SduiRendererLayoutOrders.get()
			local GetResultEntry = GetResult[LayoutOrder]
			local ExtraLocalProps = nil
			
			if GetResultEntry == nil then
				local config1 = { layoutOrder = LayoutOrder }
				table.freeze(config1)
				GetResult[LayoutOrder] = config1
				ExtraLocalProps = config1
			else
				ExtraLocalProps = GetResultEntry
			end
			Inputs.extraLocalProps = ExtraLocalProps
			Inputs.extraLocalPropSignals = ExtraLocalPropSignals
			Inputs.debugName = `{p2}.{p1}[{LayoutOrder}]`
			Inputs.inherited = Inherited
			config.inputs = Inputs
			table.insert(List1, config)
		end
		return List1
	end,
	passThroughChildren = function(p3, p4, p5, p6, p7)
		-- upvalues: SduiNodeConstantsModule (copy), SduiNodeComparatorsModule (copy)
		if p4.status ~= "ready" or p4.childConfigs == SduiNodeConstantsModule.NO_CHILD_CONFIGS then
			return SduiNodeConstantsModule.NO_SLOT_NODES, SduiNodeConstantsModule.NO_SLOT_LISTS_NODES
		end
		local NestedResults = {}
		local t = {}
		
		for _, nestedProp in p4.childConfigs.nestedProps do
			local NestedResult = p3.nested(nestedProp, p5)
			
			if NestedResult then
				NestedResults[nestedProp] = NestedResult
			end
		end
		for _, listProp in p4.childConfigs.listProps do
			local ViewModels = {}
			local ListsResult = p3.lists(listProp, p5) or {}
			for _, value in ListsResult do
				ViewModels[value.identity] = value.viewModel
			end
			t[listProp] = ViewModels
		end
		local NestedResults1 = if SduiNodeComparatorsModule.sameSlotNodes(p6, NestedResults) then p6 else NestedResults
		
		if SduiNodeComparatorsModule.sameSlotLists(p7, t) then
			return NestedResults1, p7
		else
			return NestedResults1, t
		end
	end,
	defaultFocusTargets = function(p8, p9, p10, p11)
		local List = {}
		
		if p9 and p11 then
			local SlotsResult = p8.slots(p10)
			local List1 = {}
			
			for i in SlotsResult do
				table.insert(List1, i)
			end
			table.sort(List1)
			
			for _, value in List1 do
				table.insert(List, { viewModel = SlotsResult[value] })
			end
			local SlotListsResult = p8.slotLists(p10)
			local List2 = {}
			
			for i1 in SlotListsResult do
				table.insert(List2, i1)
			end
			table.sort(List2)
			
			for _, value1 in List2 do
				local List3 = {}
				
				for i2 in SlotListsResult[value1] do
					table.insert(List3, i2)
				end
				table.sort(List3, function(Text: string, Text1: string): boolean
					local Number: number = tonumber(string.match(Text, "_(%d+)_[^_]*$")) or 0
					local Number1: number = tonumber(string.match(Text1, "_(%d+)_[^_]*$")) or 0
					
					return if Number == Number1 then Text < Text1 else Number < Number1
				end)
				
				for _, value2 in List3 do
					table.insert(List, { viewModel = SlotListsResult[value1][value2] })
				end
			end
			return List
		elseif p9 then
			local ComponentResult = p8.component(p10)
			
			if ComponentResult ~= nil then
				table.insert(List, { viewModel = ComponentResult })
			end
			return List
		else
			for _, value3 in p8.nestedProps(p10) do
				local NestedResult = p8.nested(value3, p10)
				
				if NestedResult ~= nil then
					table.insert(List, { viewModel = NestedResult })
				end
			end
			for _, value4 in p8.listProps(p10) do
				local ListsResult = p8.lists(value4, p10) or {}
				for _, value5 in ListsResult do
					table.insert(List, { viewModel = value5.viewModel })
				end
			end
			return List
		end
	end
})