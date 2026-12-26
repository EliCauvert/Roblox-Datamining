-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, p2)
	local T = {}
	local A = 0
	
	for i = 1, #p1 do
		if i == p2 then
			A = 1
		else
			T[i - A] = p1[i]
		end
	end
	return T
end