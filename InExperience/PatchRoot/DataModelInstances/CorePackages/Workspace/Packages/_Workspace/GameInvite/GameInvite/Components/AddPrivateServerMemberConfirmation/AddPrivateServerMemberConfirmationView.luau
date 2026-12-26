-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("GameInvite").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(script.Parent.useAddPrivateServerMemberConfirmationViewModel)
local Dialog = FoundationModule.Dialog
local Text = FoundationModule.Text
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), Dialog (copy), DialogSize (copy), Text (copy), ButtonVariant (copy)
	local User = UseLocalizationFunction({ user = "Feature.Squads.Description.User" }).user
	local DisplayName = p1.displayName or User
	local UseLocalizationResult = UseLocalizationFunction({
		addAndInvite = "Feature.PrivateServers.Action.AddAndInvite",
		cancel = "CommonUI.Controls.Action.Cancel",
		somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
		title = {
			"Feature.PrivateServers.Label.AddPlayerToYourPrivateServer",
			player = DisplayName
		},
		description = {
			"Feature.PrivateServers.Description.AddPlayerToYourPrivateServer",
			username = DisplayName
		}
	})
	
	return ReactModule.createElement(Dialog.Root, {
		testId = "--game-invite-dialog-add-private-server-member",
		hasBackdrop = true,
		disablePortal = false,
		size = DialogSize.Medium,
		onClose = p1.onCancel
	}, {
		Title = ReactModule.createElement(Dialog.Title, { text = UseLocalizationResult.title }),
		Content = ReactModule.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Description = ReactModule.createElement(Dialog.Text, {
				LayoutOrder = 1,
				Text = UseLocalizationResult.description
			}),
			Error = if p1.hasAddFailed then ReactModule.createElement(Text, {
				testId = "--game-invite-text-add-private-server-member-error",
				tag = "size-full-0 auto-y text-body-medium text-wrap content-system-alert",
				LayoutOrder = 2,
				Text = UseLocalizationResult.somethingWentWrong
			}) else nil
		}),
		Actions = ReactModule.createElement(Dialog.Actions, {
			LayoutOrder = 3,
			actions = {
				{
					text = UseLocalizationResult.addAndInvite,
					variant = ButtonVariant.Emphasis,
					isDisabled = p1.isAdding,
					onActivated = p1.onConfirm
				},
				{
					text = UseLocalizationResult.cancel,
					variant = ButtonVariant.Standard,
					isDisabled = p1.isAdding,
					onActivated = p1.onCancel
				}
			}
		})
	})
end