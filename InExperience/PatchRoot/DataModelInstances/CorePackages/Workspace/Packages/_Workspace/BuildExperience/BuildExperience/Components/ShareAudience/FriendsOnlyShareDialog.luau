local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildShareDialogFocusNavigationModule = require(BuildExperience.Flags.FFlagBuildShareDialogFocusNavigation)
local UseShareDialogFocusModule = if FFlagBuildShareDialogFocusNavigationModule then require(script.Parent.useShareDialogFocus) else nil
local Dialog = FoundationModule.Dialog
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildShareDialogFocusNavigationModule (copy), UseShareDialogFocusModule (copy), ButtonVariant (copy), ReactModule (copy), Dialog (copy), DialogSize (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		cancel = LocalizationStringsModule.SHARE_AUDIENCE_CANCEL,
		description = LocalizationStringsModule.SHARE_AUDIENCE_FRIENDS_ONLY_DESCRIPTION,
		share = LocalizationStringsModule.SHARE_AUDIENCE_SHARE,
		title = LocalizationStringsModule.SHARE_AUDIENCE_FRIENDS_ONLY_TITLE
	})
	local Cancel = UseLocalizationResult.cancel
	local Description = UseLocalizationResult.description
	local Share = UseLocalizationResult.share
	local Title = UseLocalizationResult.title
	local UseShareDialogFocusModuleResult = if FFlagBuildShareDialogFocusNavigationModule then UseShareDialogFocusModule(p1.onCancel) else nil
	
	return ReactModule.createElement(Dialog.Root, {
		testId = "build-friends-only-share-dialog",
		ref = if UseShareDialogFocusModuleResult == nil then nil else UseShareDialogFocusModuleResult.dialogRef,
		disablePortal = p1.disablePortal == true,
		hasBackdrop = p1.hasBackdrop == nil or p1.hasBackdrop,
		onClose = p1.onCancel,
		size = DialogSize.Small
	}, {
		Title = ReactModule.createElement(Dialog.Title, { LayoutOrder = 1, text = Title }),
		Content = ReactModule.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Description = ReactModule.createElement(Dialog.Text, { Text = Description })
		}),
		Actions = ReactModule.createElement(Dialog.Actions, {
			LayoutOrder = 3,
			actions = {
				{
					text = Share,
					variant = ButtonVariant.Emphasis,
					onActivated = p1.onShare
				},
				{
					text = Cancel,
					variant = ButtonVariant.Standard,
					onActivated = p1.onCancel,
					ref = if UseShareDialogFocusModuleResult == nil then nil else UseShareDialogFocusModuleResult.cancelRef
				}
			}
		})
	})
end