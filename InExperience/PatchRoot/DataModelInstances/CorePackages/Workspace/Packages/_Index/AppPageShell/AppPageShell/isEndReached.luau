-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1: number, p2: number, p3: number, p4): boolean
	return not (p3 <= 0 or p2 <= 0) and p3 - (p1 + p2) <= (p4 or 0)
end