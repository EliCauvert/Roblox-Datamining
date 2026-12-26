-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(A: number, B: number): boolean
	return if A == B then A ~= 0 or 1 / A == 1 / B else A ~= A and B ~= B
end