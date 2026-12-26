-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return (setmetatable({ __NULL_IDENTIFIER__ = "__GRAPHQL_NULL_OBJECT__" }, {
	__metatable = false,
	__newindex = function(_, p1, _)
		error(("%q (%s) is not a valid member of %s"):format(tostring(p1), typeof(p1), "null"), 2)
	end,
	__tostring = function(): string
		return "null"
	end
}))