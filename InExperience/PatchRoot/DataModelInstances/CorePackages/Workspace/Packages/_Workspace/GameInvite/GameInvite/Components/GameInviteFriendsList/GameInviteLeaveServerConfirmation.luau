-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("GameInvite").Parent
local ReactModule = require(Parent.React)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local DeeplinkConfirmationModal = require(Parent.NotificationsCommon).DeeplinkConfirmationModal
local UseGameInviteLeaveServerConfirmationViewModelModule = require(script.Parent.useGameInviteLeaveServerConfirmationViewModel)
local FocusRoot = FocusNavigationUtilsModule.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

return function(p1)
	-- upvalues: UseGameInviteLeaveServerConfirmationViewModelModule (copy), ReactModule (copy), FocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), Map (copy), DeeplinkConfirmationModal (copy)
	local UseGameInviteLeaveServerConfirmationViewModelModuleResult = UseGameInviteLeaveServerConfirmationViewModelModule(p1)
	
	return ReactModule.createElement(FocusRoot, {
		isIsolated = true,
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		eventMap = Map,
		eventHandlers = UseGameInviteLeaveServerConfirmationViewModelModuleResult.focusEventHandlers
	}, {
		Confirmation = ReactModule.createElement(DeeplinkConfirmationModal, {
			closeCallback = UseGameInviteLeaveServerConfirmationViewModelModuleResult.closeCallback,
			titleKey = UseGameInviteLeaveServerConfirmationViewModelModuleResult.titleKey,
			bodyKey = UseGameInviteLeaveServerConfirmationViewModelModuleResult.bodyKey
		})
	})
end