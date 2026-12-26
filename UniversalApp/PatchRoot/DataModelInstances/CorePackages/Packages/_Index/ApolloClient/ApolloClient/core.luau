-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local Object = require(Parent1.LuauPolyfill).Object
local Dev = require(Parent.utilities).DEV
local ApolloClientModule = require(script.ApolloClient)
local ApolloClient = ApolloClientModule.ApolloClient
local MergeOptions = ApolloClientModule.mergeOptions
local ObservableQueryModule = require(script.ObservableQuery)
local ApplyNextFetchPolicy = ObservableQueryModule.applyNextFetchPolicy
local ObservableQuery = ObservableQueryModule.ObservableQuery
local _ = require(script.watchQueryOptions)
local Module = {
	ApolloClient = ApolloClient,
	mergeOptions = MergeOptions,
	applyNextFetchPolicy = ApplyNextFetchPolicy,
	ObservableQuery = ObservableQuery,
	NetworkStatus = require(script.networkStatus).NetworkStatus
}
Object.assign(Module, (require(script.types)))
local _ = require(script.LocalState)
local ErrorsModule = require(script.Parent.errors)
Module.isApolloError = ErrorsModule.isApolloError
Module.ApolloError = ErrorsModule.ApolloError
local CacheModule = require(script.Parent.cache)
Module.ApolloCache = CacheModule.ApolloCache
Module.defaultDataIdFromObject = CacheModule.defaultDataIdFromObject
Module.InMemoryCache = CacheModule.InMemoryCache
Module.MissingFieldError = CacheModule.MissingFieldError
Module.makeVar = CacheModule.makeVar
Module.None = CacheModule.None
Object.assign(Module, (require(script.Parent.cache.inmemory.types)))
Object.assign(Module, (require(script.Parent.link.core)))
Object.assign(Module, (require(script.Parent.link.http)))
local UtilsModule = require(script.Parent.link.utils)
Module.fromError = UtilsModule.fromError
Module.toPromise = UtilsModule.toPromise
Module.fromPromise = UtilsModule.fromPromise
Module.throwServerError = UtilsModule.throwServerError
local UtilitiesModule = require(script.Parent.utilities)
Module.Observable = UtilitiesModule.Observable
Module.isReference = UtilitiesModule.isReference
Module.makeReference = UtilitiesModule.makeReference
Module.NULL = UtilitiesModule.NULL
local SetVerbosityFunction: (any) -> () = require(Parent.jsutils.invariant).setVerbosity
Module.setLogVerbosity = SetVerbosityFunction
SetVerbosityFunction(if Dev then "log" else "silent")
local GraphQLTagModule = require(Parent1.GraphQLTag)
Module.gql = GraphQLTagModule.default
Module.resetCaches = GraphQLTagModule.resetCaches
Module.disableFragmentWarnings = GraphQLTagModule.disableFragmentWarnings
Module.enableExperimentalFragmentVariables = GraphQLTagModule.enableExperimentalFragmentVariables
Module.disableExperimentalFragmentVariables = GraphQLTagModule.disableExperimentalFragmentVariables

return Module