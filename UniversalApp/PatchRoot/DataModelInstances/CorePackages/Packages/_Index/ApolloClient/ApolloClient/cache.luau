-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Module = {}
local Parent = script.Parent
local Object = require(Parent.Parent.LuauPolyfill).Object
local InvariantFunction: (any, any) -> () = require(Parent.jsutils.invariant).invariant
local Dev = require(script.Parent.utilities).DEV
InvariantFunction(typeof(Dev) == "boolean", Dev)
Module.ApolloCache = require(script.core.cache).ApolloCache
local _ = require(script.core.types.Cache)
local _ = require(script.core.types.DataProxy)
Module.MissingFieldError = require(script.core.types.common).MissingFieldError
local StoreUtilsModule = require(script.Parent.utilities.graphql.storeUtils)
Module.isReference = StoreUtilsModule.isReference
Module.makeReference = StoreUtilsModule.makeReference
Module.EntityStore = require(script.inmemory.entityStore).EntityStore
Module.fieldNameFromStoreName = require(script.inmemory.helpers).fieldNameFromStoreName
Module.InMemoryCache = require(script.inmemory.inMemoryCache).InMemoryCache
local ReactiveVarsModule = require(script.inmemory.reactiveVars)
Module.makeVar = ReactiveVarsModule.makeVar
Module.cacheSlot = ReactiveVarsModule.cacheSlot
local PoliciesModule = require(script.inmemory.policies)
Module.defaultDataIdFromObject = PoliciesModule.defaultDataIdFromObject
Module.Policies = PoliciesModule.Policies
Module.None = PoliciesModule.None
Module.canonicalStringify = require(script.inmemory["object-canon"]).canonicalStringify
Object.assign(Module, (require(script.inmemory.types)))

return Module