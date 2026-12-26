-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local LoggerModule = require(Foundation.Utility.Logger)
local ReactModule = require(Parent.React)
local _ = require(Foundation.Enums.CursorType)
local _ = require(Foundation.Components.Types)

return (ReactModule.createContext({
	refCache = {},
	setMountedCursors = function(_)
		-- upvalues: LoggerModule (copy)
		LoggerModule:warning("No Cursor Provider found")
	end,
	getCursor = function(_)
		-- upvalues: LoggerModule (copy)
		LoggerModule:warning("No Cursor Provider found")
	end
}))