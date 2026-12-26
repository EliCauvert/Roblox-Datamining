-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ConstantsModule = require(script.constants)

return {
	EmojiWrapper = require(script.Components.EmojiWrapper),
	AboutVerifiedBadgeModal = require(script.Components.AboutVerifiedBadgeModal),
	installReducer = require(script.installReducer),
	emoji = {
		verified = ConstantsModule.VERIFIED_EMOJI,
		premium = ConstantsModule.PREMIUM_EMOJI
	},
	appendVerifiedBadge = require(script.Utils.appendVerifiedBadge),
	appendPremiumBadge = require(script.Utils.appendPremiumBadge),
	isCreatorOfGameVerified = require(script.Utils.isCreatorOfGameVerified)
}