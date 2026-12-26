-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Types)

return function(List, Callback)
	local T = {}
	
	for i, Value in List do
		local CallbackResult, CallbackResult2 = Callback(i, Value)
		
		if CallbackResult ~= nil then
			T[CallbackResult] = CallbackResult2
		end
	end
	return T
end