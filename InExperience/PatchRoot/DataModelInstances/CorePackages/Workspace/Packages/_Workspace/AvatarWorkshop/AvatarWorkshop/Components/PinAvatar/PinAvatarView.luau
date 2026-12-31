local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local AddAvatarFirstDialogModule = require(AvatarWorkshop.Components.AddAvatarFirstDialog.AddAvatarFirstDialog)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local UseDialogGamepadFocusModule = require(AvatarWorkshop.Hooks.useDialogGamepadFocus)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local Dialog = FoundationModule.Dialog
local DialogSize = FoundationModule.Enums.DialogSize
local IconName = FoundationModule.Enums.IconName
local IconVariant = FoundationModule.Enums.IconVariant
local InputSize = FoundationModule.Enums.InputSize
local Orientation = FoundationModule.Enums.Orientation

local function ConfirmDialog(p1)
	-- upvalues: FFlagAvatarWorkshopGamepadSupportModule (copy), UseDialogGamepadFocusModule (copy), Orientation (copy), ButtonVariant (copy), ReactModule (copy), Dialog (copy), DialogSize (copy)
	local OnCancel = p1.onCancel
	
	return ReactModule.createElement(Dialog.Root, {
		disablePortal = false,
		hasBackdrop = true,
		size = DialogSize.Small,
		onClose = OnCancel,
		ref = if FFlagAvatarWorkshopGamepadSupportModule then UseDialogGamepadFocusModule(OnCancel) else nil
	}, {
		DialogTitle = ReactModule.createElement(Dialog.Title, { text = p1.confirmTitle }),
		DialogContent = ReactModule.createElement(Dialog.Content, nil, {
			DialogText = ReactModule.createElement(Dialog.Text, { Text = p1.confirmBody })
		}),
		DialogActions = ReactModule.createElement(Dialog.Actions, {
			LayoutOrder = 1,
			orientation = Orientation.Vertical,
			actions = {
				{
					text = p1.confirmText,
					variant = ButtonVariant.Emphasis,
					onActivated = p1.onConfirm
				},
				{
					text = p1.cancelText,
					variant = ButtonVariant.Standard,
					onActivated = OnCancel
				}
			}
		})
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy), IconName (copy), IconVariant (copy), InputSize (copy), ButtonVariant (copy), ConfirmDialog (copy), AddAvatarFirstDialogModule (copy)
	return ReactModule.createElement(FoundationModule.View, { tag = "auto-xy" }, {
		PinButton = if p1.isPinVisible then ReactModule.createElement(FoundationModule.IconButton, {
			testId = "--avatar-workshop-pin-avatar-button",
			icon = {
				name = IconName.Pin,
				variant = if p1.isPinned then IconVariant.Filled else IconVariant.Regular
			},
			isDisabled = p1.isPinDisabled,
			size = InputSize.Medium,
			variant = ButtonVariant.Standard,
			onActivated = p1.onPinActivated
		}) else nil,
		ConfirmDialog = if p1.isConfirmOpen then ReactModule.createElement(ConfirmDialog, p1) else nil,
		AddAvatarFirstDialog = if p1.isAddFirstOpen then ReactModule.createElement(AddAvatarFirstDialogModule, {
			gameName = p1.addFirstGameName,
			onConfirm = p1.onAddFirstConfirm,
			onCancel = p1.onAddFirstCancel
		}) else nil
	})
end