-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(Scale, A: number): number
	local B = 10 ^ A
	
	return math.floor(Scale * B + 0.5) / B
end