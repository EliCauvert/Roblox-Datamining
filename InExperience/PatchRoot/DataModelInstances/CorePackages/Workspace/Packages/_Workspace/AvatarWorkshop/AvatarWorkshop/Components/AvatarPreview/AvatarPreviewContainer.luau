-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local AvatarPreviewViewModule = require(script.Parent.AvatarPreviewView)
local UseAvatarPreviewViewModelModule = require(script.Parent.useAvatarPreviewViewModel)

return function(p1)
	-- upvalues: UseAvatarPreviewViewModelModule (copy), ReactModule (copy), AvatarPreviewViewModule (copy)
	return ReactModule.createElement(AvatarPreviewViewModule, (UseAvatarPreviewViewModelModule(p1)))
end