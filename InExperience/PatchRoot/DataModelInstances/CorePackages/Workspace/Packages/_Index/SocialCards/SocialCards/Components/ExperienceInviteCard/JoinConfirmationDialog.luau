-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local ContextActionService = game:GetService("ContextActionService")
local Parent = script:FindFirstAncestor("SocialCards").Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local _ = require(Parent.ReactFocusNavigation)
local Dialog = FoundationModule.Dialog
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local DialogSize = FoundationModule.Enums.DialogSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Config = {
	title = "Notifications.ToastNotifications.Title.LeavingExperience",
	body = "Notifications.ToastNotifications.Label.LeaveExperienceConfirmation"
}
local Config1 = {
	title = "Notifications.ToastNotifications.Title.LeavingServer",
	body = "Notifications.ToastNotifications.Label.LeaveServerConfirmation"
}
local Config2 = {
	cancel = "InGame.InspectMenu.Action.Cancel",
	confirm = "InGame.InspectMenu.Action.Confirm"
}
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config1 (copy), Config (copy), Config2 (copy), ReactModule (copy), ContextActionService (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), ButtonVariant (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), Map (copy), Dialog (copy), DialogSize (copy)
	local UseLocalizationResult = UseLocalizationFunction(if p1.isSameExperience then Config1 else Config)
	local UseLocalizationResult1 = UseLocalizationFunction(Config2)
	local OnCancelFunction = p1.onCancel
	ReactModule.useEffect(function()
		-- upvalues: ContextActionService (upval), OnCancelFunction (copy)
		ContextActionService:BindCoreAction("ExperienceInviteJoinConfirmationCloseOnBack", function(_, UserInputState)
			-- upvalues: OnCancelFunction (upval)
			if UserInputState == Enum.UserInputState.Begin then
				OnCancelFunction()
			end
			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.Escape, Enum.KeyCode.ButtonB)
		
		return function()
			-- upvalues: ContextActionService (upval)
			ContextActionService:UnbindCoreAction("ExperienceInviteJoinConfirmationCloseOnBack")
		end
	end, { OnCancelFunction })
	
	return ReactModule.createElement(Dialog.Root, {
		disablePortal = false,
		hasBackdrop = true,
		testId = "InviteJoinConfirmation",
		ref = UseFocusRootFunction({
			isAutoFocusRoot = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
			eventMap = Map,
			eventHandlers = ReactModule.useMemo(function()
				-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), OnCancelFunction (copy)
				return {
					[FocusNavigationEventNameEnum.NavigateBack] = {
						handler = InputHandlersModule.onRelease(function(p2)
							-- upvalues: OnCancelFunction (upval)
							OnCancelFunction()
							p2:cancel()
						end)
					}
				}
			end, { OnCancelFunction })
		}),
		size = DialogSize.Small,
		onClose = OnCancelFunction
	}, {
		Title = ReactModule.createElement(Dialog.Title, { LayoutOrder = 1, text = UseLocalizationResult.title }),
		Content = ReactModule.createElement(Dialog.Content, { LayoutOrder = 2 }, {
			Body = ReactModule.createElement(Dialog.Text, { Text = UseLocalizationResult.body })
		}),
		Actions = ReactModule.createElement(Dialog.Actions, {
			LayoutOrder = 3,
			actions = {
				{
					text = UseLocalizationResult1.cancel,
					variant = ButtonVariant.Standard,
					onActivated = OnCancelFunction
				},
				{
					text = UseLocalizationResult1.confirm,
					variant = ButtonVariant.Emphasis,
					onActivated = p1.onConfirm
				}
			}
		})
	})
end