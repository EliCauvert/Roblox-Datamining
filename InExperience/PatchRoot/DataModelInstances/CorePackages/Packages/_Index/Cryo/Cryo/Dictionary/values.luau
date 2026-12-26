-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List)
	local T = {}
	local Index = 1
	
	for _, Value in pairs(List) do
		T[Index] = Value
		Index += 1
	end
	return T
end