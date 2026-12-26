-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	isIteratableObject = function(p1): boolean
		return typeof(p1) == "table" and (next(p1) == nil or #p1 ~= 0)
	end
}