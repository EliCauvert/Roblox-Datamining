-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1: number, p2, Scale: number): boolean
	local A = p2 - Scale * 2
	
	return p1 > 0 and A > 0 and A < p1
end