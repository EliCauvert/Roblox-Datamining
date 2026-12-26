-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local ReactModule = require(Parent.React)
local ConstantsModule = require(InterventionShared.Utils.Constants)
local _ = require(InterventionShared.Utils.Types)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local InlineLayoutModule = require(Parent.InlineLayout)
local InlineLayout = InlineLayoutModule.Components.InlineLayout
local LinkElement = InlineLayoutModule.Components.InlineLayoutElements.LinkElement
local TextElement = InlineLayoutModule.Components.InlineLayoutElements.TextElement
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FFlagUFRSupportDisclaimerVariantModule = require(InterventionShared.Flags.FFlagUFRSupportDisclaimerVariant)
local Config = { name = "u", attributes = {} }
local Config1 = {
	SendFeedback = "Feature.UniversalFeatureRestrictions.Generic.Disclaimer.SendFeedback",
	SendAppeal = "Feature.UniversalFeatureRestrictions.Generic.Disclaimer.SendAppeal"
}

return ReactModule.memo(function(Frame)
	-- upvalues: UseTokensFunction (copy), FFlagUFRSupportDisclaimerVariantModule (copy), Config1 (copy), ConstantsModule (copy), UseLocalizationFunction (copy), TextElement (copy), LinkElement (copy), Config (copy), ReactModule (copy), View (copy), InlineLayout (copy)
	local UseTokensResult = UseTokensFunction()
	local BodyMedium = UseTokensResult.Typography.BodyMedium
	local Default = UseTokensResult.Color.Content.Default
	local A, A2, A3 = UseLocalizationFunction({
		disclaimer = {
			(if FFlagUFRSupportDisclaimerVariantModule and Frame.disclaimerVariant then Config1[Frame.disclaimerVariant] else nil) or ConstantsModule.localizationKeys.DisclaimerText,
			startLink = "<a>",
			endLink = "</a>"
		}
	}).disclaimer:match("^(.*)<a>(.*)</a>(.*)$")
	local Elements = {
		TextElement.new({ Text = A, fontStyle = BodyMedium, textStyle = Default }),
		LinkElement.new({
			TextElement.new({
				testId = "inline-appeal-link-action-text",
				Text = A2,
				EngineTags = { Config },
				fontStyle = BodyMedium,
				textStyle = Default
			})
		}, {
			key = "inline-appeal-link-action",
			onActivated = Frame.onActivated
		}),
		TextElement.new({ Text = A3, fontStyle = BodyMedium, textStyle = Default })
	}
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		testId = "inline-appeal-link",
		LayoutOrder = Frame.LayoutOrder,
		sizeConstraint = {
			MinSize = UseBindingResult:map(function(Y): Vector2
				return Vector2.new(0, Y)
			end)
		}
	}, {
		MeasuredLayout = ReactModule.createElement(View, {
			tag = "size-full-0 auto-y",
			onAbsoluteSizeChanged = function(Frame)
				-- upvalues: UseBindingResult2 (copy)
				UseBindingResult2(Frame.AbsoluteSize.Y)
			end
		}, {
			Layout = ReactModule.createElement(InlineLayout, { Elements = Elements })
		})
	})
end)