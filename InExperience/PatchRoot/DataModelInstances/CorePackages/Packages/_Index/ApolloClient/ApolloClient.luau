-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {}
local Object = require(script.Parent.LuauPolyfill).Object
local CoreModule = require(script.core)
Object.assign(Module, CoreModule)
Module.None = CoreModule.None
Object.assign(Module, (require(script.react)))

return Module