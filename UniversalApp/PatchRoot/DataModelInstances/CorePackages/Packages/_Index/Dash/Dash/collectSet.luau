-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.Types)

return function(List, Callback)
	local T = {}
	
	for i, Value in List do
		local CallbackResult = if Callback == nil then Value else Callback(i, Value)
		
		if CallbackResult ~= nil then
			T[CallbackResult] = true
		end
	end
	return T
end