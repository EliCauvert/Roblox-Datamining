-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return function(p1, p2: number, p3: number)
	assert(p2 <= p3, "startIndex must be less than or equal to endIndex")
	local T = {}
	local Index = 1
	
	for i = 1, math.min(#p1, p2 - 1) do
		T[Index] = p1[i]
		Index += 1
	end
	for i = p3 + 1, #p1 do
		T[Index] = p1[i]
		Index += 1
	end
	return T
end