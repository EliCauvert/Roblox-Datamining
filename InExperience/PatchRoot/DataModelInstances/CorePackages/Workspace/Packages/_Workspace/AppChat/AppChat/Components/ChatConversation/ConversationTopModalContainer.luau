-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local NewResult = require(AppChat.Logger):new(script.Name)
local FoundationModule = require(Parent.Foundation)
local _ = require(AppChat.types)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local ConversationTopModal = AppChatNetworkingModule.Constants.ConversationTopModal
local ModalConfigurationModule = require(AppChat.Models.ModalConfiguration)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GetDeepValue2Module = require(AppChat.Utils.getDeepValue2)
local UseRecordModalSeenWithDelayModule = require(AppChat.Hooks.useRecordModalSeenWithDelay)
local ModalSequence = AppChatNetworkingModule.Constants.ModalSequence
local UseRecordModalSequenceResponseForConversationModule = require(AppChat.Hooks.useRecordModalSequenceResponseForConversation)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local DismissedChatModalModule = require(AppChat.Conversations.Actions.DismissedChatModal)
local UseIsGuiInChatVisibleModule = require(AppChat.Hooks.useIsGuiInChatVisible)
local ConversationBannerContainerModule = require(script.Parent.ConversationBanner.ConversationBannerContainer)
local SduiConstantsModule = require(AppChat.Sdui.SduiConstants)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilitiesModule.SduiFeatureEntryPoint
local UseComponentConfigFunction = SduiSharedUtilitiesModule.useComponentConfig
local FIntAppChatModalSeenImpressionDelayMsModule = require(AppChat.Flags.FIntAppChatModalSeenImpressionDelayMs)
local FFlagAppChatUseSignalsForModalsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStoreModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Stores.GetModalsStore) else nil
local UseConversationModalModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Hooks.useConversationModal) else nil
local Methods = { setModalHeight = function(_) end }
local Map = {
	[ConversationTopModal.AddTrustedConnection] = ConversationBannerContainerModule,
	[ConversationTopModal.TrustedConnectionRequest] = ConversationBannerContainerModule
}

