-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Map = require(script.Parent.Parent.Parent.LuauPolyfill).Map

return {
	mapValueOrdered = function(List, Callback)
		-- upvalues: Map (copy)
		local NewMap = Map.new()
		
		for _, Value in List do
			local v1 = Value[1]
			NewMap:set(v1, Callback(Value[2], v1))
		end
		return NewMap
	end
}