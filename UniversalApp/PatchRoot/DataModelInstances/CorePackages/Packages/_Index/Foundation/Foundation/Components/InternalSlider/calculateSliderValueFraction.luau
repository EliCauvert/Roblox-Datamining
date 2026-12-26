-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1, p2): number
	return (math.clamp((p1 - p2.Min) / (p2.Max - p2.Min), 0, 1))
end