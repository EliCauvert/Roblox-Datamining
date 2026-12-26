-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local BuilderIconsModule = require(Parent.BuilderIcons)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local FFlagProfileAboutDetailsUseSheet = require(Parent.SharedFlags).FFlagProfileAboutDetailsUseSheet
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local Text = FoundationModule.Text
local View = FoundationModule.View
local Icon = FoundationModule.Icon
local InputSize = FoundationModule.Enums.InputSize
local IconVariant = FoundationModule.Enums.IconVariant
local CircleI = BuilderIconsModule.Icon.CircleI
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(p1)
	-- upvalues: FFlagTrustedFriendStarEnabled (copy), FFlagProfileAboutDetailsUseSheet (copy), UseLocalizationFunction (copy), TextKeysModule (copy), ReactModule (copy), View (copy), Text (copy), Icon (copy), CircleI (copy), InputSize (copy), IconVariant (copy)
	local TextTitleMedium: string = if FFlagTrustedFriendStarEnabled and FFlagProfileAboutDetailsUseSheet and p1.isUserProfile then "text-title-medium" else "text-heading-small"
	
	if not p1.joinDateTime or p1.joinDateTime == "" then
		return nil
	end
	local Match: string? = string.match(p1.joinDateTime, "^(%d%d%d%d)")
	
	if Match then
		local UseLocalizationResult = UseLocalizationFunction({
			statistics = TextKeysModule.Statistics,
			joinedInYear = { TextKeysModule.JoinedInYear, year = Match }
		})
		
		return ReactModule.createElement(View, {
			tag = "col size-full-0 auto-y gap-small align-x-left",
			LayoutOrder = p1.layoutOrder
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = `size-full-0 auto-y text-align-x-left {TextTitleMedium}`,
				Text = UseLocalizationResult.statistics
			}),
			Content = ReactModule.createElement(View, {
				tag = "auto-xy size-0 row align-y-center gap-xsmall",
				LayoutOrder = p1.layoutOrder
			}, {
				Icon = ReactModule.createElement(Icon, {
					LayoutOrder = 1,
					name = CircleI,
					size = InputSize.XSmall,
					variant = IconVariant.Filled
				}),
				Text = ReactModule.createElement(Text, {
					LayoutOrder = 2,
					tag = "auto-xy size-0 text-align-x-left text-body-medium",
					Text = UseLocalizationResult.joinedInYear
				})
			})
		})
	else
		return nil
	end
end