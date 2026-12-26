-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local _ = require(Parent.GraphQL)
local _ = require(script.Parent["merge-typedefs_types"])
local UtilsModule = require(Parent.Utils)
local CompareNodes = UtilsModule.compareNodes
local IsSome = UtilsModule.isSome
local Callback = nil
local Module = {
	mergeArguments = function(p1, p2, p3)
		-- upvalues: Callback (ref), Array (copy), IsSome (copy), CompareNodes (copy)
		local CallbackResult = Callback(Array.filter(Array.concat({}, p2, p1), IsSome))
		
		if p3 and p3.sort then
			Array.sort(CallbackResult, CompareNodes)
		end
		return CallbackResult
	end
}

Callback = function(FilterResult)
	-- upvalues: Array (copy), Boolean (copy)
	return Array.reduce(FilterResult, function(p1, p2)
		-- upvalues: Array (upval), Boolean (upval)
		if Boolean.toJSBoolean((Array.find(p1, function(p3): boolean
			-- upvalues: p2 (copy)
			return p3.name.value == p2.name.value
		end))) then
			return p1
		else
			return Array.concat(p1, { p2 })
		end
	end, {})
end

return Module