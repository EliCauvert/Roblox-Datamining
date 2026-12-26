-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return {
	isNonNullObject = function(p1): boolean
		return p1 ~= nil and type(p1) == "table"
	end
}