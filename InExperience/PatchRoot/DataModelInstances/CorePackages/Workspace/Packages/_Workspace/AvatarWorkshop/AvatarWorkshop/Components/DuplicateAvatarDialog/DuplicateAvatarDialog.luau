-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local DuplicateAvatarDialogViewModule = require(script.Parent.DuplicateAvatarDialogView)
local UseDuplicateAvatarDialogViewModelModule = require(script.Parent.useDuplicateAvatarDialogViewModel)

return function(p1)
	-- upvalues: UseDuplicateAvatarDialogViewModelModule (copy), ReactModule (copy), DuplicateAvatarDialogViewModule (copy)
	return ReactModule.createElement(DuplicateAvatarDialogViewModule, (UseDuplicateAvatarDialogViewModelModule(p1)))
end