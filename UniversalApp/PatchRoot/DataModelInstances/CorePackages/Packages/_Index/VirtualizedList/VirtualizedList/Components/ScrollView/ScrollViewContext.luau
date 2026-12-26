-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Object = require(Parent.LuauPolyfill).Object
local ReactModule = require(Parent.React)
local Module = {}
local Context = ReactModule.createContext(nil)

if _G.__DEV__ then
	Context.displayName = "ScrollViewContext"
end
Module.default = Context
Module.HORIZONTAL = Object.freeze({ horizontal = true })
Module.VERTICAL = Object.freeze({ horizontal = false })

return Module