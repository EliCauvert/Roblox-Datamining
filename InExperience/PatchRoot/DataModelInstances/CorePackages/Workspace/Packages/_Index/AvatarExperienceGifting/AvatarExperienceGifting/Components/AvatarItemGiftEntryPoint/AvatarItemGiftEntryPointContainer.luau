-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceGifting").Parent.React)
local AvatarItemGiftEntryPointViewModule = require(script.Parent.AvatarItemGiftEntryPointView)
local UseAvatarItemGiftEntryPointViewModelModule = require(script.Parent.useAvatarItemGiftEntryPointViewModel)

return function(p1)
	-- upvalues: UseAvatarItemGiftEntryPointViewModelModule (copy), ReactModule (copy), AvatarItemGiftEntryPointViewModule (copy)
	return ReactModule.createElement(AvatarItemGiftEntryPointViewModule, (UseAvatarItemGiftEntryPointViewModelModule(p1)))
end