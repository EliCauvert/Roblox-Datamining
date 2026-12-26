-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Module = {}
local Parent = script.Parent
local Object = require(Parent.Parent.LuauPolyfill).Object
local InvariantFunction: (any, any) -> () = require(Parent.jsutils.invariant).invariant
local Dev = require(Parent.utilities).DEV
InvariantFunction(typeof(Dev) == "boolean", (tostring(Dev)))
local ContextModule = require(script.context)
Module.ApolloProvider = ContextModule.ApolloProvider
Module.ApolloConsumer = ContextModule.ApolloConsumer
Module.getApolloContext = ContextModule.getApolloContext
Module.resetApolloContext = ContextModule.resetApolloContext
Object.assign(Module, (require(script.hooks)))
local ParserModule = require(script.parser)
Module.DocumentType = ParserModule.DocumentType
Module.operationName = ParserModule.operationName
Module.parser = ParserModule.parser
Object.assign(Module, (require(script.types.types)))

return Module