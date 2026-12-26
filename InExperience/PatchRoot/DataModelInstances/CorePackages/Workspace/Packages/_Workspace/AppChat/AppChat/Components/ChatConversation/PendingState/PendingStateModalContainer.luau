-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.types)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local CryoModule = require(Parent.Cryo)
local LuaAppNavigationContextModule = require(AppChat.LuaAppNavigationContext)
local ReactModule = require(Parent.React)
local GetDeepValue2Module = require(AppChat.Utils.getDeepValue2)
local MemoFunction = ReactModule.memo
local UseCallbackFunction = ReactModule.useCallback
local UseContextFunction = ReactModule.useContext
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseEffectFunction = ReactModule.useEffect
local UseEffectOnMountFunction = require(Parent.RoactUtils).Hooks.useEffectOnMount
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseAnalyticsModule = require(AppChat.Analytics.useAnalytics)
local AccessResponseEnum = require(Parent.AmpUpsell).AmpEnums.AccessResponseEnum
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateBackFunction = require(Parent.NavigationRodux).Thunks.NavigateBack
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local FFlagAppChatUseSignalsForModalsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStoreModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Stores.GetModalsStore) else nil
local ModalConfigurationModule = require(AppChat.Models.ModalConfiguration)
local UseConversationModalModule = if FFlagAppChatUseSignalsForModalsModule then require(AppChat.Hooks.useConversationModal) else nil
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local RefreshAllUnfilteredThreadsDetailsModule = require(AppChat.Conversations.Thunks.refreshAllUnfilteredThreadsDetails)
local UnfilteredThreadsAMPFeatureNameModule = require(AppChat.Components.UnfilteredThreadsAMPFeatureName)
local ConversationModalModule = require(script.Parent.Parent.ConversationModal.ConversationModal)
local Methods = {
	showNetworkErrorToast = function() end,
	onHeightChanged = function() end
}
local Set = {
	pending_state_phone_verify = true,
	pending_state_ineligible = true
}
local Config = {
	pending_state_phone_verify = "ConversationPvUpsell",
	pending_state_ineligible = "ConversationIneligibleModal"
}

