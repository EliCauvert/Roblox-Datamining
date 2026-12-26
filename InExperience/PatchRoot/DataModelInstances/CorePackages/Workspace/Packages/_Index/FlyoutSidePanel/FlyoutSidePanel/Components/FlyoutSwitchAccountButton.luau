-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FoundationModule = require(Parent.Foundation)
local Button = FoundationModule.Button
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local ButtonSize = FoundationModule.Enums.ButtonSize
local InputSize = FoundationModule.Enums.InputSize
local FlyoutAccountSwitcherIXP = require(Parent.SharedExperimentDefinition).FlyoutAccountSwitcherIXP
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagCTAChangeMorePageFlyoutButtonText = SharedFlagsModule.FFlagCTAChangeMorePageFlyoutButtonText
local FFlagFlyoutMediumBottomActionButtons = SharedFlagsModule.FFlagFlyoutMediumBottomActionButtons

return function(p1)
	-- upvalues: ReactModule (copy), FlyoutAccountSwitcherIXP (copy), UseLocalizationFunction (copy), FFlagCTAChangeMorePageFlyoutButtonText (copy), Button (copy), ButtonVariant (copy), FFlagFlyoutMediumBottomActionButtons (copy), InputSize (copy), ButtonSize (copy)
	return ReactModule.createElement(Button, {
		testId = "--core-ui-flyout-button-switch-account",
		isDisabled = false,
		text = UseLocalizationFunction({
			title = if FFlagCTAChangeMorePageFlyoutButtonText then "Authentication.AccountSwitch.Header.SwitchAccountSentenceCase" else "Authentication.AccountSwitch.Action.SwitchAccount"
		}).title,
		variant = ButtonVariant.Standard,
		LayoutOrder = p1.layoutOrder,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: FlyoutAccountSwitcherIXP (upval), p1 (copy)
			if not FlyoutAccountSwitcherIXP.isUsernameAccountSwitcherEnabled() then
				p1.closeDrawer()
			end
			if p1.onSwitchAccountActivated then
				p1.onSwitchAccountActivated()
			end
		end, {
			p1.onSwitchAccountActivated,
			if FlyoutAccountSwitcherIXP.isUsernameAccountSwitcherEnabled() then nil else p1.closeDrawer
		}),
		size = if FFlagFlyoutMediumBottomActionButtons then InputSize.Medium else ButtonSize.Large,
		width = UDim.new(1, 0)
	})
end