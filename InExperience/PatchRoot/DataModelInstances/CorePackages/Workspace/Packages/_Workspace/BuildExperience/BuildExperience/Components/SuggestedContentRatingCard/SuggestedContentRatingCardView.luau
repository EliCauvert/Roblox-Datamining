-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local Button = FoundationModule.Button
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FillBehavior = FoundationModule.Enums.FillBehavior
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), FoundationModule (copy), ReactModule (copy), View (copy), Icon (copy), IconName (copy), Text (copy), Button (copy), InputSize (copy), ButtonVariant (copy), FillBehavior (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		accept = LocalizationStringsModule.PUBLISH_SUGGESTED_RATING_ACCEPT,
		body = LocalizationStringsModule.PUBLISH_SUGGESTED_RATING_BODY,
		title = {
			LocalizationStringsModule.PUBLISH_SUGGESTED_RATING_TITLE,
			displayName = p1.displayName
		}
	})
	
	return ReactModule.createElement(View, {
		tag = "col gap-large size-full-0 auto-y padding-large stroke-standard stroke-default radius-large",
		testId = "SuggestedContentRatingCard",
		LayoutOrder = p1.layoutOrder
	}, {
		Content = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "col gap-xxsmall size-full-0 auto-y"
		}, {
			Title = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "row align-y-center gap-small size-full-0 auto-y"
			}, {
				Icon = ReactModule.createElement(Icon, {
					LayoutOrder = 1,
					name = IconName.Megaphone,
					style = FoundationModule.Hooks.useTokens().Color.Content.Emphasis
				}),
				Label = ReactModule.createElement(Text, {
					LayoutOrder = 2,
					tag = "fill auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
					Text = UseLocalizationResult.title
				})
			}),
			Body = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
				Text = UseLocalizationResult.body
			})
		}),
		Actions = ReactModule.createElement(View, { LayoutOrder = 2, tag = "row size-full-0 auto-y" }, {
			Accept = ReactModule.createElement(Button, {
				testId = "SuggestedContentRatingCard.Accept",
				text = UseLocalizationResult.accept,
				size = InputSize.Small,
				variant = ButtonVariant.SoftEmphasis,
				fillBehavior = FillBehavior.Fill,
				isLoading = p1.isAccepting,
				onActivated = p1.onAccept
			})
		})
	})
end