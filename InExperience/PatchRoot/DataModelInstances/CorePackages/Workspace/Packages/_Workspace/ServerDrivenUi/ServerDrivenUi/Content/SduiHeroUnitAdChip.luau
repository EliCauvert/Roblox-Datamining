local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local Enums = FoundationModule.Enums
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Selection = { Selectable = false }

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), View (copy), Selection (copy), Text (copy), Icon (copy), Enums (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(View, {
		tag = "row align-y-center size-0-600 auto-x radius-circle",
		testId = "--sdui-hero-unit-ad-chip",
		backgroundStyle = UseTokensResult.DarkMode.OverMedia.OverMedia_0,
		onActivated = p1.onActivated,
		selection = Selection
	}, {
		TextWrapper = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 1,
			AutomaticSize = Enum.AutomaticSize.XY
		}, {
			UIPadding = ReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, UseTokensResult.Padding.Small),
				PaddingRight = UDim.new(0, UseTokensResult.Size.Size_150)
			}),
			AdText = ReactModule.createElement(Text, {
				tag = "auto-xy text-label-small",
				Text = UseLocalizationFunction({ adLabel = "Feature.GamePage.Label.Ad" }).adLabel,
				textStyle = UseTokensResult.DarkMode.Content.Emphasis
			})
		}),
		TrailingAccessory = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			AutomaticSize = Enum.AutomaticSize.XY
		}, {
			UIPadding = ReactModule.createElement("UIPadding", {
				PaddingRight = UDim.new(0, UseTokensResult.Padding.Small)
			}),
			InfoIcon = ReactModule.createElement(Icon, {
				name = Enums.IconName.CircleI,
				size = Enums.IconSize.XSmall,
				style = UseTokensResult.DarkMode.Content.Emphasis
			})
		})
	})
end)