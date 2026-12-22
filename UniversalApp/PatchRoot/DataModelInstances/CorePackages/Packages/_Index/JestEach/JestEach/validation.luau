local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error1 = LuauPolyfillModule.Error
local String = LuauPolyfillModule.String
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)
local FormatFunction = require(Parent.PrettyFormat).format
local Callback = nil
local Callback1 = nil
local Callback2 = nil
local Callback3 = nil
local GreenFunction = ChalkLuaModule.green
local RedFunction = ChalkLuaModule.red

local function validateArrayTable(Entry)
	-- upvalues: Array (copy), Error1 (copy), FormatFunction (copy), Callback (ref), Callback1 (ref), Callback2 (ref)
	if not Array.isArray(Entry) then
		error(Error1.new("`.each` must be called with an Array or Tagged Template Literal.\n\n" .. ("Instead was called with: %s\n"):format(FormatFunction(Entry, { maxDepth = 1, min = true }))))
	end
	if Callback(Entry) then
		if Callback1(Entry[1]) then
			error(Error1.new("Error: `.each` called with an empty Tagged Template Literal of table data.\n"))
		end
		error(Error1.new("Error: `.each` called with a Tagged Template Literal with no data, remember to interpolate with ${expression} syntax.\n"))
	end
	if Callback2(Entry) then
		error(Error1.new("Error: `.each` called with an empty Array of table data.\n"))
	end
end

Callback = function(p1): boolean
	return p1.raw ~= nil
end

Callback2 = function(p1): boolean
	return #p1 == 0
end

Callback1 = function(p1): boolean
	-- upvalues: String (copy)
	return typeof(p1) == "string" and String.trim(p1) == ""
end

local function validateTemplateTableArguments(p1, p2)
	-- upvalues: Array (copy), Error1 (copy), GreenFunction (copy), RedFunction (copy), FormatFunction (copy), Callback3 (ref)
	Array.forEach(p2, function(p3, p4)
		-- upvalues: p1 (copy), Error1 (upval), GreenFunction (upval), Array (upval), RedFunction (upval), FormatFunction (upval), p2 (copy), Callback3 (upval)
		local v1 = #p1 - #p3
		local v2 = if v1 >= 0 then v1 else v1 - #p1
		
		if v2 ~= 0 then
			error(Error1.new(("%s arguments supplied for given headings:\n"):format(if v1 > 0 then "Not enough" else "Too many") .. tostring(GreenFunction(Array.join(p1, " | "))) .. "\n\n" .. "Received:\n" .. tostring(RedFunction(FormatFunction(p2))) .. "\n\n" .. ("%s %s %s in row %d"):format(if v1 > 0 then "Missing" else "Remove", RedFunction((tostring(v2))), Callback3("argument", v2), p4)))
		end
	end)
end

Callback3 = function(Text, p1): string
	return Text .. (if p1 == 1 then "" else "s")
end

return {
	validateArrayTable = validateArrayTable,
	validateTemplateTableArguments = validateTemplateTableArguments,
	extractValidTemplateHeadings = function(p1)
		-- upvalues: Array (copy), String (copy), Error1 (copy), GreenFunction (copy), RedFunction (copy), FormatFunction (copy)
		local SS = p1:match("^s*[^%.*]+s*$")
		local Entry = nil
		local SomeResult = nil
		
		if SS then
			Entry = Array.filter(String.split(SS, "\n"), function(p2): boolean
				-- upvalues: String (upval)
				return String.trim(p2) ~= ""
			end)
		end
		if Entry and #Entry > 0 then
			SomeResult = Array.some(Array.map(String.split(Entry[1], "|"), function(p2)
				-- upvalues: String (upval)
				return String.trim(p2)
			end), function(p2): boolean
				return p2:match("%s") ~= nil
			end)
		end
		if SS == nil or SomeResult then
			error(Error1.new("Table headings do not conform to expected format:\n\n" .. GreenFunction("heading1 | headingN") .. "\n\n" .. "Received:\n\n" .. RedFunction(FormatFunction(p1))))
		end
		return Entry[1]
	end
}