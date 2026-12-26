-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Module = {}
local Parent = script.Parent.Parent
local Object = require(Parent.Parent.LuauPolyfill).Object
local InvariantFunction: (any, any) -> () = require(Parent.jsutils.invariant).invariant
local Dev = require(Parent.utilities).DEV
InvariantFunction(typeof(Dev) == "boolean", (tostring(Dev)))
Module.empty = require(script.empty).empty
Module.from = require(script.from).from
Module.split = require(script.split).split
Module.concat = require(script.concat).concat
Module.execute = require(script.execute).execute
Module.ApolloLink = require(script.ApolloLink).ApolloLink
Object.assign(Module, (require(script.types)))

return Module