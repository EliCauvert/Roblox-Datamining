-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(p1)
	-- upvalues: FFlagTrustedFriendStarEnabled (copy), FFlagProfileAboutDetailsUseSheet (copy), UseLocalizationFunction (copy), TextKeysModule (copy), ReactModule (copy), View (copy), Text (copy)
	local TextTitleMedium: string = if FFlagTrustedFriendStarEnabled and FFlagProfileAboutDetailsUseSheet and p1.isUserProfile then "text-title-medium" else "text-heading-small"
	local UseLocalizationResult = UseLocalizationFunction({
		previousNames = TextKeysModule.PreviousNames,
		noPreviousName = TextKeysModule.NoPreviousName
	})
	
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y gap-small align-x-left",
		LayoutOrder = p1.layoutOrder
	}, {
		Title = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = `size-full-0 auto-y text-align-x-left {TextTitleMedium}`,
			Text = UseLocalizationResult.previousNames
		}),
		Content = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "auto-y size-full-0 text-align-x-left text-body-medium text-wrap",
			RichText = true,
			Text = if p1.nameHistory and #p1.nameHistory ~= 0 then table.concat(p1.nameHistory, ", ") else UseLocalizationResult.noPreviousName
		})
	})
end