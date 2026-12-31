local Parent = script:FindFirstAncestor("RobloxApolloClient").Parent
local ApolloClientModule = require(Parent.ApolloClient)
local _ = require(Parent.GraphQLServer.ServerTypes)
local FFlagRobloxApolloClientLazyGraphQLServerModule = require(script.Parent.Flags.FFlagRobloxApolloClientLazyGraphQLServer)
local GraphQLServer = if FFlagRobloxApolloClientLazyGraphQLServerModule then nil else require(Parent.GraphQLServer).GraphQLServer
local ApolloClient = ApolloClientModule.ApolloClient
local HttpLink = ApolloClientModule.HttpLink
local InMemoryCache = ApolloClientModule.InMemoryCache
local TypePolicies = require(Parent.ApolloLocalState).typePolicies

function initalizeApolloClient(p1)
	-- upvalues: FFlagRobloxApolloClientLazyGraphQLServerModule (copy), HttpLink (copy), Parent (copy), GraphQLServer (copy), InMemoryCache (copy), TypePolicies (copy), ApolloClient (copy)
	local NewHttpLink = nil
	if FFlagRobloxApolloClientLazyGraphQLServerModule then
		local NewResult = nil
		NewHttpLink = HttpLink.new({
			uri = "/api",
			fetch = function(_, p2)
				-- upvalues: NewResult (ref), Parent (upval), p1 (copy)
				if not NewResult then
					NewResult = require(Parent.GraphQLServer).GraphQLServer.new(p1)
				end
				return NewResult:fetchLocal(p2)
			end
		})
	else
		local NewGraphQLServer = GraphQLServer.new(p1)
		NewHttpLink = HttpLink.new({
			uri = "/api",
			fetch = function(_, p2)
				-- upvalues: NewGraphQLServer (copy)
				return NewGraphQLServer:fetchLocal(p2)
			end
		})
	end
	return (ApolloClient.new({
		link = NewHttpLink,
		cache = InMemoryCache.new({ typePolicies = TypePolicies })
	}))
end

return initalizeApolloClient