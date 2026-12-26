-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Object = require(script:FindFirstAncestor("GraphQLServer").Parent.LuauPolyfill).Object

return function(p1)
	-- upvalues: Object (copy)
	return (Object.assign({}, p1.Query or {}, p1.Mutation or {}))
end