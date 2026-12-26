-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local PlusSubscribeBannerModule = require(Parent.AvatarExperienceCommon.PlusSubscribeBanner)
local TextKeysModule = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), TextKeysModule (copy), ReactModule (copy), PlusSubscribeBannerModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		unlockBanner = TextKeysModule.ProfileFramesUnlockBanner,
		subscribe = TextKeysModule.Subscribe
	})
	
	return ReactModule.createElement(PlusSubscribeBannerModule, {
		showPlusIcon = true,
		testId = "FramesPlusUpsellBar",
		message = UseLocalizationResult.unlockBanner,
		actionText = p1.actionText or UseLocalizationResult.subscribe,
		onActivated = p1.onSubscribeActivated,
		LayoutOrder = p1.layoutOrder
	})
end