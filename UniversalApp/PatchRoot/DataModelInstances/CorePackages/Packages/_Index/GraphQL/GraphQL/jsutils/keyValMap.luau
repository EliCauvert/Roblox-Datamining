-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Map = require(script.Parent.Parent.Parent.LuauPolyfill).Map

return {
	keyValMap = function(List, Callback, Callback1)
		-- upvalues: Map (copy)
		local NewMap = Map.new()
		
		for _, Value in ipairs(List) do
			NewMap:set(Callback(Value), Callback1(Value))
		end
		return NewMap
	end
}