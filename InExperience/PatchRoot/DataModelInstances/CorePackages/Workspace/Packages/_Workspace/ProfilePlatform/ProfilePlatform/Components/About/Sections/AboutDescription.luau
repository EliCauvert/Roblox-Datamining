-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local LocalizationModule = require(Parent.Localization)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled

return function(p1)
	-- upvalues: FFlagTrustedFriendStarEnabled (copy), UseLocalizationFunction (copy), TextKeysModule (copy), ReactModule (copy), View (copy), FFlagProfileAboutDetailsUseSheet (copy), Text (copy)
	local TextTitleMedium: string = if FFlagTrustedFriendStarEnabled and p1.isUserProfile then "text-title-medium" else "text-heading-small"
	local UseLocalizationResult = UseLocalizationFunction({
		about = TextKeysModule.About,
		aboutHeading = { TextKeysModule.AboutDetailsHeading, name = p1.name },
		noBioYet = TextKeysModule.NoBioYet,
		bio = if FFlagTrustedFriendStarEnabled then TextKeysModule.Bio else nil
	})
	local Description = p1.description
	
	if Description == nil or Description == "" then
		Description = UseLocalizationResult.noBioYet
	end
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y gap-small align-x-left",
		LayoutOrder = p1.layoutOrder
	}, {
		AboutTitle = if FFlagProfileAboutDetailsUseSheet then if FFlagTrustedFriendStarEnabled and p1.isUserProfile then ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = `size-full-0 auto-y text-align-x-left {TextTitleMedium}`,
			Text = UseLocalizationResult.bio
		}) else nil else ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = "size-full-0 auto-y text-heading-small text-align-x-left",
			Text = if p1.name then UseLocalizationResult.aboutHeading else UseLocalizationResult.about
		}),
		AboutDescription = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
			Text = Description
		})
	})
end