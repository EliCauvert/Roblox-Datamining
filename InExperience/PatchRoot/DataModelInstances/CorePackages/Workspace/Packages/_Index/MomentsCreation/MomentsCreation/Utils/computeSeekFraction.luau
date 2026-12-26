-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1, p2, p3: number): number
	return if p3 <= 0 then 0 else math.clamp((p1 - p2) / p3, 0, 1)
end