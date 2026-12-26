-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local _ = require(script.Parent.Types)
local Context = ReactModule.createContext(nil)
Context.displayName = "WidgetsContext"

return Context