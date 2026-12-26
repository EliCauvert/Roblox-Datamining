-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.4ms ]]

local Module = {
	type = function(ValueType)
		return function(p1)
			-- upvalues: ValueType (copy)
			local ValueType1 = type(p1)
			
			if ValueType1 == ValueType then
				return true
			else
				return false, string.format("%s expected, got %s", ValueType, ValueType1)
			end
		end
	end,
	typeof = function(ValueType)
		return function(p1)
			-- upvalues: ValueType (copy)
			local ValueType1 = typeof(p1)
			
			if ValueType1 == ValueType then
				return true
			else
				return false, string.format("%s expected, got %s", ValueType, ValueType1)
			end
		end
	end,
	any = function(p1)
		if p1 == nil then
			return false, "any expected, got nil"
		else
			return true
		end
	end
}
Module.boolean = Module.typeof("boolean")
Module.thread = Module.typeof("thread")
Module.callback = Module.typeof("function")
Module["function"] = Module.callback
Module.none = Module.typeof("nil")
Module["nil"] = Module.none
Module.string = Module.typeof("string")
Module.table = Module.typeof("table")
Module.userdata = Module.type("userdata")

function Module.number(p1)
	local ValueType = typeof(p1)
	
	if ValueType ~= "number" then
		return false, string.format("number expected, got %s", ValueType)
	elseif p1 == p1 then
		return true
	else
		return false, "unexpected NaN value"
	end
end

function Module.nan(p1)
	local ValueType = typeof(p1)
	
	if ValueType ~= "number" then
		return false, string.format("number expected, got %s", ValueType)
	elseif p1 == p1 then
		return false, "unexpected non-NaN value"
	else
		return true
	end
end

Module.Axes = Module.typeof("Axes")
Module.BrickColor = Module.typeof("BrickColor")
Module.CatalogSearchParams = Module.typeof("CatalogSearchParams")
Module.CFrame = Module.typeof("CFrame")
Module.Color3 = Module.typeof("Color3")
Module.ColorSequence = Module.typeof("ColorSequence")
Module.ColorSequenceKeypoint = Module.typeof("ColorSequenceKeypoint")
Module.DateTime = Module.typeof("DateTime")
Module.DockWidgetPluginGuiInfo = Module.typeof("DockWidgetPluginGuiInfo")
Module.Enum = Module.typeof("Enum")
Module.EnumItem = Module.typeof("EnumItem")
Module.Enums = Module.typeof("Enums")
Module.Faces = Module.typeof("Faces")
Module.Instance = Module.typeof("Instance")
Module.NumberRange = Module.typeof("NumberRange")
Module.NumberSequence = Module.typeof("NumberSequence")
Module.NumberSequenceKeypoint = Module.typeof("NumberSequenceKeypoint")
Module.PathWaypoint = Module.typeof("PathWaypoint")
Module.PhysicalProperties = Module.typeof("PhysicalProperties")
Module.Random = Module.typeof("Random")
Module.Ray = Module.typeof("Ray")
Module.RaycastParams = Module.typeof("RaycastParams")
Module.RaycastResult = Module.typeof("RaycastResult")
Module.RBXScriptConnection = Module.typeof("RBXScriptConnection")
Module.RBXScriptSignal = Module.typeof("RBXScriptSignal")
Module.Rect = Module.typeof("Rect")
Module.Region3 = Module.typeof("Region3")
Module.Region3int16 = Module.typeof("Region3int16")
Module.TweenInfo = Module.typeof("TweenInfo")
Module.UDim = Module.typeof("UDim")
Module.UDim2 = Module.typeof("UDim2")
Module.Vector2 = Module.typeof("Vector2")
Module.Vector2int16 = Module.typeof("Vector2int16")
Module.Vector3 = Module.typeof("Vector3")
Module.Vector3int16 = Module.typeof("Vector3int16")

