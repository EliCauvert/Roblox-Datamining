-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(List, Callback)
	local T = {}
	
	for i, Value in List do
		local CallbackResult, CallbackResult2 = Callback(Value, i)
		local CallbackResult1 = if CallbackResult2 == nil then i else CallbackResult2
		
		if CallbackResult ~= nil then
			T[CallbackResult1] = CallbackResult
		end
	end
	return T
end