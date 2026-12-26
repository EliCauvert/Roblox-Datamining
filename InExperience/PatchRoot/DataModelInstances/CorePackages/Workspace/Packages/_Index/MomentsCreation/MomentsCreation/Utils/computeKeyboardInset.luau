-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1, p2, p3, p4, MaxValue: number): number
	return if p1 and p2 then math.clamp(p4 - p3, 0, MaxValue) else 0
end