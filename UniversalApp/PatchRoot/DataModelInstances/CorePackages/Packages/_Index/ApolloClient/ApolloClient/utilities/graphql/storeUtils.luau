-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.1ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local HttpService = game:GetService("HttpService")
local Callback = nil
local Callback1 = nil
local Callback2 = nil
local _ = require(script.Parent.types)
local _ = require(Parent1.GraphQL)
local InvariantError = require(Parent.jsutils.invariant).InvariantError
local IsNonNullObjectFunction = require(script.Parent.Parent.common.objects).isNonNullObject
local ObjectKeysForEachModule = require(Parent.luaUtils.objectKeysForEach)
local GetFragmentFromSelectionFunction = require(script.Parent.fragments).getFragmentFromSelection

local function isStringValue(p1): boolean --[[ Line: 81 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "StringValue"
end

local function isBooleanValue(p1): boolean --[[ Line: 85 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "BooleanValue"
end

local function isIntValue(p1): boolean --[[ Line: 89 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "IntValue"
end

local function isFloatValue(p1): boolean --[[ Line: 93 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "FloatValue"
end

local function isVariable(p1): boolean --[[ Line: 97 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "Variable"
end

local function isObjectValue(p1): boolean --[[ Line: 101 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "ObjectValue"
end

local function isListValue(p1): boolean --[[ Line: 105 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "ListValue"
end

local function isEnumValue(p1): boolean --[[ Line: 109 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "EnumValue"
end

local function isNullValue(p1): boolean --[[ Line: 113 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "NullValue"
end

local function valueToObjectRepresentation(MapResults, Name, p1, p2)
	-- upvalues: Array (copy), valueToObjectRepresentation (copy), InvariantError (copy), isIntValue (copy), isFloatValue (copy), isBooleanValue (copy), isStringValue (copy), isObjectValue (copy), isVariable (copy), isListValue (copy), isEnumValue (copy), isNullValue (copy)
	if isIntValue(p1) or isFloatValue(p1) then
		MapResults[Name.value] = tonumber(p1.value)
		
		return
	end
	if isBooleanValue(p1) or isStringValue(p1) then
		MapResults[Name.value] = p1.value
		
		return
	end
	if isObjectValue(p1) then
		local T = {}
		Array.map(p1.fields, function(p3)
			-- upvalues: valueToObjectRepresentation (upval), T (copy), p2 (copy)
			valueToObjectRepresentation(T, p3.name, p3.value, p2)
			
			return nil
		end)
		MapResults[Name.value] = T
		
		return
	end
	if isVariable(p1) then
		MapResults[Name.value] = (p2 or {})[p1.name.value]
		
		return
	end
	if isListValue(p1) then
		MapResults[Name.value] = Array.map(p1.values, function(p3)
			-- upvalues: valueToObjectRepresentation (upval), Name (copy), p2 (copy)
			local T = {}
			valueToObjectRepresentation(T, Name, p3, p2)
			
			return T[Name.value]
		end)
		
		return
	end
	if isEnumValue(p1) then
		MapResults[Name.value] = p1.value
		
		return
	end
	if isNullValue(p1) then
		MapResults[Name.value] = nil
	else
		error(InvariantError.new(tostring(("The inline argument \"%s\" of kind \"%s\""):format(Name.value, p1.kind)) .. "is not supported. Use variables instead of inline arguments to " .. "overcome this limitation."))
	end
end

local List = {
	"connection", "include", "skip", "client", "rest", "export"
}
Callback = Object.assign(setmetatable({}, {
	__call = function(_, p1, p2, p3)
		-- upvalues: Array (copy), Callback1 (ref), ObjectKeysForEachModule (copy), List (copy)
		if not p2 or not p3 or not p3.connection or not p3.connection.key then
			local Text: string = p1
			
			if p2 then
				Text ..= ("(%s)"):format((Callback1(p2)))
			end
			if p3 then
				ObjectKeysForEachModule(p3, function(p4)
					-- upvalues: Array (upval), List (upval), p3 (copy), Text (ref), Callback1 (upval)
					if Array.indexOf(List, p4) ~= -1 then return end
					if p3[p4] and next(p3[p4]) ~= nil then
						Text ..= ("@%s(%s)"):format(p4, Callback1(p3[p4]))
					else
						Text ..= ("@%s"):format(p4)
					end
				end)
			end
			return Text
		elseif p3.connection.filter and #p3.connection.filter > 0 then
			local Filter = if p3.connection.filter then p3.connection.filter else {}
			Array.sort(Filter, nil)
			local T = {}
			Array.forEach(Filter, function(Key)
				-- upvalues: T (copy), p2 (copy)
				T[Key] = p2[Key]
			end)
			
			return ("%s(%s)"):format(p3.connection.key, Callback1(T))
		else
			return p3.connection.key
		end
	end
}), {
	setStringify = function(_, Value)
		-- upvalues: Callback1 (ref)
		local Stringify = Callback1
		Callback1 = Value
		
		return Stringify
	end
})

Callback1 = function(Input)
	-- upvalues: IsNonNullObjectFunction (copy), HttpService (copy), Array (copy), Object (copy), Callback1 (ref)
	if not IsNonNullObjectFunction(Input) then
		return HttpService:JSONEncode(Input)
	end
	local MapResult = Array.map(Array.sort(Object.keys(Input), nil), function(p1)
		-- upvalues: Callback1 (upval), Input (copy)
		return { p1, Callback1(Input[p1]) }
	end)
	
	if Array.isArray(Input) then
		return ("[%s]"):format(Array.join(Array.map(MapResult, function(Entry)
			return Entry[2]
		end), ","))
	else
		return ("{%s}"):format(Array.join(Array.map(MapResult, function(Entry): string
			return ("\"%s\":%s"):format(Entry[1], Entry[2])
		end), ","))
	end
end

local function getTypenameFromResult(p1, SelectionSet, p2)
	-- upvalues: Callback2 (ref), getTypenameFromResult (copy), GetFragmentFromSelectionFunction (copy)
	if typeof(p1.__typename) == "string" then
		return p1.__typename
	end
	local TypenameFromResult = nil
	for _, Selection in ipairs(SelectionSet.selections) do
		if not Callback2(Selection) then
			TypenameFromResult = getTypenameFromResult(p1, GetFragmentFromSelectionFunction(Selection, p2).selectionSet, p2)
			
			if typeof(TypenameFromResult) == "string" then
				return TypenameFromResult
			end
		elseif Selection.name.value == "__typename" then
			return p1[if Selection.alias then Selection.alias.value else Selection.name.value]
		end
	end
	return nil
end

Callback2 = function(p3): boolean
	return p3.kind == "Field"
end

return {
	makeReference = function(p3)
		return { __ref = tostring(p3) }
	end,
	isReference = function(p3): boolean
		return type(p3) == "table" and type(p3.__ref) == "string"
	end,
	isDocumentNode = function(p3)
		-- upvalues: IsNonNullObjectFunction (copy), Array (copy)
		return IsNonNullObjectFunction(p3) and (p3.kind == "Document" and Array.isArray(p3.definitions))
	end,
	valueToObjectRepresentation = valueToObjectRepresentation,
	storeKeyNameFromField = function(p3, p4)
		-- upvalues: Array (copy), valueToObjectRepresentation (copy), Callback (ref)
		local v1 = nil
		
		if p3.directives then
			v1 = {}
			Array.forEach(p3.directives, function(p5)
				-- upvalues: v1 (ref), Array (upval), valueToObjectRepresentation (upval), p4 (copy)
				v1[p5.name.value] = {}
				
				if p5.arguments then
					Array.forEach(p5.arguments, function(p6)
						-- upvalues: valueToObjectRepresentation (upval), v1 (upval), p5 (copy), p4 (upval)
						valueToObjectRepresentation(v1[p5.name.value], p6.name, p6.value, p4)
					end)
				end
			end)
		end
		local v2 = nil
		
		if p3.arguments and #p3.arguments > 0 then
			v2 = {}
			Array.forEach(p3.arguments, function(p5)
				-- upvalues: valueToObjectRepresentation (upval), v2 (ref), p4 (copy)
				valueToObjectRepresentation(v2, p5.name, p5.value, p4)
			end)
		end
		return Callback(p3.name.value, v2, v1)
	end,
	getStoreKeyName = Callback,
	argumentsObjectFromField = function(p3, p4)
		-- upvalues: Array (copy), valueToObjectRepresentation (copy)
		if p3.arguments and #p3.arguments > 0 then
			local T = {}
			Array.forEach(p3.arguments, function(p5)
				-- upvalues: valueToObjectRepresentation (upval), T (copy), p4 (copy)
				valueToObjectRepresentation(T, p5.name, p5.value, p4)
			end)
			
			return T
		else
			return nil
		end
	end,
	resultKeyNameFromField = function(p3)
		return if p3.alias then p3.alias.value else p3.name.value
	end,
	getTypenameFromResult = getTypenameFromResult,
	isField = Callback2,
	isInlineFragment = function(p3): boolean
		return p3.kind == "InlineFragment"
	end
}