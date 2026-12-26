-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.types)
local NewResult = require(AppChat.Logger):new(script.Name)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local ReactModule = require(Parent.React)
local ConversationOverlay = AppChatNetworkingModule.Constants.ConversationOverlay
local ModalSequence = AppChatNetworkingModule.Constants.ModalSequence
local GetDeepValue2Module = require(AppChat.Utils.getDeepValue2)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseShouldShowConversationOverlayModule = require(AppChat.Hooks.useShouldShowConversationOverlay)
local UseRecordModalSeenWithDelayModule = require(AppChat.Hooks.useRecordModalSeenWithDelay)
local ModalConfigurationModule = require(AppChat.Models.ModalConfiguration)
local TrustedFriendsUpsellContainerModule = require(AppChat.Components.TrustedFriendsUpsell.TrustedFriendsUpsellContainer)
local UseGetOneToOneFriendIdFromConversationIdModule = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)
local UseRecordModalSequenceResponseForConversationModule = require(AppChat.Hooks.useRecordModalSequenceResponseForConversation)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local DismissedChatModalModule = require(AppChat.Conversations.Actions.DismissedChatModal)
local FIntAppChatModalSeenImpressionDelayMsModule = require(AppChat.Flags.FIntAppChatModalSeenImpressionDelayMs)
local FFlagAppChatUseSignalsForModalsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStoreModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Stores.GetModalsStore) else nil
local UseConversationModalModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Hooks.useConversationModal) else nil
local Set = {
	[ConversationOverlay.TrustedConnectionCreated] = true,
	[ConversationOverlay.AddTrustedConnectionU18] = true,
	[ConversationOverlay.TrustedConnectionRequestU18] = true
}

return ReactModule.memo(function(p1)
	-- upvalues: FFlagAppChatUseSignalsForModalsModule (copy), UseConversationModalModule (copy), GetModalsStoreModule (copy), ModalConfigurationModule (copy), UseSelectorFunction (copy), GetDeepValue2Module (copy), ReactModule (copy), UseShouldShowConversationOverlayModule (copy), Set (copy), UseRecordModalSequenceResponseForConversationModule (copy), UseDispatchFunction (copy), UseGetOneToOneFriendIdFromConversationIdModule (copy), UseRecordModalSeenWithDelayModule (copy), ModalSequence (copy), FIntAppChatModalSeenImpressionDelayMsModule (copy), AppChatNetworkingModule (copy), NewResult (copy), DismissedChatModalModule (copy), TrustedFriendsUpsellContainerModule (copy)
	local UseConversationModalModuleResult = nil
	UseConversationModalModuleResult = if FFlagAppChatUseSignalsForModalsModule then UseConversationModalModule(GetModalsStoreModule(false).getConversationOverlays, p1.conversationId) or ModalConfigurationModule.defaultConversationOverlay else UseSelectorFunction(function(p2)
		-- upvalues: GetDeepValue2Module (upval), p1 (copy), ModalConfigurationModule (upval)
		return GetDeepValue2Module(p2, `ChatAppReducer.Modals.conversationOverlays.{p1.conversationId}`) or ModalConfigurationModule.default
	end)
	UseConversationModalModuleResult = ReactModule.useMemo(function()
		-- upvalues: UseConversationModalModuleResult (ref)
		return UseConversationModalModuleResult
	end, { p1.conversationId })
	local ModalLayout = UseConversationModalModuleResult.modal_layout
	local IsEntry: boolean = UseShouldShowConversationOverlayModule(p1.conversationId) and Set[UseConversationModalModuleResult.modal_variant] == true
	local UseRecordModalSequenceResponseForConversationModuleResult = UseRecordModalSequenceResponseForConversationModule(p1.conversationId)
	local UseDispatchResult = UseDispatchFunction()
	local UseGetOneToOneFriendIdFromConversationIdModuleResult = UseGetOneToOneFriendIdFromConversationIdModule(p1.conversationId)
	UseRecordModalSeenWithDelayModule({
		modalSequence = ModalSequence.ConversationOverlay,
		modalId = ModalLayout.id,
		modalVariant = UseConversationModalModuleResult.modal_variant,
		actionToRecord = ModalLayout.seen_record_action,
		delayMs = FIntAppChatModalSeenImpressionDelayMsModule,
		canRecordAction = IsEntry,
		conversationId = p1.conversationId
	})
	ReactModule.useEffect(function()
		-- upvalues: IsEntry (copy), p1 (copy)
		if not IsEntry then
			p1.dismissModal()
		end
	end, { IsEntry })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRecordModalSequenceResponseForConversationModuleResult (copy), UseConversationModalModuleResult (ref), AppChatNetworkingModule (upval), NewResult (upval), p1 (copy), UseDispatchResult (copy), DismissedChatModalModule (upval)
		UseRecordModalSequenceResponseForConversationModuleResult(UseConversationModalModuleResult.modal_layout.dismissed_record_action, AppChatNetworkingModule.Constants.ModalSequence.ConversationOverlay, UseConversationModalModuleResult.modal_layout.id, UseConversationModalModuleResult.modal_variant):catch(function(Err)
			-- upvalues: NewResult (upval), UseConversationModalModuleResult (upval)
			NewResult:warning(`Error in ConversationOverlayContainer {UseConversationModalModuleResult.modal_layout.id} -> RecordModalSequenceResponse: {tostring(Err)}`)
		end)
		p1.dismissModal()
		UseDispatchResult(DismissedChatModalModule(AppChatNetworkingModule.Constants.ModalSequence.ConversationOverlay, p1.conversationId))
	end, {
		p1.conversationId,
		UseConversationModalModuleResult.modal_layout.dismissed_record_action,
		UseConversationModalModuleResult.modal_layout.id,
		UseConversationModalModuleResult.modal_variant,
		UseRecordModalSequenceResponseForConversationModuleResult, UseDispatchResult,
		p1.dismissModal
	})
	
	if IsEntry and UseGetOneToOneFriendIdFromConversationIdModuleResult then
		return ReactModule.createElement(TrustedFriendsUpsellContainerModule, {
			userId = UseGetOneToOneFriendIdFromConversationIdModuleResult,
			conversationId = p1.conversationId,
			analyticsModalVariant = UseConversationModalModuleResult.modal_variant,
			dismissModal = UseResult
		})
	else
		return nil
	end
end)