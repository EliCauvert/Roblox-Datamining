-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.1ms ]]

local Typeof1 = typeof or type

local function primitive(p1)
	-- upvalues: Typeof1 (copy)
	return function(p2)
		-- upvalues: Typeof1 (upval), p1 (copy)
		local TypeofResult = Typeof1(p2)
		
		if TypeofResult == p1 then
			return true
		else
			return false, string.format("%s expected, got %s", p1, TypeofResult)
		end
	end
end

local function any(p1)
	if p1 == nil then
		return false, "any expected, got nil"
	else
		return true
	end
end

local Str = "boolean"

local function Boolean(p1)
	-- upvalues: Typeof1 (copy), Str (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str then
		return true
	else
		return false, string.format("%s expected, got %s", Str, TypeofResult)
	end
end

local Str1 = "thread"

local function Thread(p1)
	-- upvalues: Typeof1 (copy), Str1 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str1 then
		return true
	else
		return false, string.format("%s expected, got %s", Str1, TypeofResult)
	end
end

local Str2 = "function"

local function Callback(p1)
	-- upvalues: Typeof1 (copy), Str2 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str2 then
		return true
	else
		return false, string.format("%s expected, got %s", Str2, TypeofResult)
	end
end

local Str3 = "nil"

local function None(p1)
	-- upvalues: Typeof1 (copy), Str3 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str3 then
		return true
	else
		return false, string.format("%s expected, got %s", Str3, TypeofResult)
	end
end

local Str4 = "string"

local function v12(p1)
	-- upvalues: Typeof1 (copy), Str4 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str4 then
		return true
	else
		return false, string.format("%s expected, got %s", Str4, TypeofResult)
	end
end

local Str5 = "table"

local function v14(p1)
	-- upvalues: Typeof1 (copy), Str5 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str5 then
		return true
	else
		return false, string.format("%s expected, got %s", Str5, TypeofResult)
	end
end

local Str6 = "userdata"

local function Userdata(p1)
	-- upvalues: Typeof1 (copy), Str6 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str6 then
		return true
	else
		return false, string.format("%s expected, got %s", Str6, TypeofResult)
	end
end

local Str7 = "Axes"

local function Axes(p1)
	-- upvalues: Typeof1 (copy), Str7 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str7 then
		return true
	else
		return false, string.format("%s expected, got %s", Str7, TypeofResult)
	end
end

local Str8 = "BrickColor"

local function v20(p1)
	-- upvalues: Typeof1 (copy), Str8 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str8 then
		return true
	else
		return false, string.format("%s expected, got %s", Str8, TypeofResult)
	end
end

local Str9 = "CFrame"

local function v22(p1)
	-- upvalues: Typeof1 (copy), Str9 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str9 then
		return true
	else
		return false, string.format("%s expected, got %s", Str9, TypeofResult)
	end
end

local Str10 = "Color3"

local function v24(p1)
	-- upvalues: Typeof1 (copy), Str10 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str10 then
		return true
	else
		return false, string.format("%s expected, got %s", Str10, TypeofResult)
	end
end

local Str11 = "ColorSequence"

local function ColorSequence(p1)
	-- upvalues: Typeof1 (copy), Str11 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str11 then
		return true
	else
		return false, string.format("%s expected, got %s", Str11, TypeofResult)
	end
end

local Str12 = "ColorSequenceKeypoint"

local function ColorSequenceKeypoint(p1)
	-- upvalues: Typeof1 (copy), Str12 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str12 then
		return true
	else
		return false, string.format("%s expected, got %s", Str12, TypeofResult)
	end
end

local Str13 = "DockWidgetPluginGuiInfo"

local function DockWidgetPluginGuiInfo(p1)
	-- upvalues: Typeof1 (copy), Str13 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str13 then
		return true
	else
		return false, string.format("%s expected, got %s", Str13, TypeofResult)
	end
end

local Str14 = "Faces"

local function Faces(p1)
	-- upvalues: Typeof1 (copy), Str14 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str14 then
		return true
	else
		return false, string.format("%s expected, got %s", Str14, TypeofResult)
	end
end

local Str15 = "Instance"

local function v34(p1)
	-- upvalues: Typeof1 (copy), Str15 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str15 then
		return true
	else
		return false, string.format("%s expected, got %s", Str15, TypeofResult)
	end
end

local Str16 = "NumberRange"

local function v36(p1)
	-- upvalues: Typeof1 (copy), Str16 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str16 then
		return true
	else
		return false, string.format("%s expected, got %s", Str16, TypeofResult)
	end
end

local Str17 = "NumberSequence"

local function NumberSequence(p1)
	-- upvalues: Typeof1 (copy), Str17 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str17 then
		return true
	else
		return false, string.format("%s expected, got %s", Str17, TypeofResult)
	end
end

local Str18 = "NumberSequenceKeypoint"

local function NumberSequenceKeypoint(p1)
	-- upvalues: Typeof1 (copy), Str18 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str18 then
		return true
	else
		return false, string.format("%s expected, got %s", Str18, TypeofResult)
	end
end

local Str19 = "PathWaypoint"

local function PathWaypoint(p1)
	-- upvalues: Typeof1 (copy), Str19 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str19 then
		return true
	else
		return false, string.format("%s expected, got %s", Str19, TypeofResult)
	end
end

local Str20 = "PhysicalProperties"

local function PhysicalProperties(p1)
	-- upvalues: Typeof1 (copy), Str20 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str20 then
		return true
	else
		return false, string.format("%s expected, got %s", Str20, TypeofResult)
	end
end

local Str21 = "Random"

local function v46(p1)
	-- upvalues: Typeof1 (copy), Str21 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str21 then
		return true
	else
		return false, string.format("%s expected, got %s", Str21, TypeofResult)
	end
end

local Str22 = "Ray"

local function v48(p1)
	-- upvalues: Typeof1 (copy), Str22 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str22 then
		return true
	else
		return false, string.format("%s expected, got %s", Str22, TypeofResult)
	end
end

local Str23 = "Rect"

local function v50(p1)
	-- upvalues: Typeof1 (copy), Str23 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str23 then
		return true
	else
		return false, string.format("%s expected, got %s", Str23, TypeofResult)
	end
end

local Str24 = "Region3"

local function v52(p1)
	-- upvalues: Typeof1 (copy), Str24 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str24 then
		return true
	else
		return false, string.format("%s expected, got %s", Str24, TypeofResult)
	end
end

local Str25 = "Region3int16"

local function Region3int16(p1)
	-- upvalues: Typeof1 (copy), Str25 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str25 then
		return true
	else
		return false, string.format("%s expected, got %s", Str25, TypeofResult)
	end
end

local Str26 = "TweenInfo"

local function v56(p1)
	-- upvalues: Typeof1 (copy), Str26 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str26 then
		return true
	else
		return false, string.format("%s expected, got %s", Str26, TypeofResult)
	end
end

local Str27 = "UDim"

local function v58(p1)
	-- upvalues: Typeof1 (copy), Str27 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str27 then
		return true
	else
		return false, string.format("%s expected, got %s", Str27, TypeofResult)
	end
end

local Str28 = "UDim2"

local function v60(p1)
	-- upvalues: Typeof1 (copy), Str28 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str28 then
		return true
	else
		return false, string.format("%s expected, got %s", Str28, TypeofResult)
	end
end

local Str29 = "Vector2"

local function v62(p1)
	-- upvalues: Typeof1 (copy), Str29 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str29 then
		return true
	else
		return false, string.format("%s expected, got %s", Str29, TypeofResult)
	end
end

local Str30 = "Vector3"

local function v64(p1)
	-- upvalues: Typeof1 (copy), Str30 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str30 then
		return true
	else
		return false, string.format("%s expected, got %s", Str30, TypeofResult)
	end
end

local Str31 = "Vector3int16"

local function Vector3int16(p1)
	-- upvalues: Typeof1 (copy), Str31 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str31 then
		return true
	else
		return false, string.format("%s expected, got %s", Str31, TypeofResult)
	end
end

local Str32 = "Enum"

local function v68(p1)
	-- upvalues: Typeof1 (copy), Str32 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str32 then
		return true
	else
		return false, string.format("%s expected, got %s", Str32, TypeofResult)
	end
end

local Str33 = "EnumItem"

local function EnumItem(p1)
	-- upvalues: Typeof1 (copy), Str33 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str33 then
		return true
	else
		return false, string.format("%s expected, got %s", Str33, TypeofResult)
	end
end

local Str34 = "RBXScriptSignal"

local function RBXScriptSignal(p1)
	-- upvalues: Typeof1 (copy), Str34 (copy)
	local TypeofResult = Typeof1(p1)
	
	if TypeofResult == Str34 then
		return true
	else
		return false, string.format("%s expected, got %s", Str34, TypeofResult)
	end
end

local Str35 = "RBXScriptConnection"
local Module = {
	any = any,
	boolean = Boolean,
	thread = Thread,
	callback = Callback,
	none = None,
	string = v12,
	table = v14,
	userdata = Userdata,
	number = function(p1)
		-- upvalues: Typeof1 (copy)
		local TypeofResult = Typeof1(p1)
		
		if TypeofResult ~= "number" then
			return false, string.format("number expected, got %s", TypeofResult)
		elseif p1 == p1 then
			return true
		else
			return false, "unexpected NaN value"
		end
	end,
	nan = function(p1)
		if p1 == p1 then
			return false, "unexpected non-NaN value"
		else
			return true
		end
	end,
	Axes = Axes,
	BrickColor = v20,
	CFrame = v22,
	Color3 = v24,
	ColorSequence = ColorSequence,
	ColorSequenceKeypoint = ColorSequenceKeypoint,
	DockWidgetPluginGuiInfo = DockWidgetPluginGuiInfo,
	Faces = Faces,
	Instance = v34,
	NumberRange = v36,
	NumberSequence = NumberSequence,
	NumberSequenceKeypoint = NumberSequenceKeypoint,
	PathWaypoint = PathWaypoint,
	PhysicalProperties = PhysicalProperties,
	Random = v46,
	Ray = v48,
	Rect = v50,
	Region3 = v52,
	Region3int16 = Region3int16,
	TweenInfo = v56,
	UDim = v58,
	UDim2 = v60,
	Vector2 = v62,
	Vector3 = v64,
	Vector3int16 = Vector3int16,
	Enum = v68,
	EnumItem = EnumItem,
	RBXScriptSignal = RBXScriptSignal,
	RBXScriptConnection = function(p1)
		-- upvalues: Typeof1 (copy), Str35 (copy)
		local TypeofResult = Typeof1(p1)
		
		if TypeofResult == Str35 then
			return true
		else
			return false, string.format("%s expected, got %s", Str35, TypeofResult)
		end
	end
}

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
	return Module.union(unpack(LiteralResults))
end

Module.exactly = Module.literal

function Module.keyOf(List)
	-- upvalues: Module (copy)
	local T = {}
	
	for i in pairs(List) do
		T[#T + 1] = i
	end
	return Module.literal(unpack(T))
end

function Module.valueOf(List)
	-- upvalues: Module (copy)
	local T = {}
	
	for _, Value in pairs(List) do
		T[#T + 1] = Value
	end
	return Module.literal(unpack(T))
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
	assert(Module.number(p1) and Module.number(p2))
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
	assert(Module.number(p1) and Module.number(p2))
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
			return false, string.format("\"%s\" failed to match pattern \"%s\"", Text, Pattern)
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
		
		for i = 1, #List do
			local v3
			v3, v115 = List[i](List1[i])
			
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
	assert(Module.callback(Any), Module.callback(Callback))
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
		
		for i, _ in ipairs(List) do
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

local ArrayResult = Module.array(Module.callback)

function Module.union(...)
	-- upvalues: ArrayResult (copy)
	local List = { ... }
	assert(ArrayResult(List))
	
	return function(p1)
		-- upvalues: List (copy)
		for _, Value in pairs(List) do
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
		for _, Value in pairs(List) do
			local v3
			v3, v139 = Value(p1)
			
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
			v5, v143 = Value(p2[i])
			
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
			v5, v147 = Value(List[i])
			
			if v5 == false then
				return false, string.format("[interface] bad value for %s:\n\t%s", tostring(i), v4 or "")
			end
		end
		for i in pairs(List) do
			if not p2[i] then
				return false, string.format("[interface] unexpected field '%s'", (tostring(i)))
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

function Module.wrap(Callback1, Callback)
	-- upvalues: TupleResult (copy)
	assert(TupleResult(Callback1, Callback))
	
	return function(...)
		-- upvalues: Callback (copy), Callback1 (copy)
		assert(Callback(...))
		
		return Callback1(...)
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
		
		for i, Child in pairs(Object:GetChildren()) do
			Name = Child.Name
			
			if p3[Name] then
				if T[Name] then
					return false, string.format("Cannot process multiple children with the same name \"%s\"", Name)
				end
				T[Name] = Child
			end
		end
		local v8 = nil
		for i, Value in pairs(p3) do
			local v9
			v9, v165 = Value(T[i])
			
			if not v9 then
				return false, string.format("[%s.%s] %s", Object:GetFullName(), i, v8 or "")
			end
		end
		return true
	end
end

return Module