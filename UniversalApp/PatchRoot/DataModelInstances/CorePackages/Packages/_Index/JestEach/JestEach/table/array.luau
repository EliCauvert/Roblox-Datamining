local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local FormatModule = require(script.Parent.format)
local _ = require(Parent.JestTypes)
local FormatFunction = require(Parent.PrettyFormat).format
local InterpolateVariablesFunction = require(script.Parent.interpolation).interpolateVariables
local SdifjoOp = require(Parent.RegExp)("%[sdifjoOp]")
local Callback = nil
local Callback2 = nil
local Callback4 = nil
local Callback3 = nil
local Callback5 = nil
local ColToRow = nil
local Callback7 = nil
local Callback6 = nil
local Callback8 = nil
local Callback1 = nil
local ArrayModule = {
	default = function(p1, p2)
		-- upvalues: Callback (ref), Array (copy), InterpolateVariablesFunction (copy), Callback2 (ref), Callback4 (ref)
		return if Callback(p1, p2) then Array.map(p2, function(p3, p4)
			-- upvalues: InterpolateVariablesFunction (upval), p1 (copy)
			return {
				arguments = { p3 },
				title = InterpolateVariablesFunction(p1, p3, p4):gsub("%%%%", "%%")
			}
		end) else Array.map(Callback2(p2), function(p3, p4)
			-- upvalues: Array (upval), Callback4 (upval), p1 (copy)
			return {
				arguments = Array.map(p3, function(p5)
					return p5
				end),
				title = Callback4(p1, p3, p4)
			}
		end)
	end
}

Callback = function(p1, p2)
	-- upvalues: SdifjoOp (copy), Callback3 (ref), Callback5 (ref), Array (copy)
	return not SdifjoOp:test(Callback3(p1)) and (not Callback5(p2) and Array.every(p2, function(p3): boolean
		return p3 ~= nil and typeof(p3) == "table"
	end))
end

Callback2 = function(p1)
	-- upvalues: Callback5 (ref), Array (copy), ColToRow (ref)
	return if Callback5(p1) then p1 else Array.map(p1, ColToRow)
end

Callback5 = function(p1)
	-- upvalues: Array (copy)
	return Array.every(p1, Array.isArray)
end

ColToRow = function(p1)
	return { p1 }
end

Callback4 = function(p1, p2, p3)
	-- upvalues: Array (copy), Callback6 (ref), Callback7 (ref), Boolean (copy), Callback8 (ref), FormatModule (copy), Callback1 (ref), Callback3 (ref)
	return Array.reduce(p2, function(p4, p5)
		-- upvalues: Callback6 (upval), Callback7 (upval), Boolean (upval), Callback8 (upval), FormatModule (upval)
		local CallbackResultEntry = Callback6(p4)[1]
		local CallbackResult = Callback7(p5)
		
		return if Boolean.toJSBoolean(CallbackResultEntry) then if CallbackResultEntry == "%p" then Callback8(p4, CallbackResult) else FormatModule(p4, CallbackResult) else p4
	end, Callback1(Callback3(p1), p3)):gsub("@@__JEST_EACH_PLACEHOLDER_ESCAPE__@@", "%%")
end

Callback7 = function(Text: string): string
	return if typeof(Text) == "string" then Text:gsub("%%", "@@__JEST_EACH_PLACEHOLDER_ESCAPE__@@") else Text
end

Callback6 = function(Text: string)
	local List = nil
	
	for i in Text:gmatch("%%[sdifjoOp#]") do
		if List == nil then
			List = {}
		end
		table.insert(List, i)
	end
	return List or {}
end

Callback3 = function(Text: string): string
	return (Text:gsub("%%%%", "@@__JEST_EACH_PLACEHOLDER_ESCAPE__@@"))
end

Callback1 = function(Text: string, p1): string
	return (Text:gsub("%%#", tostring(p1), 1))
end

Callback8 = function(Text: string, p1): string
	-- upvalues: FormatFunction (copy)
	return (Text:gsub("%%p", FormatFunction(p1, { maxDepth = 1, min = true }), 1))
end

return ArrayModule