return ReactModule.memo(function(p1)
	-- upvalues: CryoModule (copy), Methods (copy), FFlagAppChatUseSignalsForModalsModule (copy), UseConversationModalModule (copy), GetModalsStoreModule (copy), ModalConfigurationModule (copy), UseSelectorFunction (copy), GetDeepValue2Module (copy), Map (copy), UseDispatchFunction (copy), UseRecordModalSequenceResponseForConversationModule (copy), ReactModule (copy), UseIsGuiInChatVisibleModule (copy), SduiConstantsModule (copy), UseComponentConfigFunction (copy), UseRecordModalSeenWithDelayModule (copy), ModalSequence (copy), FIntAppChatModalSeenImpressionDelayMsModule (copy), NewResult (copy), DismissedChatModalModule (copy), AppChatNetworkingModule (copy), SduiFeatureEntryPoint (copy), ConversationTopModal (copy), FoundationModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Methods, p1)
	local UseConversationModalModuleResult = nil
	UseConversationModalModuleResult = if FFlagAppChatUseSignalsForModalsModule then UseConversationModalModule(GetModalsStoreModule(false).getConversationTopModals, UnionResult.conversationId) or ModalConfigurationModule.defaultConversationTopModal else UseSelectorFunction(function(p2)
		-- upvalues: GetDeepValue2Module (upval), UnionResult (copy), ModalConfigurationModule (upval)
		return GetDeepValue2Module(p2, `ChatAppReducer.Modals.conversationTopModals.{UnionResult.conversationId}`) or ModalConfigurationModule.default
	end)
	local ModalLayout = UseConversationModalModuleResult.modal_layout
	local Entry = Map[UseConversationModalModuleResult.modal_variant]
	local UseDispatchResult = UseDispatchFunction()
	local UseRecordModalSequenceResponseForConversationModuleResult = UseRecordModalSequenceResponseForConversationModule(UnionResult.conversationId)
	local UseRefResult = ReactModule.useRef(nil)
	local UseIsGuiInChatVisibleModuleResult = UseIsGuiInChatVisibleModule(UseRefResult, { UseRefResult.current, Entry })
	local ConversationTopModalConfigKey = SduiConstantsModule.getConversationTopModalConfigKey(UnionResult.conversationId)
	local UseComponentConfigResult = UseComponentConfigFunction(ConversationTopModalConfigKey, SduiConstantsModule.ConversationTopModalIdentifier)
	local HasUseComponentConfigResult: boolean = Entry == nil and UseComponentConfigResult ~= nil
	UseRecordModalSeenWithDelayModule({
		modalSequence = ModalSequence.ConversationTopModal,
		modalVariant = UseConversationModalModuleResult.modal_variant,
		actionToRecord = ModalLayout.seen_record_action,
		delayMs = FIntAppChatModalSeenImpressionDelayMsModule,
		canRecordAction = UseIsGuiInChatVisibleModuleResult and Entry ~= nil,
		conversationId = UnionResult.conversationId
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRecordModalSequenceResponseForConversationModuleResult (copy), UseConversationModalModuleResult (ref), ModalSequence (upval), NewResult (upval), UseDispatchResult (copy), DismissedChatModalModule (upval), AppChatNetworkingModule (upval), UnionResult (copy)
		UseRecordModalSequenceResponseForConversationModuleResult(UseConversationModalModuleResult.modal_layout.dismissed_record_action, ModalSequence.ConversationTopModal, nil, UseConversationModalModuleResult.modal_variant):catch(function(Err)
			-- upvalues: NewResult (upval), UseConversationModalModuleResult (upval)
			NewResult:warning(`Error in ConversationOverlayContainer {UseConversationModalModuleResult.modal_layout.id} -> RecordModalSequenceResponse: {tostring(Err)}`)
		end)
		UseDispatchResult(DismissedChatModalModule(AppChatNetworkingModule.Constants.ModalSequence.ConversationTopModal, UnionResult.conversationId))
	end, {
		UnionResult.conversationId,
		UseConversationModalModuleResult.modal_layout.dismissed_record_action,
		UseConversationModalModuleResult.modal_variant,
		UseRecordModalSequenceResponseForConversationModuleResult,
		UseDispatchResult
	})
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UnionResult (copy)
		UnionResult.setModalHeight(Frame.AbsoluteSize.Y)
	end, { UnionResult.setModalHeight })
	local Element = nil
	
	if Entry then
		Element = ReactModule.createElement(Entry, {
			conversationId = UnionResult.conversationId,
			modalVariant = UseConversationModalModuleResult.modal_variant,
			onDismissed = UseResult,
			bodyText = ModalLayout.body and ModalLayout.body.text,
			actionText = ModalLayout.buttons and (ModalLayout.buttons[1] and ModalLayout.buttons[1].text)
		})
	elseif HasUseComponentConfigResult then
		Element = ReactModule.createElement(SduiFeatureEntryPoint, {
			shouldDisplayLoading = false,
			shouldDisplayError = false,
			configKey = ConversationTopModalConfigKey,
			identifier = SduiConstantsModule.ConversationTopModalIdentifier,
			appPage = SduiConstantsModule.SurfaceKey
		})
	elseif UseConversationModalModuleResult.modal_variant ~= nil and UseConversationModalModuleResult.modal_variant ~= ConversationTopModal.None then
		NewResult:warning(`Unsupported ConversationTopModal variant: {UseConversationModalModuleResult.modal_variant}`)
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "gui-objects-default auto-y size-full-0",
		LayoutOrder = UnionResult.layoutOrder,
		onAbsoluteSizeChanged = UseResult1,
		ref = if HasUseComponentConfigResult then nil else UseRefResult
	}, { conversationTopModal = Element })
end)