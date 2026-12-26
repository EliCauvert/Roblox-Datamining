-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Types)

return function(List, Callback)
	local T = {}
	
	for i, Value in List do
		if Callback(Value, i) then
			T[i] = Value
		end
	end
	return T
end