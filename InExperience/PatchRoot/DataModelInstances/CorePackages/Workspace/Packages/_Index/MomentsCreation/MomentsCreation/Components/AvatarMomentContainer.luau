-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("MomentsCreation").Parent.React)
local AvatarMomentViewModule = require(script.Parent.AvatarMomentView)
local UseAvatarMomentViewModelModule = require(script.Parent.useAvatarMomentViewModel)

return function(p1)
	-- upvalues: UseAvatarMomentViewModelModule (copy), ReactModule (copy), AvatarMomentViewModule (copy)
	return ReactModule.createElement(AvatarMomentViewModule, (UseAvatarMomentViewModelModule(p1)))
end