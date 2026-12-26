-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object

return {
	isSymbol = function(p1): boolean
		return typeof(p1) == "userdata" and string.sub(tostring(p1), 1, 7) == "Symbol("
	end,
	getOwnPropertySymbols = function(p1)
		-- upvalues: Array (copy), Object (copy)
		return Array.filter(Object.keys(p1), function(p2): boolean
			return typeof(p2) == "userdata" and string.sub(tostring(p2), 1, 7) == "Symbol("
		end)
	end,
	getOwnPropertyNames = function(p1)
		-- upvalues: Array (copy), Object (copy)
		Array.filter(Object.keys(p1), function(p2): boolean
			return not (typeof(p2) == "userdata" and string.sub(tostring(p2), 1, 7) == "Symbol(")
		end)
	end,
	create = function(p1)
		return if p1 then setmetatable({}, p1) else {}
	end
}