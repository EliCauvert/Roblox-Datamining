-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.ObjMap)

return {
	toObjMap = function(List)
		local T = {}
		
		for i, Value in pairs(List) do
			T[i] = Value
		end
		return T
	end
}