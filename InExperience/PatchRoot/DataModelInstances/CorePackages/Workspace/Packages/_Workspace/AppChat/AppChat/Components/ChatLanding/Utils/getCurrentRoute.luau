-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1)
	while p1 and p1.index and p1.routes do
		p1 = p1.routes[p1.index]
	end
	return p1
end