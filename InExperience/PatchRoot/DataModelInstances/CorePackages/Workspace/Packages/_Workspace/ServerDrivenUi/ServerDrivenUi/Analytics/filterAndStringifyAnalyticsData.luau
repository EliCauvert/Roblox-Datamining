-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(List)
	if not List or type(List) ~= "table" then
		return nil
	end
	local T = {}
	
	for i, Value in List do
		if type(i) == "string" and (type(Value) == "string" or type(Value) == "number" or type(Value) == "boolean") then
			T[i] = tostring(Value)
		end
	end
	return if next(T) then T else nil
end