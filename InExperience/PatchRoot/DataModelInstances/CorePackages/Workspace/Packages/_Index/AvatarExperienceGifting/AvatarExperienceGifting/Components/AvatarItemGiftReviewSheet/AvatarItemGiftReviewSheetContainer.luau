-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local ReactModule = require(AvatarExperienceGifting.Parent.React)
local _ = require(AvatarExperienceGifting.Types.GiftSendFlowNavigationOverrides)
local AvatarItemGiftReviewSheetPlaceholderViewModule = require(script.Parent.AvatarItemGiftReviewSheetPlaceholderView)
local UseAvatarItemGiftReviewSheetViewModelModule = require(script.Parent.useAvatarItemGiftReviewSheetViewModel)

return function(p1)
	-- upvalues: UseAvatarItemGiftReviewSheetViewModelModule (copy), ReactModule (copy), AvatarItemGiftReviewSheetPlaceholderViewModule (copy)
	return ReactModule.createElement(AvatarItemGiftReviewSheetPlaceholderViewModule, (UseAvatarItemGiftReviewSheetViewModelModule(p1.navigationOverrides)))
end