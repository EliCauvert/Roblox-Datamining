-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Object = require(script.Parent.Parent.LuauPolyfill).Object
local Module = {}
Object.assign(Module, (require(script.arguments)))
Object.assign(Module, (require(script.directives)))
Object.assign(Module, (require(script["enum-values"])))
Object.assign(Module, (require(script.enum)))
Object.assign(Module, (require(script.fields)))
Object.assign(Module, (require(script["input-type"])))
Object.assign(Module, (require(script.interface)))
Object.assign(Module, (require(script["merge-named-type-array"])))
Object.assign(Module, (require(script["merge-nodes"])))
Object.assign(Module, (require(script["merge-typedefs"])))
Object.assign(Module, (require(script.scalar)))
Object.assign(Module, (require(script.type)))
Object.assign(Module, (require(script.union)))
Object.assign(Module, (require(script.utils)))

return Module