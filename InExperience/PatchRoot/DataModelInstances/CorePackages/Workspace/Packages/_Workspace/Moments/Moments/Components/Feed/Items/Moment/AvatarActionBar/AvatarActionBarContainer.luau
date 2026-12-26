-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local AvatarActionBarModule = require(script.Parent.AvatarActionBar)
local UseAvatarActionBarViewModelModule = require(script.Parent.useAvatarActionBarViewModel)

return ReactModule.memo(function(p1)
	-- upvalues: UseAvatarActionBarViewModelModule (copy), ReactModule (copy), AvatarActionBarModule (copy)
	return ReactModule.createElement(AvatarActionBarModule, (UseAvatarActionBarViewModelModule(p1)))
end)