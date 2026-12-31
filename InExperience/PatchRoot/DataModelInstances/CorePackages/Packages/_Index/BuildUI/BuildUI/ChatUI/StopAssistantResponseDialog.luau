local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatHostModule = require(BuildUI.ChatHost)
local Dialog = FoundationModule.Dialog
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize
local ChatStringKeys = ChatHostModule.ChatStringKeys
local Translator = ChatHostModule.Translator

return function(p1)
	-- upvalues: Translator (copy), ChatStringKeys (copy), ReactModule (copy), ButtonVariant (copy), Dialog (copy), DialogSize (copy)
	local StopLabel = p1.stopLabel or Translator:FormatByKey(ChatStringKeys.CHAT_STOP_CONFIRMATION_ACTION)
	local CancelLabel = p1.cancelLabel or Translator:FormatByKey(ChatStringKeys.CHAT_STOP_CONFIRMATION_CANCEL)
	local OnCancel = p1.onCancel
	local OnConfirm = p1.onConfirm
	local CancelRef = p1.cancelRef
	
	return ReactModule.createElement(Dialog.Root, {
		hasBackdrop = true,
		ref = p1.dialogRef,
		disablePortal = p1.disablePortal ~= nil and p1.disablePortal,
		onClose = OnCancel,
		size = DialogSize.Small,
		testId = p1.testId or "ChatUI.StopDialog"
	}, {
		Title = ReactModule.createElement(Dialog.Title, {
			LayoutOrder = 1,
			text = p1.title or Translator:FormatByKey(ChatStringKeys.CHAT_STOP_CONFIRMATION_TITLE)
		}),
		Content = ReactModule.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Description = ReactModule.createElement(Dialog.Text, {
				Text = p1.description or Translator:FormatByKey(ChatStringKeys.CHAT_STOP_CONFIRMATION_DESCRIPTION)
			})
		}),
		Actions = ReactModule.createElement(Dialog.Actions, (ReactModule.useMemo(function()
			-- upvalues: StopLabel (copy), ButtonVariant (upval), OnConfirm (copy), CancelLabel (copy), OnCancel (copy), CancelRef (copy)
			return {
				LayoutOrder = 3,
				actions = {
					{
						text = StopLabel,
						variant = ButtonVariant.Alert,
						onActivated = OnConfirm
					},
					{
						text = CancelLabel,
						variant = ButtonVariant.Standard,
						onActivated = OnCancel,
						ref = CancelRef
					}
				}
			}
		end, {
			StopLabel,
			CancelLabel,
			OnConfirm,
			OnCancel,
			CancelRef
		})))
	})
end