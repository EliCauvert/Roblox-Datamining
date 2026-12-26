-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script.Parent.Parent.Parent.Parent.ES7Types)

return function(List, Callback, p1)
	if Callback then
		local T = {}
		
		for i, Value in List do
			if p1 == nil then
				T[i] = Callback(Value, i)
			else
				T[i] = Callback(p1, Value, i)
			end
		end
		return T
	else
		local T1 = {}
		
		for i, Value in List do
			T1[i] = Value
		end
		return T1
	end
end