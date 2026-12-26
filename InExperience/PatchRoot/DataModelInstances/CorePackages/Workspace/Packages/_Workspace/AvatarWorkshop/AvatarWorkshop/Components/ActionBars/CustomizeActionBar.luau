-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseContinueActionModule = require(AvatarWorkshop.Hooks.useContinueAction)
local ActionBarModule = require(script.Parent.ActionBar)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local PinAvatarContainerModule = require(AvatarWorkshop.Components.PinAvatar.PinAvatarContainer)

return function()
	-- upvalues: UseContinueActionModule (copy), UseLocalizationFunction (copy), ReactModule (copy), ActionBarModule (copy), FoundationModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), PinAvatarContainerModule (copy)
	return ReactModule.createElement(ActionBarModule, {
		actions = {
			{
				key = "ContinueButton",
				testId = "avatar-workshop-continue-button",
				text = UseLocalizationFunction({ ["continue"] = "Feature.AvatarSwitcher.Action.Continue" })["continue"],
				onActivated = UseContinueActionModule(),
				variant = FoundationModule.Enums.ButtonVariant.Emphasis
			}
		},
		trailing = if FFlagAXAvatarWorkshopPinningModule then ReactModule.createElement(PinAvatarContainerModule) else nil
	})
end