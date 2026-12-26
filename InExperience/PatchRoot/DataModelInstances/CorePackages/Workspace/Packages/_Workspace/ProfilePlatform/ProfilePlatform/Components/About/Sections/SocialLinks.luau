-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local View = FoundationModule.View
local Text = FoundationModule.Text
local Button = FoundationModule.Button
local InputSize = FoundationModule.Enums.InputSize
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local Config = {
	x = "icons/brands/x",
	facebook = "icons/brands/facebook",
	youtube = "icons/brands/youtube",
	twitch = "icons/brands/twitch",
	guilded = "icons/brands/guilded"
}
local List = {
	"facebook",
	"x",
	"youtube",
	"twitch",
	"guilded"
}

return function(p1)
	-- upvalues: FFlagTrustedFriendStarEnabled (copy), FFlagProfileAboutDetailsUseSheet (copy), UseLocalizationFunction (copy), TextKeysModule (copy), List (copy), ReactModule (copy), Button (copy), Config (copy), InputSize (copy), ButtonVariant (copy), View (copy), Text (copy)
	local TextTitleMedium: string = if FFlagTrustedFriendStarEnabled and FFlagProfileAboutDetailsUseSheet and p1.isUserProfile then "text-title-medium" else "text-heading-small"
	local UseLocalizationResult = UseLocalizationFunction({
		socialLinks = TextKeysModule.SocialLinks,
		noSocialLink = TextKeysModule.NoSocialLink
	})
	local Elements = {}
	
	if p1.socialLinks then
		for LayoutOrder, Value in ipairs(List) do
			local SocialLink = p1.socialLinks[Value]
			
			if SocialLink and SocialLink.target then
				Elements[Value] = ReactModule.createElement(Button, {
					Selectable = false,
					tag = "auto-y size-full-0 padding-left-small padding-right-small no-hover",
					LayoutOrder = LayoutOrder,
					text = SocialLink.target,
					icon = Config[Value],
					size = InputSize.Small,
					variant = ButtonVariant.Utility,
					onActivated = function() end
				})
			end
		end
	end
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y gap-small align-x-left",
		LayoutOrder = p1.layoutOrder
	}, {
		SocialLinksTitle = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = `size-full-0 auto-y text-align-x-left {TextTitleMedium}`,
			Text = UseLocalizationResult.socialLinks
		}),
		LinksContainer = if p1.socialLinks then ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "row wrap size-full-0 auto-xy gap-small align-x-left"
		}, Elements) else ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "auto-y size-full-0 text-align-x-left text-body-medium",
			Text = UseLocalizationResult.noSocialLink
		})
	})
end