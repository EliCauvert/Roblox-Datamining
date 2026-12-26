-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ApolloPresence = script:FindFirstAncestor("ApolloPresence")
local Fragments = require(ApolloPresence.Parent.ApolloLocalState).fragments
local FormattersModule = require(ApolloPresence.Formatters)

return function(p1, p2)
	-- upvalues: Fragments (copy), FormattersModule (copy)
	return (p1.cache:writeFragment({
		id = p1.cache:identify({ __typename = "UserPresence", id = p2.id }),
		fragment = Fragments.userPresenceAllFields,
		data = FormattersModule.formatUserPresence(p2)
	}))
end