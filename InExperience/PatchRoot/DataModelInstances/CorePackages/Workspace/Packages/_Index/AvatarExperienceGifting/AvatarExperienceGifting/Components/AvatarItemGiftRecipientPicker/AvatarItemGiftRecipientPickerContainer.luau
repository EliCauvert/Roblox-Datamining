-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local ReactModule = require(AvatarExperienceGifting.Parent.React)
local _ = require(AvatarExperienceGifting.Types.GiftSendFlowNavigationOverrides)
local AvatarItemGiftRecipientPickerViewModule = require(script.Parent.AvatarItemGiftRecipientPickerView)
local UseAvatarItemGiftRecipientPickerViewModelModule = require(script.Parent.useAvatarItemGiftRecipientPickerViewModel)

return function(p1)
	-- upvalues: UseAvatarItemGiftRecipientPickerViewModelModule (copy), ReactModule (copy), AvatarItemGiftRecipientPickerViewModule (copy)
	return ReactModule.createElement(AvatarItemGiftRecipientPickerViewModule, (UseAvatarItemGiftRecipientPickerViewModelModule(p1.navigationOverrides)))
end