-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local InputTypeModule = require(Parent.Parent.Enums.InputType)
local UseInputTypeModule = require(Parent.useInputType)

return function(): boolean
	-- upvalues: UseInputTypeModule (copy), InputTypeModule (copy)
	return UseInputTypeModule() == InputTypeModule.MouseAndKeyboard
end