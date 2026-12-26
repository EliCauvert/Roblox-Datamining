-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local NameAvatarDialogViewModule = require(script.Parent.NameAvatarDialogView)
local UseNameAvatarDialogViewModelModule = require(script.Parent.useNameAvatarDialogViewModel)

return function(p1)
	-- upvalues: UseNameAvatarDialogViewModelModule (copy), ReactModule (copy), NameAvatarDialogViewModule (copy)
	return ReactModule.createElement(NameAvatarDialogViewModule, (UseNameAvatarDialogViewModelModule(p1)))
end