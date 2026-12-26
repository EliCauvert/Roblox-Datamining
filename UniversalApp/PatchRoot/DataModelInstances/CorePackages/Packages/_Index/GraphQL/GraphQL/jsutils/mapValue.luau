-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.ObjMap)

return {
	mapValue = function(List, Callback)
		local T = {}
		
		for i, Value in pairs(List) do
			T[i] = Callback(Value, i)
		end
		return T
	end
}