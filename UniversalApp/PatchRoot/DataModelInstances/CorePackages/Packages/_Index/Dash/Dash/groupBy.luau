-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.Types)
local InsertFunction = table.insert

return function(List, Callback)
	-- upvalues: InsertFunction (copy)
	local T = {}
	
	for i, Value in List do
		local CallbackResult = if typeof(Callback) == "function" then Callback(Value, i) else Value[Callback]
		
		if CallbackResult ~= nil then
			if T[CallbackResult] == nil then
				T[CallbackResult] = { Value }
			else
				InsertFunction(T[CallbackResult], Value)
			end
		end
	end
	return T
end