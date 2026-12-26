-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ApolloPresence = script:FindFirstAncestor("ApolloPresence")
local Parent = ApolloPresence.Parent
local Fragments = require(Parent.ApolloLocalState).fragments
local CryoModule = require(Parent.Cryo)
local FormattersModule = require(ApolloPresence.Formatters)

return function(p1, p2)
	-- upvalues: CryoModule (copy), FormattersModule (copy), Fragments (copy)
	return (p1.cache:writeFragment({
		data = CryoModule.Dictionary.join({ __typename = "UserPresence" }, FormattersModule.formatUserPresence(p2)),
		fragment = Fragments.userPresenceAllFields
	}))
end