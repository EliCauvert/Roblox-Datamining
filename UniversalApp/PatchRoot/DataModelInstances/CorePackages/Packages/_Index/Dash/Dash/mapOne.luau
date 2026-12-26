-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(List, Callback)
	local CallbackResult = nil
	for i, Value in List do
		CallbackResult = if Callback then Callback(Value, i) else Value
		
		if CallbackResult ~= nil then
			return CallbackResult
		end
	end
	return nil
end