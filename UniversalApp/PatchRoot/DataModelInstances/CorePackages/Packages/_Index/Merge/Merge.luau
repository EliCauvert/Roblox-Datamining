-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Object = require(script.Parent.LuauPolyfill).Object
local Module = {}
Object.assign(Module, (require(script["merge-resolvers"])))
Object.assign(Module, (require(script["typedefs-mergers"])))
Object.assign(Module, (require(script.extensions)))

return Module