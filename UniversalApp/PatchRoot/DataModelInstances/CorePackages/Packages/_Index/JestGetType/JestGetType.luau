local Parent = script.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Error1 = LuauPolyfillModule.Error
local InstanceofFunction = LuauPolyfillModule.instanceof
local RegExpModule = nil
local Set = LuauPolyfillModule.Set
local Map = LuauPolyfillModule.Map

return {
	getType = function(p1): string?
		-- upvalues: RegExpModule (ref), Parent (copy), InstanceofFunction (copy), Error1 (copy), Map (copy), Set (copy)
		if p1 == nil then
			return "nil"
		end
		if typeof(p1) == "boolean" then
			return "boolean"
		end
		if typeof(p1) == "function" then
			return "function"
		end
		if typeof(p1) == "number" then
			return "number"
		end
		if typeof(p1) == "string" then
			return "string"
		end
		if typeof(p1) == "DateTime" then
			return "DateTime"
		end
		if typeof(p1) == "userdata" and tostring(p1):match("Symbol%(.*%)") then
			return "symbol"
		end
		if typeof(p1) == "table" then
			local Success, Result = pcall(function(): boolean
				-- upvalues: p1 (copy)
				return typeof(p1.test) == "function" and typeof(p1.exec) == "function"
			end)
			
			if Success and Result then
				RegExpModule = require(Parent.RegExp)
				
				if InstanceofFunction(p1, RegExpModule) then
					return "regexp"
				end
			end
		end
		if InstanceofFunction(p1, Error1) then
			return "error"
		elseif InstanceofFunction(p1, Map) then
			return "map"
		elseif InstanceofFunction(p1, Set) then
			return "set"
		elseif typeof(p1) == "table" then
			return "table"
		elseif type(p1) ~= typeof(p1) then
			return (typeof(p1))
		elseif type(p1) == "userdata" then
			return "userdata"
		elseif typeof(p1) == "thread" then
			return "thread"
		else
			error(string.format("value of unknown type: %s (%s)", typeof(p1), (tostring(p1))))
		end
	end,
	isPrimitive = function(p1): boolean
		return typeof(p1) ~= "table" and (typeof(p1) ~= "function" and not (type(p1) ~= typeof(p1)))
	end,
	isRobloxBuiltin = function(p1): boolean
		return type(p1) ~= typeof(p1)
	end
}