-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List, Callback, p1)
	local v1 = p1
	
	for i, Value in List do
		v1 = Callback(v1, Value, i)
	end
	return v1
end