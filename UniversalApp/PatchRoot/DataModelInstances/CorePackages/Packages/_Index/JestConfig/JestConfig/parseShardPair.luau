local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Number = LuauPolyfillModule.Number
local Error1 = LuauPolyfillModule.Error
local String = LuauPolyfillModule.String
local RegExpModule = require(Parent.RegExp)

return {
	parseShardPair = function(p1)
		-- upvalues: Array (copy), String (copy), RegExpModule (copy), Boolean (copy), Number (copy), Error1 (copy)
		local FilterResult = Array.filter(Array.map(Array.filter(String.split(p1, "/"), function(p2)
			-- upvalues: RegExpModule (upval)
			return RegExpModule("^\\d+$"):test(p2)
		end), function(p2): number
			return (tonumber(p2, 10))
		end), function(p2): boolean
			-- upvalues: Boolean (upval), Number (upval)
			return not Boolean.toJSBoolean(Number.isNaN(p2))
		end)
		local Unpacked, Unpacked2 = table.unpack(FilterResult, 1, 2)
		
		if #FilterResult ~= 2 then
			error(Error1.new("The shard option requires a string in the format of <n>/<m>."))
		end
		if Unpacked == 0 or Unpacked2 == 0 then
			error(Error1.new("The shard option requires 1-based values, received 0 or lower in the pair."))
		end
		if Unpacked2 < Unpacked then
			error(Error1.new("The shard option <n>/<m> requires <n> to be lower or equal than <m>."))
		end
		return { shardCount = Unpacked2, shardIndex = Unpacked }
	end
}