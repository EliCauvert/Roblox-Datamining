-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local ReactModule = require(RobloxSubscriptionPurchaseApp.Parent.React)
local UseRobloxPlusUpsellBannerViewModelModule = require(RobloxSubscriptionPurchaseApp.Hooks.useRobloxPlusUpsellBannerViewModel)

return ReactModule.memo(function(Frame)
	-- upvalues: UseRobloxPlusUpsellBannerViewModelModule (copy)
	return Frame.renderBanner({
		message = Frame.message,
		actionText = UseRobloxPlusUpsellBannerViewModelModule({
			subscribeText = Frame.subscribeText,
			freeTrialText = Frame.freeTrialText
		}).actionText,
		onActivated = Frame.onActivated,
		showPlusIcon = Frame.showPlusIcon,
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId
	})
end)