-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(A: number, B: number): number
	return if A == nil then B or 0 elseif B == nil then A or 0 else 1 - (1 - A) * (1 - B)
end