function Module.literal(...)
	-- upvalues: Module (copy)
	local Selected = select("#", ...)
	
	if Selected == 1 then
		local v1 = (...)
		
		return function(p1)
			-- upvalues: v1 (copy)
			if p1 == v1 then
				return true
			else
				return false, string.format("expected %s, got %s", tostring(v1), (tostring(p1)))
			end
		end
	end
	local LiteralResults = {}
	
	for i = 1, Selected do
		LiteralResults[i] = Module.literal((select(i, ...)))
	end
	return Module.union(table.unpack(LiteralResults, 1, Selected))
end

Module.exactly = Module.literal

function Module.keyOf(List)
	-- upvalues: Module (copy)
	local T = {}
	local Index = 0
	
	for i in pairs(List) do
		Index += 1
		T[Index] = i
	end
	return Module.literal(table.unpack(T, 1, Index))
end

function Module.valueOf(List)
	-- upvalues: Module (copy)
	local T = {}
	local Index = 0
	
	for _, Value in pairs(List) do
		Index += 1
		T[Index] = Value
	end
	return Module.literal(table.unpack(T, 1, Index))
end

function Module.integer(A: number)
	-- upvalues: Module (copy)
	local NumberResult, NumberResult2 = Module.number(A)
	
	if not NumberResult then
		return false, NumberResult2 or ""
	elseif A % 1 == 0 then
		return true
	else
		return false, string.format("integer expected, got %s", A)
	end
end

function Module.numberMin(p1)
	-- upvalues: Module (copy)
	return function(p2)
		-- upvalues: Module (upval), p1 (copy)
		local NumberResult, NumberResult2 = Module.number(p2)
		
		if not NumberResult then
			return false, NumberResult2 or ""
		elseif p1 <= p2 then
			return true
		else
			return false, string.format("number >= %s expected, got %s", p1, p2)
		end
	end
end

function Module.numberMax(p1)
	-- upvalues: Module (copy)
	return function(p2)
		-- upvalues: Module (upval), p1 (copy)
		local NumberResult, NumberResult2 = Module.number(p2)
		
		if not NumberResult then
			return false, NumberResult2
		elseif p2 <= p1 then
			return true
		else
			return false, string.format("number <= %s expected, got %s", p1, p2)
		end
	end
end

function Module.numberMinExclusive(p1)
	-- upvalues: Module (copy)
	return function(p2)
		-- upvalues: Module (upval), p1 (copy)
		local NumberResult, NumberResult2 = Module.number(p2)
		
		if not NumberResult then
			return false, NumberResult2 or ""
		elseif p1 < p2 then
			return true
		else
			return false, string.format("number > %s expected, got %s", p1, p2)
		end
	end
end

function Module.numberMaxExclusive(p1)
	-- upvalues: Module (copy)
	return function(p2)
		-- upvalues: Module (upval), p1 (copy)
		local NumberResult, NumberResult2 = Module.number(p2)
		
		if not NumberResult then
			return false, NumberResult2 or ""
		elseif p2 < p1 then
			return true
		else
			return false, string.format("number < %s expected, got %s", p1, p2)
		end
	end
end

Module.numberPositive = Module.numberMinExclusive(0)
Module.numberNegative = Module.numberMaxExclusive(0)

function Module.numberConstrained(p1, p2)
	-- upvalues: Module (copy)
	assert(Module.number(p1))
	assert(Module.number(p2))
	local NumberMinResult = Module.numberMin(p1)
	local NumberMaxResult = Module.numberMax(p2)
	
	return function(p3)
		-- upvalues: NumberMinResult (copy), NumberMaxResult (copy)
		local NumberMinResultResult, NumberMinResultResult2 = NumberMinResult(p3)
		
		if not NumberMinResultResult then
			return false, NumberMinResultResult2 or ""
		end
		local NumberMaxResultResult, NumberMaxResultResult2 = NumberMaxResult(p3)
		
		if NumberMaxResultResult then
			return true
		else
			return false, NumberMaxResultResult2 or ""
		end
	end
end

