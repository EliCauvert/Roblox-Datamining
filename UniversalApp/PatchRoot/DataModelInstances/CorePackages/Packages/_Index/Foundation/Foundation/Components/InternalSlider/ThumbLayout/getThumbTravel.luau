-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1: number, Scale, p2)
	local A = 1 - (if p2 then p1 else p1 - 1) * Scale
	
	return if A > 0 then A else nil
end