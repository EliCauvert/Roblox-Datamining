-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local InvariantFunction = require(Parent.jsutils.invariant).invariant
local GetApolloContextFunction = require(Parent.react.context).getApolloContext
local _ = require(Parent.core)

function useApolloClient()
	-- upvalues: ReactModule (copy), GetApolloContextFunction (copy), InvariantFunction (copy)
	local Client = ReactModule.useContext(GetApolloContextFunction()).client
	InvariantFunction(Client, "No Apollo Client instance can be found. Please ensure that you have called `ApolloProvider` higher up in your tree.")
	
	return Client
end

return { useApolloClient = useApolloClient }