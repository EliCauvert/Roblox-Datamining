-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Object = require(script:FindFirstAncestor("GraphQLServer").Parent.LuauPolyfill).Object

return function(p1, p2)
	-- upvalues: Object (copy)
	local AssignResult = Object.assign({}, p1, p2)
	local AssignResult1 = Object.assign({}, p1.Query or {}, p2.Query or {})
	Object.assign(AssignResult, {
		Query = AssignResult1,
		Mutation = Object.assign({}, p1.Mutation or {}, p2.Mutation or {})
	})
	
	return AssignResult
end