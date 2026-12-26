-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List, Callback)
	local CallbackResult = nil
	for i, Value in ipairs(List) do
		CallbackResult = Callback(Value, i)
		
		if CallbackResult ~= nil then
			return CallbackResult
		end
	end
	return nil
end