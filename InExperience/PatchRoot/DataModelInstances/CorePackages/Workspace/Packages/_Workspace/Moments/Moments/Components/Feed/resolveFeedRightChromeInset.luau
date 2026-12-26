-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1, p2: number, p3: number): number
	return if p2 == nil then math.max(p1.right, p3) else math.max(p1.right, p2)
end