-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List)
	local T = {}
	
	for i, Value in List do
		T[i] = tostring(Value.id)
	end
	return T
end