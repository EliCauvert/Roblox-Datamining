-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1, p2, p3, p4, p5): boolean
	return not p1 and (if p5 then not (p2 == nil or p2 <= p3 or p4 <= p3) else false)
end