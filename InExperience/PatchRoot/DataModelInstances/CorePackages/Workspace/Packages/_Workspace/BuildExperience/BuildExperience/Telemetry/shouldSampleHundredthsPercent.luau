-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(A: number): boolean
	return not (A <= 0) and (A >= 10000 or math.random(1, 10000) <= A)
end