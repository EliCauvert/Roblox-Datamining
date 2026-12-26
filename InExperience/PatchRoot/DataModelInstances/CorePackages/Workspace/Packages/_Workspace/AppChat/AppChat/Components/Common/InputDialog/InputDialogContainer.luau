-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local InputDialogViewModule = require(script.Parent.InputDialogView)
local UseInputDialogViewModelModule = require(script.Parent.useInputDialogViewModel)

return function(p1)
	-- upvalues: UseInputDialogViewModelModule (copy), ReactModule (copy), InputDialogViewModule (copy)
	return ReactModule.createElement(InputDialogViewModule, (UseInputDialogViewModelModule(p1)))
end