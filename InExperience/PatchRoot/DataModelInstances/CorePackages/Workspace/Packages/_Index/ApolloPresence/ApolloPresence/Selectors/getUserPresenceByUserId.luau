-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Fragments = require(script:FindFirstAncestor("ApolloPresence").Parent.ApolloLocalState).fragments

return function(p1, p2)
	-- upvalues: Fragments (copy)
	return (p1.cache:readFragment({
		id = p1.cache:identify({ __typename = "UserPresence", id = p2.userId }),
		fragment = Fragments.userPresenceAllFields
	}))
end