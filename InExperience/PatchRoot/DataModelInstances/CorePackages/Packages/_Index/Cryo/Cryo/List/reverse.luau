-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1)
	local T = {}
	local CountP0 = #p1
	local NewCountP = CountP0 + 1
	
	for i = 1, CountP0 do
		T[i] = p1[NewCountP - i]
	end
	return T
end