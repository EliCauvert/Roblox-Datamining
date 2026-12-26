-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Types.GiftSendFlowNavigationOverrides)

return {
	["jest.config"] = script["jest.config"],
	Components = {
		AvatarItemGiftEntryPoint = require(script.Components.AvatarItemGiftEntryPoint.AvatarItemGiftEntryPointContainer),
		AvatarItemGiftRecipientPicker = require(script.Components.AvatarItemGiftRecipientPicker.AvatarItemGiftRecipientPickerContainer),
		AvatarItemGiftReviewSheet = require(script.Components.AvatarItemGiftReviewSheet.AvatarItemGiftReviewSheetContainer)
	},
	Hooks = {
		useAvatarItemGiftEligibility = require(script.Hooks.useAvatarItemGiftEligibility)
	},
	Utils = {}
}