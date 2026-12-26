-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local ReactiveModule = require(RecycledInlineLayout.Utils.Reactive)
local _ = require(RecycledInlineLayout.Types)
local Meta = setmetatable({}, { __mode = "k" })

local function styleNames(Definition)
	-- upvalues: Meta (copy)
	local Entry = Meta[Definition]
	
	if Entry == nil then
		Entry = {}
		
		for i, Prop in Definition.props do
			if Prop.layout == "none" and Prop.delivery == "binding" then
				table.insert(Entry, i)
			end
		end
		table.sort(Entry)
		Meta[Definition] = Entry
	end
	return Entry
end

local function runKind(p1)
	-- upvalues: styleNames (copy), ReactiveModule (copy)
	local v1 = nil
	
	for _, Value in styleNames(p1.leaf.definition) do
		local KindOfResult = ReactiveModule.kindOf(p1.props[Value])
		
		if KindOfResult ~= nil then
			if v1 ~= nil and v1 ~= KindOfResult then
				return false
			end
			v1 = KindOfResult
		end
	end
	return v1
end

local function canJoin(p2, p3, Merge, LabelKeyResult, p4)
	-- upvalues: runKind (copy)
	if p3.leaf.definition ~= p2.leaf.definition or p3.props.testId ~= nil or not Merge.canMerge(p3.props) then
		return false, p4
	elseif Merge.labelKey(p3.props) ~= LabelKeyResult then
		return false, p4
	else
		local RunKindResult = runKind(p3)
		
		if RunKindResult == false then
			return false, p4
		elseif p4 ~= nil and RunKindResult ~= nil and RunKindResult ~= p4 then
			return false, p4
		else
			local Enabled = true
			
			if p4 == nil then
				return Enabled, RunKindResult
			else
				return Enabled, p4
			end
		end
	end
end

local function allShare(Entry, SharedOnly): boolean
	-- upvalues: ReactiveModule (copy)
	local Props = Entry[1].leaf.definition.props
	
	for _, Value in SharedOnly do
		local Property = Entry[1].props[Value]
		
		for i = 2, #Entry do
			local Property1 = Entry[i].props[Value]
			
			if ReactiveModule.kindOf(Property) == nil and ReactiveModule.kindOf(Property1) == nil then
				if not Props[Value].equals(Property, Property1) then
					return false
				end
			elseif not rawequal(Property, Property1) then
				return false
			end
		end
	end
	return true
end

local function snapshot(Tbl, List) --[[ Line: 105 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ReactiveModule (copy)
	local Copy = table.clone(Tbl)
	
	for _, Value in List do
		Copy[Value] = ReactiveModule.peek(Copy[Value])
	end
	return Copy
end

local function combine(Entry, Merge, p2, p3)
	-- upvalues: styleNames (copy), ReactiveModule (copy), allShare (copy), snapshot (copy)
	local Entry1 = Entry[1]
	local StyleNamesResult = styleNames(Entry1.leaf.definition)
	local Buffer = table.create(#Entry)
	local NewX = 0
	local Y = 0
	
	for i, Value in Entry do
		Buffer[i] = snapshot(Value.props, StyleNamesResult)
		NewX += Value.size.X
		Y = math.max(Y, Value.size.Y)
	end
	local BaseResult = Merge.base(Buffer)
	local SharedOnly = Merge.sharedOnly
	local T = {}
	
	if SharedOnly ~= nil then
		local AllShareResult = allShare(Entry, SharedOnly)
		
		for _, Value in SharedOnly do
			if AllShareResult then
				T[Value] = true
			else
				BaseResult[Value] = nil
			end
		end
	end
	local Copy = table.clone(BaseResult)
	local T1 = {}
	local Properties = {}
	local Flag = nil
	
	for _, Value in StyleNamesResult do
		local Property = Entry1.props[Value]
		Flag = true
		
		for i = 2, #Entry do
			if rawequal(Entry[i].props[Value], Property) then
				continue
			end
			Flag = false
			break
		end
		if T[Value] then
			Flag = true
		elseif SharedOnly ~= nil and table.find(SharedOnly, Value) ~= nil then
			Flag = false
		end
		if not Flag or ReactiveModule.kindOf(Property) ~= nil and Merge.label.props[Value] == nil then
			for i, Value1 in Entry do
				local Property1 = Value1.props[Value]
				
				if ReactiveModule.kindOf(Property1) ~= nil then
					T1[i] = T1[i] or {}
					T1[i][Value] = true
					Properties[`{i}.{Value}`] = Property1
				end
			end
		elseif ReactiveModule.kindOf(Property) ~= nil then
			Copy[Value] = Property
		end
	end
	local function build(p4): string
		-- upvalues: Entry (copy), Buffer (copy), T1 (copy), Merge (copy), BaseResult (copy)
		local Buffer1 = table.create(#Entry)
		
		for i, Value in Buffer do
			local v2 = Value
			
			if p4 ~= nil and T1[i] ~= nil then
				v2 = table.clone(Value)
				
				for i1 in T1[i] do
					v2[i1] = p4[`{i}.{i1}`]
				end
			end
			Buffer1[i] = Merge.markup(v2, BaseResult)
		end
		return table.concat(Buffer1)
	end
	
	local Copy1 = table.clone(BaseResult)
	local Buffer1 = table.create(#Entry)
	
	for i, Value in Buffer do
		Buffer1[i] = Merge.markup(Value, BaseResult)
	end
	Copy1.Markup = table.concat(Buffer1)
	local MeasureResult = Merge.label.measure(Copy1, p2)
	Copy.Markup = if next(Properties) == nil then Copy1.Markup else ReactiveModule.combine(p3, Properties, build)
	
	return {
		leaf = {
			type = "Leaf",
			key = `{Entry1.leaf.key}~merged`,
			definition = Merge.label,
			props = Copy,
			spans = {}
		},
		props = Copy,
		size = Vector2.new(math.max(NewX, MeasureResult.X), Y),
		index = Entry1.index,
		members = Entry,
		membersWidth = NewX
	}
end

return function(p5, p6)
	-- upvalues: runKind (copy), canJoin (copy), combine (copy)
	local List = {}
	local A = 1
	while A <= #p5 do
		local v3 = p5[A]
		local Merge = v3.leaf.definition.merge
		local B: number = A
		local v4 = nil
		local RunKindResult = Merge ~= nil and runKind(v3)
		
		if Merge ~= nil and RunKindResult ~= false and v3.props.testId == nil and Merge.canMerge(v3.props) then
			v4 = RunKindResult
			local LabelKeyResult = Merge.labelKey(v3.props)
			while B < #p5 do
				local CanJoin, CanJoin2 = canJoin(v3, p5[B + 1], Merge, LabelKeyResult, v4)
				
				if not CanJoin then break end
				v4 = CanJoin2
				B += 1
			end
		end
		if A < B then
			table.insert(List, (combine(table.move(p5, A, B, 1, {}), Merge, p6, v4)))
		else
			table.insert(List, v3)
		end
		A = B + 1
	end
	return List
end