local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Icon = FoundationModule.Icon
local IconSize = FoundationModule.Enums.IconSize
local IconName = FoundationModule.Enums.IconName
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseRobloxPlusUpsellBannerNewBadgeInteractionModule = require(RobloxSubscriptionPurchaseApp.Hooks.useRobloxPlusUpsellBannerNewBadgeInteraction)
local RobloxPlusUpsellBannerCTAModule = require(script.Parent.RobloxPlusUpsellBannerCTA)
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagTTOnboardingSheetModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagAXPlusBannerItemDetailsPolish = require(Parent.AvatarExperienceFlags).FFlagAXPlusBannerItemDetailsPolish

return function(Frame)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), UseRobloxPlusUpsellBannerNewBadgeInteractionModule (copy), FFlagAXPlusBannerItemDetailsPolish (copy), ReactModule (copy), View (copy), Icon (copy), IconName (copy), IconSize (copy), Text (copy), FFlagLuaAppsEnablePromptVIPServerPurchase (copy), FFlagTTOnboardingSheetModule (copy), RobloxPlusUpsellBannerCTAModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		bannerText = {
			"Feature.RobloxSubscription.Label.BlackbirdUpsellBanner",
			discountPercentage = Frame.productInfo.initialDiscountPercentage or 10
		}
	})
	local UseRobloxPlusUpsellBannerNewBadgeInteractionModuleResult = UseRobloxPlusUpsellBannerNewBadgeInteractionModule(Frame.onActivated)
	local Config = if FFlagAXPlusBannerItemDetailsPolish and Frame.hideNewBadge then {
		shouldShowNewBadge = false,
		onActivated = Frame.onActivated
	} else UseRobloxPlusUpsellBannerNewBadgeInteractionModuleResult
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y padding-medium",
		onActivated = Config.onActivated,
		LayoutOrder = Frame.LayoutOrder
	}, {
		ContentContainer = ReactModule.createElement(View, { tag = "row align-y-center gap-small size-full-0 auto-y" }, {
			BlackbirdIcon = ReactModule.createElement(Icon, {
				LayoutOrder = 1,
				style = UseTokensResult.Color.Content.Emphasis,
				name = IconName.RobloxPlus,
				size = IconSize.Medium
			}),
			BannerText = ReactModule.createElement(Text, {
				TextWrapped = true,
				tag = "text-body-small text-align-x-left content-emphasis",
				LayoutOrder = 2,
				Size = UDim2.new(0.7, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Text = if (FFlagLuaAppsEnablePromptVIPServerPurchase or FFlagTTOnboardingSheetModule) and Frame.bannerText then Frame.bannerText else UseLocalizationResult.bannerText
			})
		}),
		SubscribeCTA = ReactModule.createElement(RobloxPlusUpsellBannerCTAModule, {
			productInfo = Frame.productInfo,
			shouldShowNewBadge = Config.shouldShowNewBadge,
			ctaText = if FFlagTTOnboardingSheetModule then Frame.ctaText else nil
		}),
		UIStroke = ReactModule.createElement("UIStroke", {
			Color = UseTokensResult.Color.Stroke.Default.Color3,
			Transparency = UseTokensResult.Color.Stroke.Default.Transparency,
			Thickness = UseTokensResult.Stroke.Thick
		}),
		UICorner = ReactModule.createElement("UICorner", {
			CornerRadius = UDim.new(0, UseTokensResult.Radius.Medium)
		})
	})
end