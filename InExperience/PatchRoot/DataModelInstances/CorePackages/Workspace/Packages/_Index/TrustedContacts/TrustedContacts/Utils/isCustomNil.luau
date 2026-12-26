-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1): boolean
	return p1 == nil or (p1 == "" or (p1 == -1 or typeof(p1) == "table" and next(p1) == nil))
end