-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local UseContinueActionModule = require(AvatarWorkshop.Hooks.useContinueAction)
local UseNavigationModule = require(AvatarWorkshop.Hooks.useNavigation)
local ActionBarModule = require(script.Parent.ActionBar)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local PinAvatarContainerModule = require(AvatarWorkshop.Components.PinAvatar.PinAvatarContainer)

return function()
	-- upvalues: UseNavigationModule (copy), UseContinueActionModule (copy), UseLocalizationFunction (copy), ReactModule (copy), ScreensModule (copy), ActionBarModule (copy), FoundationModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), PinAvatarContainerModule (copy)
	local UseNavigationModuleResult = UseNavigationModule()
	local UseContinueActionModuleResult = UseContinueActionModule()
	local UseLocalizationResult = UseLocalizationFunction({
		["continue"] = "Feature.AvatarSwitcher.Action.Continue",
		editAvatar = "Feature.AvatarWorkshop.Action.EditAvatar"
	})
	
	return ReactModule.createElement(ActionBarModule, {
		actions = {
			{
				key = "ContinueButton",
				testId = "avatar-workshop-continue-button",
				text = UseLocalizationResult["continue"],
				onActivated = UseContinueActionModuleResult,
				variant = FoundationModule.Enums.ButtonVariant.Emphasis
			},
			{
				key = "EditAvatarButton",
				testId = "avatar-workshop-edit-avatar-button",
				text = UseLocalizationResult.editAvatar,
				onActivated = ReactModule.useCallback(function()
					-- upvalues: UseNavigationModuleResult (copy), ScreensModule (upval)
					UseNavigationModuleResult.navigate(ScreensModule.Workshop.Customize)
				end, { UseNavigationModuleResult }),
				variant = FoundationModule.Enums.ButtonVariant.Standard
			}
		},
		trailing = if FFlagAXAvatarWorkshopPinningModule then ReactModule.createElement(PinAvatarContainerModule) else nil
	})
end