-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Types)
local InsertFunction = table.insert

return function(List, Callback)
	-- upvalues: InsertFunction (copy)
	local T = {}
	
	for i, Value in List do
		local CallbackResult = Callback(i, Value)
		
		if CallbackResult ~= nil then
			InsertFunction(T, CallbackResult)
		end
	end
	return T
end