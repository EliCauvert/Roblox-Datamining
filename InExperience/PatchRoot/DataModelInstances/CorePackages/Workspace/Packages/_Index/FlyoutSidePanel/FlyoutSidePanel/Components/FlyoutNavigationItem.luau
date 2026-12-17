local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(script.Parent.Parent.Config.FlyoutContentSettings)
local PrimaryNavigationItemModule = require(script.Parent.PrimaryNavigationItem)
local FFlagFlyoutItemNewBadgeModule = require(FlyoutSidePanel.Flags.FFlagFlyoutItemNewBadge)
local UseFlyoutItemNavigationModule = require(script.Parent.Parent.Hooks.useFlyoutItemNavigation)
local UseNewBadgeModule = require(script.Parent.Parent.Hooks.useNewBadge)

return function(p1)
	-- upvalues: UseFlyoutItemNavigationModule (copy), UseLocalizationFunction (copy), FFlagFlyoutItemNewBadgeModule (copy), UseNewBadgeModule (copy), ReactModule (copy), PrimaryNavigationItemModule (copy)
	local UseFlyoutItemNavigationModuleResult = UseFlyoutItemNavigationModule(p1.item, p1.closeDrawer, p1.buildCreatorWebNavUrl)
	local UseNewBadgeModuleResult = if FFlagFlyoutItemNewBadgeModule then UseNewBadgeModule(p1.item) else nil
	
	return ReactModule.createElement(PrimaryNavigationItemModule, {
		layoutOrder = p1.layoutOrder,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: UseNewBadgeModuleResult (copy), UseFlyoutItemNavigationModuleResult (copy)
			if UseNewBadgeModuleResult then
				UseNewBadgeModuleResult.dismiss()
			end
			UseFlyoutItemNavigationModuleResult()
		end, {
			UseFlyoutItemNavigationModuleResult,
			UseNewBadgeModuleResult
		}),
		icon = p1.item.icon,
		text = UseLocalizationFunction({ text = p1.item.textKey }).text,
		notificationCount = p1.item.notificationCount,
		badgeText = if UseNewBadgeModuleResult then UseNewBadgeModuleResult.text else nil,
		testId = p1.item.itemType
	})
end