function Module.numberConstrainedExclusive(p1, p2)
	-- upvalues: Module (copy)
	assert(Module.number(p1))
	assert(Module.number(p2))
	local NumberMinExclusiveResult = Module.numberMinExclusive(p1)
	local NumberMaxExclusiveResult = Module.numberMaxExclusive(p2)
	
	return function(p3)
		-- upvalues: NumberMinExclusiveResult (copy), NumberMaxExclusiveResult (copy)
		local NumberMinExclusiveResultResult, NumberMinExclusiveResultResult2 = NumberMinExclusiveResult(p3)
		
		if not NumberMinExclusiveResultResult then
			return false, NumberMinExclusiveResultResult2 or ""
		end
		local NumberMaxExclusiveResultResult, NumberMaxExclusiveResultResult2 = NumberMaxExclusiveResult(p3)
		
		if NumberMaxExclusiveResultResult then
			return true
		else
			return false, NumberMaxExclusiveResultResult2 or ""
		end
	end
end

function Module.match(Pattern)
	-- upvalues: Module (copy)
	assert(Module.string(Pattern))
	
	return function(Text: string)
		-- upvalues: Module (upval), Pattern (copy)
		local v2, v3 = Module.string(Text)
		
		if not v2 then
			return false, v3
		elseif string.match(Text, Pattern) == nil then
			return false, string.format("%q failed to match pattern %q", Text, Pattern)
		else
			return true
		end
	end
end

function Module.optional(Callback)
	-- upvalues: Module (copy)
	assert(Module.callback(Callback))
	
	return function(p1)
		-- upvalues: Callback (copy)
		if p1 == nil then
			return true
		end
		local CallbackResult, CallbackResult2 = Callback(p1)
		
		if CallbackResult then
			return true
		else
			return false, string.format("(optional) %s", CallbackResult2 or "")
		end
	end
end

function Module.tuple(...)
	local List = { ... }
	
	return function(...)
		-- upvalues: List (copy)
		local List1 = { ... }
		local v2 = nil
		
		for i, Value in ipairs(List) do
			local v3
			v3, v45 = Value(List1[i])
			
			if v3 == false then
				return false, string.format("Bad tuple index #%s:\n\t%s", i, v2 or "")
			end
		end
		return true
	end
end

function Module.keys(Callback)
	-- upvalues: Module (copy)
	assert(Module.callback(Callback))
	
	return function(List)
		-- upvalues: Module (upval), Callback (copy)
		local v2, v3 = Module.table(List)
		
		if v2 == false then
			return false, v3 or ""
		end
		local CallbackResult2 = nil
		for i in pairs(List) do
			local CallbackResult
			CallbackResult, CallbackResult2 = Callback(i)
			
			if CallbackResult == false then
				return false, string.format("bad key %s:\n\t%s", tostring(i), CallbackResult2 or "")
			end
		end
		return true
	end
end

function Module.values(Callback)
	-- upvalues: Module (copy)
	assert(Module.callback(Callback))
	
	return function(List)
		-- upvalues: Module (upval), Callback (copy)
		local v2, v3 = Module.table(List)
		
		if v2 == false then
			return false, v3 or ""
		end
		local CallbackResult2 = nil
		for i, Value in pairs(List) do
			local CallbackResult
			CallbackResult, CallbackResult2 = Callback(Value)
			
			if CallbackResult == false then
				return false, string.format("bad value for key %s:\n\t%s", tostring(i), CallbackResult2 or "")
			end
		end
		return true
	end
end

function Module.map(Any, Callback)
	-- upvalues: Module (copy)
	assert(Module.callback(Any))
	assert(Module.callback(Callback))
	local KeysResult = Module.keys(Any)
	local ValuesResult = Module.values(Callback)
	
	return function(p1)
		-- upvalues: KeysResult (copy), ValuesResult (copy)
		local KeysResultResult, KeysResultResult2 = KeysResult(p1)
		
		if not KeysResultResult then
			return false, KeysResultResult2 or ""
		end
		local ValuesResultResult, ValuesResultResult2 = ValuesResult(p1)
		
		if ValuesResultResult then
			return true
		else
			return false, ValuesResultResult2 or ""
		end
	end
