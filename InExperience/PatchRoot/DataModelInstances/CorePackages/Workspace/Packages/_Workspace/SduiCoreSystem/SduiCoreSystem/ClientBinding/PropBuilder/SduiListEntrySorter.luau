-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local _ = require(SduiCoreSystem.Parent.Signals)
local BuildDataBindingSourcesForTemplateModule = require(SduiCoreSystem.ClientBinding.buildDataBindingSourcesForTemplate)
local _ = require(SduiCoreSystem.SduiBuilderTypes)
local SduiClientBindingTypesModule = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local SduiClientBindingBuilderModule = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder)
local _ = require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryNormalizer)
local PropResultCategory = SduiClientBindingTypesModule.PropResultCategory
local T = {}

local function resolvePropToValue(p1, p2, p3, p4, p5, p6) --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SduiClientBindingBuilderModule (copy), PropResultCategory (copy)
	if p1 == nil or p1.kind == nil then
		return nil
	end
	local Prop, Prop2 = SduiClientBindingBuilderModule.buildProp(p1, p2, p3, p4, p5)
	
	if Prop2 == PropResultCategory.PropSignal and Prop ~= nil then
		local PropResult = Prop(p6)
		
		return PropResult and PropResult.data
	else
		return Prop
	end
end

local function resolveOrderedIdentifiers(p1, p2, p3, p4, p5, p6)
	-- upvalues: SduiClientBindingBuilderModule (copy), PropResultCategory (copy)
	if p1 == nil or p1.kind == nil then
		return nil
	end
	local Prop, Prop2 = SduiClientBindingBuilderModule.buildProp(p1, p3, p4, p5, p6)
	local Prop1 = nil
	
	if Prop2 == PropResultCategory.PropSignal and Prop ~= nil then
		local PropResult = Prop(p2)
		Prop1 = PropResult
		
		if Prop1 then
			return PropResult.data
		end
	else
		Prop1 = Prop
	end
	return Prop1
end

local function resolveItemSortRank(SortRankProp, Item, Template, p1, p2, p3)
	-- upvalues: T (copy), BuildDataBindingSourcesForTemplateModule (copy), resolvePropToValue (copy)
	if SortRankProp == nil or SortRankProp.kind == nil then
		return nil
	else
		local Kind = Template and Template.kind
		local Value = Kind and Kind.value
		local Data = Value and (Value.shared and Value.shared.data)
		local Item1 = if typeof(Item) == "table" then Item else T
		local DataBindingSourcesForTemplateModule = BuildDataBindingSourcesForTemplateModule(Item1, Data or T)
		local Success, Result = pcall(resolvePropToValue, SortRankProp, function()
			-- upvalues: DataBindingSourcesForTemplateModule (copy)
			return DataBindingSourcesForTemplateModule
		end, function()
			-- upvalues: Item1 (copy)
			return Item1
		end, p1, p2, p3)
		
		return if Success then tonumber(Result) else nil
	end
end

local function compareEntryRank(A, B): boolean
	return if A.rank == B.rank then A.originalIndex < B.originalIndex else A.rank ~= nil and (B.rank == nil or A.rank < B.rank)
end

return {
	applyOrder = function(List, p1, p2, p3, p4, p5, p6)
		-- upvalues: SduiClientBindingBuilderModule (copy), PropResultCategory (copy), resolveItemSortRank (copy), compareEntryRank (copy), resolvePropToValue (copy)
		local ResolvePropToValueResult = resolvePropToValue(p1, p3, p4, p5, p6, p2)
		if ResolvePropToValueResult then
			local T = {}
			
			for _, Value in List do
				if Value.identifier then
					T[Value.identifier] = Value
				end
			end
			local List1 = {}
			
			for _, Value in ResolvePropToValueResult do
				if T[Value] then
					table.insert(List1, T[Value])
				end
			end
			List = List1
		end
		local Flag = false
		
		for i, Value in List do
			if Value.sortRankProp ~= nil then
				Flag = true
				break
			end
		end
		if not Flag then
			return List
		end
		local T = {}
		
		for i, Value1 in List do
			if Value1.template then
				T[i] = resolveItemSortRank(Value1.sortRankProp, Value1.item, Value1.template, p5, p6, p2)
			end
		end
		local List2 = {}
		
		for OriginalIndex, Entry in List do
			table.insert(List2, {
				entry = Entry,
				rank = T[OriginalIndex],
				originalIndex = OriginalIndex
			})
		end
		table.sort(List2, compareEntryRank)
		local List3 = {}
		
		for _, Value2 in List2 do
			table.insert(List3, Value2.entry)
		end
		return List3
	end
}