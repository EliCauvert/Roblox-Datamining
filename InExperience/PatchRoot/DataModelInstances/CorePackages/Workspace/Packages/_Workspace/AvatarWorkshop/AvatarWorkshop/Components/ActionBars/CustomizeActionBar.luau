local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseContinueActionModule = require(AvatarWorkshop.Hooks.useContinueAction)
local ActionBarModule = require(script.Parent.ActionBar)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local PinAvatarContainerModule = require(AvatarWorkshop.Components.PinAvatar.PinAvatarContainer)
local FFlagAvatarWorkshopUnifiedEventsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopUnifiedEvents)
local TelemetryModule = require(AvatarWorkshop.Constants.Telemetry)

return function()
	-- upvalues: UseContinueActionModule (copy), FFlagAvatarWorkshopUnifiedEventsModule (copy), TelemetryModule (copy), UseLocalizationFunction (copy), ReactModule (copy), ActionBarModule (copy), FoundationModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), PinAvatarContainerModule (copy)
	return ReactModule.createElement(ActionBarModule, {
		actions = {
			{
				key = "ContinueButton",
				testId = "avatar-workshop-continue-button",
				text = UseLocalizationFunction({ ["continue"] = "Feature.AvatarSwitcher.Action.Continue" })["continue"],
				onActivated = UseContinueActionModule(if FFlagAvatarWorkshopUnifiedEventsModule then TelemetryModule.Views.Customize else nil),
				variant = FoundationModule.Enums.ButtonVariant.Emphasis,
				keyCode = if FFlagAvatarWorkshopGamepadSupportModule then Enum.KeyCode.ButtonX else nil
			}
		},
		trailing = if FFlagAXAvatarWorkshopPinningModule then ReactModule.createElement(PinAvatarContainerModule) else nil
	})
end