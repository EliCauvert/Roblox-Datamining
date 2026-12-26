-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent
local StandardBreakpointsModule = require(Parent.CommonConfigs.StandardBreakpoints)
local InputModeModule = require(Parent.InputMode)

return function(Vector, Touch): boolean
	-- upvalues: StandardBreakpointsModule (copy), InputModeModule (copy)
	local IsXBelow = Vector.X < Vector.Y
	
	return Vector.X <= StandardBreakpointsModule.sizes[StandardBreakpointsModule.Enum.Small].maxWidth and (IsXBelow and Touch == InputModeModule.Enum.Touch)
end