end

function Module.set(p1)
	-- upvalues: Module (copy)
	return Module.map(p1, Module.literal(true))
end

local KeysResult = Module.keys(Module.integer)

function Module.array(Callback)
	-- upvalues: Module (copy), KeysResult (copy)
	assert(Module.callback(Callback))
	local ValuesResult = Module.values(Callback)
	
	return function(List)
		-- upvalues: KeysResult (upval), ValuesResult (copy)
		local KeysResultResult, KeysResultResult2 = KeysResult(List)
		
		if KeysResultResult == false then
			return false, string.format("[array] %s", KeysResultResult2 or "")
		end
		local Count = 0
		
		for i in ipairs(List) do
			Count += 1
		end
		for i in pairs(List) do
			if i < 1 or Count < i then
				return false, string.format("[array] key %s must be sequential", (tostring(i)))
			end
		end
		local ValuesResultResult, ValuesResultResult2 = ValuesResult(List)
		
		if ValuesResultResult then
			return true
		else
			return false, string.format("[array] %s", ValuesResultResult2 or "")
		end
	end
end

function Module.strictArray(...)
	-- upvalues: Module (copy), KeysResult (copy)
	local List = { ... }
	assert(Module.array(Module.callback)(List))
	
	return function(p1)
		-- upvalues: KeysResult (upval), List (copy)
		local KeysResultResult, KeysResultResult2 = KeysResult(p1)
		
		if KeysResultResult == false then
			return false, string.format("[strictArray] %s", KeysResultResult2 or "")
		end
		if #List < #p1 then
			return false, string.format("[strictArray] Array size exceeds limit of %d", #List)
		end
		local v2 = nil
		for i, Value in pairs(List) do
			local v3
			v3, v70 = Value(p1[i])
			
			if not v3 then
				return false, string.format("[strictArray] Array index #%d - %s", i, v2)
			end
		end
		return true
	end
end

local ArrayResult = Module.array(Module.callback)

function Module.union(...)
	-- upvalues: ArrayResult (copy)
	local List = { ... }
	assert(ArrayResult(List))
	
	return function(p1)
		-- upvalues: List (copy)
		for _, Value in ipairs(List) do
			if Value(p1) then
				return true
			end
		end
		return false, "bad type for union"
	end
end

Module.some = Module.union

function Module.intersection(...)
	-- upvalues: ArrayResult (copy)
	local List = { ... }
	assert(ArrayResult(List))
	
	return function(p1)
		-- upvalues: List (copy)
		local v2 = nil
		for _, Value in ipairs(List) do
			local v3
			v3, v74 = Value(p1)
			
			if not v3 then
				return false, v2 or ""
			end
		end
		return true
	end
end

Module.every = Module.intersection
local MapResult = Module.map(Module.any, Module.callback)

function Module.interface(p1)
	-- upvalues: MapResult (copy), Module (copy)
	assert(MapResult(p1))
	
	return function(p2)
		-- upvalues: Module (upval), p1 (copy)
		local v2, v3 = Module.table(p2)
		
		if v2 == false then
			return false, v3 or ""
		end
		local v4 = nil
		for i, Value in pairs(p1) do
			local v5
			v5, v78 = Value(p2[i])
			
			if v5 == false then
				return false, string.format("[interface] bad value for %s:\n\t%s", tostring(i), v4 or "")
			end
		end
		return true
	end
end

function Module.strictInterface(p2)
	-- upvalues: MapResult (copy), Module (copy)
	assert(MapResult(p2))
	
	return function(List)
		-- upvalues: Module (upval), p2 (copy)
		local v2, v3 = Module.table(List)
		
		if v2 == false then
			return false, v3 or ""
		end
		local v4 = nil
		for i, Value in pairs(p2) do
			local v5
			v5, v82 = Value(List[i])
			
			if v5 == false then
				return false, string.format("[interface] bad value for %s:\n\t%s", tostring(i), v4 or "")
			end
		end
		for i in pairs(List) do
			if not p2[i] then
				return false, string.format("[interface] unexpected field %q", (tostring(i)))
			end
		end
		return true
	end
end

function Module.instanceOf(ClassName, p3)
	-- upvalues: Module (copy)
	assert(Module.string(ClassName))
	local ChildrenResult = if p3 == nil then nil else Module.children(p3)
	
	return function(p4)
		-- upvalues: Module (upval), ClassName (copy), ChildrenResult (ref)
		local v6, v7 = Module.Instance(p4)
		
		if not v6 then
			return false, v7 or ""
		end
		if p4.ClassName ~= ClassName then
			return false, string.format("%s expected, got %s", ClassName, p4.ClassName)
		end
		if ChildrenResult then
			local ChildrenResultResult, ChildrenResultResult2 = ChildrenResult(p4)
			
			if not ChildrenResultResult then
				return false, ChildrenResultResult2
			end
		end
		return true
	end
end

Module.instance = Module.instanceOf

function Module.instanceIsA(ClassName, p3)
	-- upvalues: Module (copy)
	assert(Module.string(ClassName))
	local ChildrenResult = if p3 == nil then nil else Module.children(p3)
	
	return function(Object)
		-- upvalues: Module (upval), ClassName (copy), ChildrenResult (ref)
		local v6, v7 = Module.Instance(Object)
		
		if not v6 then
			return false, v7 or ""
		end
		if not Object:IsA(ClassName) then
			return false, string.format("%s expected, got %s", ClassName, Object.ClassName)
		end
		if ChildrenResult then
			local ChildrenResultResult, ChildrenResultResult2 = ChildrenResult(Object)
			
			if not ChildrenResultResult then
				return false, ChildrenResultResult2
			end
		end
		return true
	end
end

function Module.enum(EnumType)
	-- upvalues: Module (copy)
	assert(Module.Enum(EnumType))
	
	return function(p3)
		-- upvalues: Module (upval), EnumType (copy)
		local EnumItemResult, EnumItemResult2 = Module.EnumItem(p3)
		
		if not EnumItemResult then
			return false, EnumItemResult2
		elseif p3.EnumType == EnumType then
			return true
		else
			return false, string.format("enum of %s expected, got enum of %s", tostring(EnumType), (tostring(p3.EnumType)))
		end
	end
end

local TupleResult = Module.tuple(Module.callback, Module.callback)

function Module.wrap(Callback, Callback1)
	-- upvalues: TupleResult (copy)
	assert(TupleResult(Callback, Callback1))
	
	return function(...)
		-- upvalues: Callback1 (copy), Callback (copy)
		assert(Callback1(...))
		
		return Callback(...)
	end
end

function Module.strict(Callback)
	return function(...)
		-- upvalues: Callback (copy)
		assert(Callback(...))
	end
end

local MapResult1 = Module.map(Module.string, Module.callback)

function Module.children(p3)
	-- upvalues: MapResult1 (copy), Module (copy)
	assert(MapResult1(p3))
	
	return function(Object)
		-- upvalues: Module (upval), p3 (copy)
		local v6, v7 = Module.Instance(Object)
		
		if not v6 then
			return false, v7 or ""
		end
		local T = {}
		local Name = nil
		
		for i, Child in ipairs(Object:GetChildren()) do
			Name = Child.Name
			
			if p3[Name] then
				if T[Name] then
					return false, string.format("Cannot process multiple children with the same name %q", Name)
				end
				T[Name] = Child
			end
		end
		local v8 = nil
		for i, Value in pairs(p3) do
			local v9
			v9, v100 = Value(T[i])
			
			if not v9 then
				return false, string.format("[%s.%s] %s", Object:GetFullName(), i, v8 or "")
			end
		end
		return true
	end
end

return Module