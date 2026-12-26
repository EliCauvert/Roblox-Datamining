-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(A: number): string
	return string.format("%01d:%02d", math.floor(A / 60), (math.floor(A % 60)))
end