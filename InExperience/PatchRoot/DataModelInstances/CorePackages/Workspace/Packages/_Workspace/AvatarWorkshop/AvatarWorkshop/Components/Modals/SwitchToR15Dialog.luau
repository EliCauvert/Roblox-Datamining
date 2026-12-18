local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local UseDialogGamepadFocusModule = require(AvatarWorkshop.Hooks.useDialogGamepadFocus)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local FoundationModule = require(Parent.Foundation)
local Dialog = FoundationModule.Dialog
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ButtonVariant (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), UseDialogGamepadFocusModule (copy), ReactModule (copy), Dialog (copy), FoundationModule (copy)
	local FeatureAvatarLabelSwitchToR15 = UseLocalizationFunction({
		title = "Feature.Avatar.Label.SwitchToR15",
		body = "Feature.Avatar.Label.LayeredClothingR15Warning",
		switch = "Feature.Avatar.Action.Switch",
		cancel = "Feature.Avatar.Action.Cancel"
	})
	
	return ReactModule.createElement(Dialog.Root, {
		disablePortal = false,
		hasBackdrop = true,
		testId = "avatar-workshop-switch-to-r15-dialog",
		ref = if FFlagAvatarWorkshopGamepadSupportModule then UseDialogGamepadFocusModule(p1.onClose) else nil,
		size = FoundationModule.Enums.DialogSize.Small,
		onClose = p1.onClose
	}, {
		DialogTitle = ReactModule.createElement(Dialog.Title, { text = FeatureAvatarLabelSwitchToR15.title }),
		DialogContent = ReactModule.createElement(Dialog.Content, { LayoutOrder = 1 }, {
			DialogText = ReactModule.createElement(Dialog.Text, { Text = FeatureAvatarLabelSwitchToR15.body })
		}),
		DialogActions = ReactModule.createElement(FoundationModule.View, {
			tag = "col size-full-0 auto-y",
			LayoutOrder = 2,
			testId = "avatar-workshop-switch-to-r15-actions"
		}, {
			Buttons = ReactModule.createElement(FoundationModule.ButtonGroup, {
				buttons = {
					{
						testId = "avatar-workshop-switch-to-r15-button",
						text = FeatureAvatarLabelSwitchToR15.switch,
						variant = ButtonVariant.Emphasis,
						onActivated = p1.onSwitch
					},
					{
						testId = "avatar-workshop-switch-to-r15-cancel-button",
						text = FeatureAvatarLabelSwitchToR15.cancel,
						variant = ButtonVariant.Standard,
						onActivated = p1.onClose
					}
				},
				orientation = FoundationModule.Enums.Orientation.Vertical,
				fillBehavior = FoundationModule.Enums.FillBehavior.Fill
			})
		})
	})
end