-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Map = require(script.Parent.Parent.Parent.LuauPolyfill).Map

return {
	keyMapOrdered = function(p1, Callback)
		-- upvalues: Map (copy)
		local NewMap = Map.new()
		
		for i = 1, #p1 do
			local v1 = p1[i]
			NewMap:set(Callback(v1), v1)
		end
		return NewMap
	end
}