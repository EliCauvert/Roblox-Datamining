local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local ReactModule = require(Parent.React)
local InteractionFeedbackModule = require(Parent.InteractionFeedback)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local AnalyticsProviderModule = require(AppChat.LegacyAnalytics.AnalyticsProvider)
local AppTelemetryLayerModule = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local ChatPlacementContextModule = require(AppChat.Contexts.ChatPlacementContext)
local HapticFeedbackConfig = require(AppChat.Utils.HapticFeedback).HapticFeedbackConfig
local UseRobloxLocaleModule = require(AppChat.Hooks.useRobloxLocale)
local SignalsReactModule = require(Parent.SignalsReact)
local GetChatEntryConfigStoreFunction = require(Parent.SocialCommon).Stores.GetChatEntryConfigStore
local ChatConversationOverlayViewModule = require(script.Parent.ChatConversationOverlayView)
local UseKeyboardInsetFunction = require(script.Parent.useKeyboardInset).useKeyboardInset
local UseChatConversationOverlayViewModelModule = require(script.Parent.useChatConversationOverlayViewModel)

return function(p1)
	-- upvalues: UseLocalUserIdFunction (copy), UseRobloxLocaleModule (copy), RbxAnalyticsService (copy), UseChatConversationOverlayViewModelModule (copy), UseKeyboardInsetFunction (copy), UseSelectorFunction (copy), ReactModule (copy), SignalsReactModule (copy), GetChatEntryConfigStoreFunction (copy), ChatPlacementContextModule (copy), ChatConversationOverlayViewModule (copy), InteractionFeedbackModule (copy), HapticFeedbackConfig (copy), AnalyticsProviderModule (copy), AppTelemetryLayerModule (copy)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseRobloxLocaleModuleResult = UseRobloxLocaleModule()
	local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()
	local UseChatConversationOverlayViewModelModuleResult = UseChatConversationOverlayViewModelModule({ userId = p1.userId, onClose = p1.onClose })
	local UseKeyboardInsetResult = UseKeyboardInsetFunction()
	local UseSelectorResult = UseSelectorFunction(function(p2)
		return if p2.GlobalGuiInset then p2.GlobalGuiInset.top else 0
	end)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetChatEntryConfigStoreFunction().getAllowPinChat)
	local OnCollapseFunction = p1.onCollapse
	
	return ReactModule.createElement(AnalyticsProviderModule, {
		entryPoint = "ProfilePeekView",
		localUserId = UseLocalUserIdResult
	}, {
		telemetry = ReactModule.createElement(AppTelemetryLayerModule.Provider, {
			value = ReactModule.useMemo(function()
				-- upvalues: UseRobloxLocaleModuleResult (copy), UseLocalUserIdResult (copy), PlaySessionId (copy), ChatPlacementContextModule (upval)
				return {
					context = "platformChat",
					entryPoint = "ProfilePeekView",
					unfilteredThreadsEligibility = nil,
					currentSquadId = nil,
					locale = UseRobloxLocaleModuleResult,
					userId = UseLocalUserIdResult,
					playSessionId = PlaySessionId,
					placement = ChatPlacementContextModule.Enum.Unknown
				}
			end, {
				UseRobloxLocaleModuleResult,
				UseLocalUserIdResult,
				PlaySessionId
			})
		}, {
			content = ReactModule.createElement(InteractionFeedbackModule.InteractionFeedbackContext.Provider, { value = HapticFeedbackConfig }, {
				content = ReactModule.createElement(ChatConversationOverlayViewModule, {
					conversationId = UseChatConversationOverlayViewModelModuleResult.conversationId,
					hasError = UseChatConversationOverlayViewModelModuleResult.hasError,
					title = UseChatConversationOverlayViewModelModuleResult.title,
					updateConversationTitle = UseChatConversationOverlayViewModelModuleResult.updateConversationTitle,
					onClose = UseChatConversationOverlayViewModelModuleResult.onClose,
					onOpenInChatTab = UseChatConversationOverlayViewModelModuleResult.onOpenInChatTab,
					canCollapse = UseSignalStateResult,
					isCollapsed = UseSignalStateResult and p1.isCollapsed,
					collapsedPresentation = p1.collapsedPresentation or "bubble",
					stackIndex = p1.stackIndex,
					onCollapse = ReactModule.useCallback(function()
						-- upvalues: UseChatConversationOverlayViewModelModuleResult (copy), OnCollapseFunction (copy)
						UseChatConversationOverlayViewModelModuleResult.onDismissKeyboard()
						OnCollapseFunction()
					end, {
						UseChatConversationOverlayViewModelModuleResult.onDismissKeyboard,
						OnCollapseFunction
					}),
					onExpand = p1.onExpand,
					onDismissKeyboard = UseChatConversationOverlayViewModelModuleResult.onDismissKeyboard,
					displayOrder = p1.displayOrder,
					keyboardInset = UseKeyboardInsetResult.keyboardInset,
					screenSize = UseKeyboardInsetResult.screenSize,
					topInset = UseSelectorResult,
					dragInputTarget = UseStateResult,
					onDragInputTarget = UseStateResult2,
					openViewProfile = p1.onClose
				})
			})
		})
	})
end