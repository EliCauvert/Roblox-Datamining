local Object = require(script.Parent.Parent.Parent.LuauPolyfill).Object
local Module = {}
Object.assign(Module, require(script.Parent.Parent.matches))
Object.assign(Module, require(script.Parent.Parent["get-node-text"]))
Object.assign(Module, require(script.Parent.Parent["query-helpers"]))
Object.assign(Module, require(script.Parent.Parent.config))

return Module