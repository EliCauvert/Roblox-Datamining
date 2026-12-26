-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local InputTypeConstants = require(Parent.InputType).InputTypeConstants
local GetInputGroupFunction = require(Parent.InputType).getInputGroup

return function(p1): boolean
	-- upvalues: GetInputGroupFunction (copy), InputTypeConstants (copy)
	return GetInputGroupFunction(p1) == InputTypeConstants.Gamepad
end