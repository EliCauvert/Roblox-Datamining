-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local MergeTypeDefsFunction = require(Parent.GraphqlToolsMerge).mergeTypeDefs
local GraphQLModule = require(Parent.GraphQL)
local LuaTypeDefsModule = require(script.luaTypeDefs)

return {
	typeDefs = "",
	generateTypeDefs = function()
		-- upvalues: MergeTypeDefsFunction (copy), LuaTypeDefsModule (copy), GraphQLModule (copy)
		return (GraphQLModule.print((MergeTypeDefsFunction(LuaTypeDefsModule))))
	end,
	resolvers = require(script.resolvers),
	generatedTypes = require(script.generatedTypes),
	dataLoaders = require(script.dataLoaders),
	mocks = require(script.mocks)
}