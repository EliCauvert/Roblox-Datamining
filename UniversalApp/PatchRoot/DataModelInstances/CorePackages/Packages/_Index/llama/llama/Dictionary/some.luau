-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(List, Callback): boolean
	local ValueType = type(Callback)
	assert(ValueType == "function", "expected a function for second argument, got " .. ValueType)
	
	for i, Value in pairs(List) do
		if Callback(Value, i) then
			return true
		end
	end
	return false
end