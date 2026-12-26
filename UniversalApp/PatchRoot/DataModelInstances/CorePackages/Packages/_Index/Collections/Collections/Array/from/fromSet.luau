-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.Parent.Parent.Parent.ES7Types)

return function(List, Callback, p1)
	if not Callback then
		return (table.clone(List._array))
	end
	local T = {}
	
	for i, Value in List do
		if p1 == nil then
			T[i] = Callback(Value, i)
		else
			T[i] = Callback(p1, Value, i)
		end
	end
	return T
end