-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List)
	if not List then
		return nil
	end
	for i, Value in pairs(List) do
		if i ~= "measurement_score" and type(Value) == "table" then
			return Value
		end
	end
	return nil
end