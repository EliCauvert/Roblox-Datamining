-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local GraphQLModule = require(Parent.GraphQL)
local PromiseModule = require(Parent.Promise)
local Object = require(Parent.LuauPolyfill).Object
local Fetch = require(Parent.Fetch).fetch
local _ = require(Parent.DataLoader)
local ResponseModule = require(script.Parent.Response)
local GraphqlModule = require(script.Parent.graphql)
local TypeDefs = GraphqlModule.typeDefs
local Resolvers = GraphqlModule.resolvers
local DataLoaders = GraphqlModule.dataLoaders
local BuildTypeResolverModule = require(script.Parent.schemaUtils.buildTypeResolver)
local BuildRootValueModule = require(script.Parent.schemaUtils.buildRootValue)
local BuildFieldResolverModule = require(script.Parent.schemaUtils.buildFieldResolver)
local AddMockResolversModule = require(script.Parent.schemaUtils.addMockResolvers)
local GetFFlagUserProfilesDataLoaderEnabledFunction = require(Parent.SharedFlags).getFFlagUserProfilesDataLoaderEnabled
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: GraphQLModule (copy), TypeDefs (copy), Resolvers (copy), AddMockResolversModule (copy), BuildRootValueModule (copy), BuildTypeResolverModule (copy), BuildFieldResolverModule (copy), Fetch (copy), GetFFlagUserProfilesDataLoaderEnabledFunction (copy), Object (copy), DataLoaders (copy), Module (copy)
	local Data = { port = if p1.port then p1.port else 4000 }
	local Enabled = false
	local v1 = nil
	
	if not p1.typeDefs then
		Enabled, v18 = pcall(function()
			return require(script.Parent.compiled_schema)
		end)
	end
	if Enabled and v1 then
		Data.schema = GraphQLModule.buildASTSchema(v1, { assumeValid = true, assumeValidSDL = true })
	else
		Data.schema = GraphQLModule.buildSchema(if p1.typeDefs then p1.typeDefs else TypeDefs)
	end
	local Resolvers1 = if p1.resolvers then p1.resolvers else Resolvers
	
	if type(p1.mockResolvers) == "table" then
		Resolvers1 = AddMockResolversModule(Resolvers1, p1.mockResolvers)
	end
	Data.rootValue = BuildRootValueModule(Resolvers1)
	Data.typeResolver = BuildTypeResolverModule(Resolvers1)
	Data.fieldResolver = BuildFieldResolverModule(Resolvers1)
	Data.fetchImpl = if p1.fetchImpl then p1.fetchImpl else Fetch
	
	if GetFFlagUserProfilesDataLoaderEnabledFunction() then
		Data.clientLoaders = Object.assign({}, { userProfiles = DataLoaders.userProfilesDataLoader.new() }, p1.dataLoaderInitializers or {})
	end
	setmetatable(Data, Module)
	
	return Data
end

function Module.fetchLocal(p1, p2)
	-- upvalues: HttpService (copy), PromiseModule (copy), GraphQLModule (copy), GetFFlagUserProfilesDataLoaderEnabledFunction (copy), Object (copy), ResponseModule (copy)
	local Data = if p2 then HttpService:JSONDecode(p2.body) else {}
	local T = {}
	
	return PromiseModule.new(function(Callback, _)
		-- upvalues: GraphQLModule (upval), p1 (copy), Data (copy), GetFFlagUserProfilesDataLoaderEnabledFunction (upval), Object (upval), T (copy), ResponseModule (upval)
		GraphQLModule.graphql({
			schema = p1.schema,
			source = Data.query or Data.mutation,
			rootValue = p1.rootValue,
			contextValue = {
				fetchImpl = p1.fetchImpl,
				dataLoaders = if GetFFlagUserProfilesDataLoaderEnabledFunction() then Object.assign({}, T, p1.clientLoaders) else T
			},
			typeResolver = p1.typeResolver,
			fieldResolver = p1.fieldResolver,
			variableValues = Data.variables
		}):andThen(function(Result)
			-- upvalues: Callback (copy), ResponseModule (upval)
			Callback(ResponseModule.new(Result))
		end)
	end)
end

return Module