function PendingStateModalContainer(p1)
	-- upvalues: CryoModule (copy), Methods (copy), UseLocalUserIdFunction (copy), UseAnalyticsModule (copy), UseContextFunction (copy), LuaAppNavigationContextModule (copy), UseNavigationFunction (copy), UseDispatchFunction (copy), FFlagAppChatUseSignalsForModalsModule (copy), UseConversationModalModule (copy), GetModalsStoreModule (copy), ModalConfigurationModule (copy), UseSelectorFunction (copy), GetDeepValue2Module (copy), Config (copy), Set (copy), UseEffectOnMountFunction (copy), UseEffectFunction (copy), AppChatNetworkingModule (copy), UseCallbackFunction (copy), AppPage (copy), UnfilteredThreadsAMPFeatureNameModule (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateBackFunction (copy), AccessResponseEnum (copy), RefreshAllUnfilteredThreadsDetailsModule (copy), NavigateDownFunction (copy), ReactModule (copy), ConversationModalModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Methods, p1)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseAnalyticsModuleResult = UseAnalyticsModule()
	local UseContextResult = UseContextFunction(LuaAppNavigationContextModule)
	local UseNavigationResult = UseNavigationFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UseConversationModalModuleResult = if FFlagAppChatUseSignalsForModalsModule then UseConversationModalModule(GetModalsStoreModule(false).getPendingStateModals, UnionResult.conversationId) or ModalConfigurationModule.defaultPendingStateModal else UseSelectorFunction(function(p2)
		-- upvalues: GetDeepValue2Module (upval), UnionResult (copy)
		return GetDeepValue2Module(p2, `ChatAppReducer.Modals.pendingStateModals.{UnionResult.conversationId}`)
	end) or {}
	local ModalVariant = UseConversationModalModuleResult.modal_variant
	local ModalLayoutId = GetDeepValue2Module(UseConversationModalModuleResult, "modal_layout.id")
	local ModalLayoutSeenRecordAction = GetDeepValue2Module(UseConversationModalModuleResult, "modal_layout.seen_record_action")
	local Setting = Config[ModalVariant]
	local Entry = Set[ModalVariant]
	local ModalLayoutButtons = GetDeepValue2Module(UseConversationModalModuleResult, "modal_layout.buttons")
	local ModalLayoutButton = ModalLayoutButtons and ModalLayoutButtons[1]
	local ModalLayoutButton1 = ModalLayoutButtons and ModalLayoutButtons[2]
	UseEffectOnMountFunction(function()
		-- upvalues: UseAnalyticsModuleResult (copy), Entry (copy), Setting (copy), UnionResult (copy)
		if UseAnalyticsModuleResult and Entry and Setting then
			UseAnalyticsModuleResult.fireAnalyticsEvent(`{Setting}Rendered`, { conversationId = UnionResult.conversationId })
		end
	end)
	UseEffectFunction(function()
		-- upvalues: Entry (copy), UseDispatchResult (copy), AppChatNetworkingModule (upval), ModalLayoutSeenRecordAction (copy), ModalLayoutId (copy)
		if Entry then
			UseDispatchResult(AppChatNetworkingModule.rodux.RecordModalSequenceResponse.API(ModalLayoutSeenRecordAction, "pending_state_modal", ModalLayoutId)):catch(function(Err)
				warn("Error in PendingStateModalContainer -> RecordModalSequenceResponse seen: " .. tostring(Err))
			end)
		end
	end, {
		UseDispatchResult,
		Entry,
		ModalLayoutSeenRecordAction,
		ModalLayoutId,
		UnionResult.conversationId
	})
	local UseCallbackResult = UseCallbackFunction(function(p2, p3)
		-- upvalues: UseDispatchResult (copy), AppChatNetworkingModule (upval)
		return UseDispatchResult(AppChatNetworkingModule.rodux.RemoveUserFromConversation.API(p3, p2))
	end, { UseDispatchResult })
	local UseCallbackResult1 = UseCallbackFunction(function()
		-- upvalues: UseAnalyticsModuleResult (copy), Setting (copy), UnionResult (copy), UseNavigationResult (copy), UseContextResult (copy)
		if UseAnalyticsModuleResult and Setting then
			UseAnalyticsModuleResult.fireAnalyticsEvent(`{Setting}LearnMoreClicked`, { conversationId = UnionResult.conversationId })
		end
		if UseNavigationResult then
			UseContextResult.navigateToUnfilteredThreadsLearnMore(UseNavigationResult.navigate)
		else
			UseContextResult.navigateToUnfilteredThreadsLearnMore()
		end
	end, {
		UseContextResult,
		UseAnalyticsModuleResult,
		Setting,
		UnionResult.conversationId,
		UseNavigationResult
	})
	local UseCallbackResult2 = UseCallbackFunction(function()
		-- upvalues: UseAnalyticsModuleResult (copy), Setting (copy), UnionResult (copy), AppPage (upval), UnfilteredThreadsAMPFeatureNameModule (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (copy), NavigateBackFunction (upval), AccessResponseEnum (upval), RefreshAllUnfilteredThreadsDetailsModule (upval), NavigateDownFunction (upval)
		if UseAnalyticsModuleResult and Setting then
			UseAnalyticsModuleResult.fireAnalyticsEvent(`{Setting}ContinueClicked`, { conversationId = UnionResult.conversationId })
		end
		local Data = {
			name = AppPage.AmpWizardContainer,
			extraProps = {
				featureName = UnfilteredThreadsAMPFeatureNameModule,
				completionCallback = function(Granted, _)
					-- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), UseDispatchResult (upval), NavigateBackFunction (upval), AccessResponseEnum (upval), UseAnalyticsModuleResult (upval), Setting (upval), UnionResult (upval), RefreshAllUnfilteredThreadsDetailsModule (upval)
					if FFlagSignalsNavP3Dispatch then
						NavigationCommands.back(true)
					else
						UseDispatchResult(NavigateBackFunction(true))
					end
					if Granted == AccessResponseEnum.Granted then
						if UseAnalyticsModuleResult and Setting then
							UseAnalyticsModuleResult.fireAnalyticsEvent(`{Setting}Succeeded`, { conversationId = UnionResult.conversationId })
						end
						UseDispatchResult(RefreshAllUnfilteredThreadsDetailsModule(UnionResult.conversationId))
					elseif UseAnalyticsModuleResult and Setting then
						UseAnalyticsModuleResult.fireAnalyticsEvent(`{Setting}Failed`, { conversationId = UnionResult.conversationId })
					end
				end
			}
		}
		
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
		else
			UseDispatchResult(NavigateDownFunction(Data))
		end
	end, {
		UseDispatchResult,
		Setting,
		UseAnalyticsModuleResult,
		UnionResult.conversationId
	})
	local UseCallbackResult3 = UseCallbackFunction(function()
		-- upvalues: UseAnalyticsModuleResult (copy), Setting (copy), UnionResult (copy), UseCallbackResult (copy), UseLocalUserIdResult (copy)
		if UseAnalyticsModuleResult and Setting then
			UseAnalyticsModuleResult.fireAnalyticsEvent(`{Setting}LeftGroup`, { conversationId = UnionResult.conversationId })
		end
		if UnionResult.conversationId then
			UseCallbackResult(UseLocalUserIdResult, UnionResult.conversationId):catch(function()
				-- upvalues: UnionResult (upval)
				UnionResult.showNetworkErrorToast()
			end)
		end
	end, {
		UseLocalUserIdResult, UnionResult.conversationId, Setting,
		UseAnalyticsModuleResult, UseCallbackResult, UnionResult.showNetworkErrorToast
	})
	local Entry1 = ({
		pending_state_phone_verify = UseCallbackResult2,
		pending_state_ineligible = UseCallbackResult1
	})[ModalVariant]
	
	if Entry then
		return ReactModule.createElement(ConversationModalModule, {
			bodyText = GetDeepValue2Module(UseConversationModalModuleResult, "modal_layout.body.text"),
			acceptText = if ModalLayoutButton1 and Entry1 then ModalLayoutButton1.text else nil,
			denyText = if ModalLayoutButton then ModalLayoutButton.text else nil,
			layoutOrder = UnionResult.layoutOrder,
			onAccepted = Entry1,
			onDenied = UseCallbackResult3,
			onHeightChanged = UnionResult.onHeightChanged
		})
	end
	if ModalVariant ~= "none" and ModalVariant ~= nil and not Set[ModalVariant] then
		warn("Unsupported PendingStateModal variant: " .. ModalVariant)
	end
	return nil
end

return MemoFunction(PendingStateModalContainer)