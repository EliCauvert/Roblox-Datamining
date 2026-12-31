local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local EscapeRichTextModule = require(AvatarWorkshop.Utils.escapeRichText)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local UseDialogGamepadFocusModule = require(AvatarWorkshop.Hooks.useDialogGamepadFocus)
local Dialog = FoundationModule.Dialog
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize
local Orientation = FoundationModule.Enums.Orientation

return function(p1)
	-- upvalues: FFlagAvatarWorkshopGamepadSupportModule (copy), UseDialogGamepadFocusModule (copy), UseLocalizationFunction (copy), EscapeRichTextModule (copy), Orientation (copy), ButtonVariant (copy), ReactModule (copy), Dialog (copy), DialogSize (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		title = "Feature.AvatarWorkshop.Heading.AddAvatarFirst",
		add = "Feature.AvatarWorkshop.Action.AddAvatar",
		cancel = "CommonUI.Controls.Action.Cancel",
		body = {
			"Feature.AvatarWorkshop.Description.AddAvatarFirst",
			gameName = EscapeRichTextModule(p1.gameName)
		}
	})
	
	return ReactModule.createElement(Dialog.Root, {
		disablePortal = false,
		hasBackdrop = true,
		testId = "avatar-workshop-add-avatar-first-dialog",
		size = DialogSize.Small,
		onClose = p1.onCancel,
		ref = if FFlagAvatarWorkshopGamepadSupportModule then UseDialogGamepadFocusModule(p1.onCancel) else nil
	}, {
		DialogTitle = ReactModule.createElement(Dialog.Title, { text = UseLocalizationResult.title }),
		DialogContent = ReactModule.createElement(Dialog.Content, nil, {
			DialogText = ReactModule.createElement(Dialog.Text, { Text = UseLocalizationResult.body })
		}),
		DialogActions = ReactModule.createElement(Dialog.Actions, {
			LayoutOrder = 1,
			orientation = Orientation.Vertical,
			actions = {
				{
					text = UseLocalizationResult.add,
					variant = ButtonVariant.Emphasis,
					onActivated = p1.onConfirm
				},
				{
					text = UseLocalizationResult.cancel,
					variant = ButtonVariant.Standard,
					onActivated = p1.onCancel
				}
			}
		})
	})
end