-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local UseCursorFunction = require(script.Parent.Parent.Parent.Parent.Foundation).Hooks.useCursor
local MapCursorTypeModule = require(script.Parent.Parent.Parent.App.SelectionCursor.mapCursorType)

return function(p1)
	-- upvalues: UseCursorFunction (copy), MapCursorTypeModule (copy)
	return UseCursorFunction(MapCursorTypeModule(p1, true))
end