-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, Callback)
	local T = {}
	
	for i = 1, #p1 do
		T[i] = Callback(p1[i], i)
	end
	return T
end