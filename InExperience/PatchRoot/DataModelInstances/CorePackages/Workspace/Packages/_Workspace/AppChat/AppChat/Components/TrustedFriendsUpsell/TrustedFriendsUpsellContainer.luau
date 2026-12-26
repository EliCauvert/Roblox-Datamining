-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.types)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local ReactModule = require(Parent.React)
local TrustedContactsModule = require(Parent.TrustedContacts)
local AppTabBarRoduxModule = require(Parent.AppTabBarRodux)
local _ = AppChatNetworkingModule.Constants.ConversationOverlay
local UseIsAppChatVerticallyConstrainedModule = require(AppChat.App.Hooks.useIsAppChatVerticallyConstrained)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local RefreshConversationUnfilteredThreadsDetailsModule = require(AppChat.Conversations.Thunks.refreshConversationUnfilteredThreadsDetails)
local PromiseModule = require(Parent.Promise)
local UseIsInExperienceModule = require(AppChat.Hooks.useIsInExperience)
local SetTabBarVisibleFromChatFunction = AppTabBarRoduxModule.Thunks.SetTabBarVisibleFromChat
local ConversationOverlayTelemetryModule = require(AppChat.Components.ChatConversation.PartialModal.ConversationOverlayTelemetry)
local ModalTelemetryModule = require(AppChat.Components.ModalTelemetry)
local UseTelemetryModule = require(AppChat.Telemetry.useTelemetry)
local AppTelemetryLayerModule = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local TrustedFriendsModalEntry = TrustedContactsModule.TrustedFriendsModalEntry
local FIntUnfilteredThreadsPvDelayMsModule = require(AppChat.Flags.FIntUnfilteredThreadsPvDelayMs)

return function(p1)
	-- upvalues: UseIsAppChatVerticallyConstrainedModule (copy), UseDispatchFunction (copy), UseIsInExperienceModule (copy), UseTelemetryModule (copy), AppTelemetryLayerModule (copy), ReactModule (copy), ConversationOverlayTelemetryModule (copy), SetTabBarVisibleFromChatFunction (copy), PromiseModule (copy), FIntUnfilteredThreadsPvDelayMsModule (copy), RefreshConversationUnfilteredThreadsDetailsModule (copy), ModalTelemetryModule (copy), TrustedFriendsModalEntry (copy)
	local UseIsAppChatVerticallyConstrainedModuleResult = UseIsAppChatVerticallyConstrainedModule()
	local UseDispatchResult = UseDispatchFunction()
	local UseIsInExperienceModuleResult = UseIsInExperienceModule()
	local AnalyticsModalVariant = p1.analyticsModalVariant
	local ConversationId = p1.conversationId
	local UseTelemetryModuleResult = UseTelemetryModule(AppTelemetryLayerModule.Context)
	ReactModule.useEffect(function()
		-- upvalues: AnalyticsModalVariant (copy), UseTelemetryModuleResult (copy), ConversationOverlayTelemetryModule (upval)
		if AnalyticsModalVariant ~= nil then
			UseTelemetryModuleResult.emit(ConversationOverlayTelemetryModule.Events.ModalRendered, { modalVariant = AnalyticsModalVariant })
		end
	end, { AnalyticsModalVariant })
	ReactModule.useEffect(function()
		-- upvalues: UseDispatchResult (copy), SetTabBarVisibleFromChatFunction (upval)
		UseDispatchResult(SetTabBarVisibleFromChatFunction(false))
		
		return function()
			-- upvalues: UseDispatchResult (upval), SetTabBarVisibleFromChatFunction (upval)
			UseDispatchResult(SetTabBarVisibleFromChatFunction(true))
		end
	end, { UseDispatchResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), ConversationId (copy), PromiseModule (upval), FIntUnfilteredThreadsPvDelayMsModule (upval), UseDispatchResult (copy), RefreshConversationUnfilteredThreadsDetailsModule (upval), UseIsInExperienceModuleResult (copy)
		p1.dismissModal()
		
		if ConversationId ~= nil then
			PromiseModule.delay(FIntUnfilteredThreadsPvDelayMsModule / 1000):andThen(function()
				-- upvalues: UseDispatchResult (upval), RefreshConversationUnfilteredThreadsDetailsModule (upval), ConversationId (upval), UseIsInExperienceModuleResult (upval)
				UseDispatchResult(RefreshConversationUnfilteredThreadsDetailsModule(ConversationId, UseIsInExperienceModuleResult))
			end)
		end
	end, {
		ConversationId,
		UseDispatchResult,
		p1.dismissModal,
		UseIsInExperienceModuleResult
	})
	
	return ReactModule.createElement(TrustedFriendsModalEntry, {
		userId = p1.userId,
		source = p1.source,
		isVerticallyConstrained = UseIsAppChatVerticallyConstrainedModuleResult,
		modalVariantOverride = p1.modalVariantOverride,
		onRequestSent = p1.onRequestSent,
		onRequestAccepted = p1.onRequestAccepted,
		onAcknowledged = ReactModule.useCallback(function()
			-- upvalues: AnalyticsModalVariant (copy), UseTelemetryModuleResult (copy), ConversationOverlayTelemetryModule (upval), ModalTelemetryModule (upval), p1 (copy)
			if AnalyticsModalVariant ~= nil then
				UseTelemetryModuleResult.emit(ConversationOverlayTelemetryModule.Events.ModalAction, {
					modalVariant = AnalyticsModalVariant,
					action = ModalTelemetryModule.Enums.ModalActions.PrimaryCta
				})
			end
			if p1.onAcknowledged ~= nil then
				p1.onAcknowledged()
			end
		end, {
			UseTelemetryModuleResult,
			AnalyticsModalVariant,
			p1.onAcknowledged
		}),
		onClosed = ReactModule.useCallback(function()
			-- upvalues: AnalyticsModalVariant (copy), UseTelemetryModuleResult (copy), ConversationOverlayTelemetryModule (upval), ModalTelemetryModule (upval), UseResult (copy)
			if AnalyticsModalVariant ~= nil then
				UseTelemetryModuleResult.emit(ConversationOverlayTelemetryModule.Events.ModalAction, {
					modalVariant = AnalyticsModalVariant,
					action = ModalTelemetryModule.Enums.ModalActions.Dismiss
				})
			end
			UseResult()
		end, {
			UseResult,
			UseTelemetryModuleResult,
			AnalyticsModalVariant
		})
	})
end