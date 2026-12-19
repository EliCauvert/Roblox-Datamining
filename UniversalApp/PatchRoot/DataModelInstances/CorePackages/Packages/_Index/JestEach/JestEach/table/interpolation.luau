local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local String = LuauPolyfillModule.String
local IsPrimitiveFunction = require(Parent.JestGetType).isPrimitive
local FormatFunction = require(Parent.PrettyFormat).format
local Callback = nil
local Callback1 = nil
local Callback2 = nil

local function interpolateVariables(p1, p2, p3)
	-- upvalues: Array (copy), Object (copy), Callback (ref), Callback1 (ref)
	return Array.reduce(Array.reduce(Object.keys(p2), Callback(p1), {}), Callback1(p2), p1):gsub("%$#", tostring(p3), 1):gsub("%%#", tostring(p3), 1)
end

Callback = function(Text)
	-- upvalues: Array (copy)
	return function(p1, p2)
		-- upvalues: Array (upval), Text (copy)
		local ConcatFunction = Array.concat
		local List = {}
		
		for i in Text:gmatch(("%%$%s[%%.%%w]*"):format(p2)) do
			table.insert(List, i)
		end
		return ConcatFunction(p1, List)
	end
end

Callback1 = function(p1)
	-- upvalues: String (copy), Callback2 (ref), IsPrimitiveFunction (copy), FormatFunction (copy)
	return function(Text: string, Text1: string): string
		-- upvalues: String (upval), Callback2 (upval), p1 (copy), IsPrimitiveFunction (upval), FormatFunction (upval)
		local CallbackResult = Callback2(p1, (String.split(Text1:gsub("%$", "", 1), ".")))
		
		return if IsPrimitiveFunction(CallbackResult) then Text:gsub(Text1, tostring(CallbackResult), 1) else Text:gsub(Text1, FormatFunction(CallbackResult, { maxDepth = 1, min = true }), 1)
	end
end

Callback2 = function(p1, p2)
	-- upvalues: Boolean (copy), Callback2 (ref)
	local Unpacked = table.unpack(p2, 1, 1)
	local List = if #p2 > 1 then { table.unpack(p2, 2) } else {}
	
	return if Boolean.toJSBoolean(Unpacked) and p1[Unpacked] ~= nil then Callback2(p1[Unpacked], List) else p1
end

return {
	interpolateVariables = interpolateVariables,
	getPath = Callback2
}