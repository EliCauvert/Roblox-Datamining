-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local _ = require(AppChat.types)
local ConversationTopModal = AppChatNetworkingModule.Constants.ConversationTopModal
local ConversationOverlay = AppChatNetworkingModule.Constants.ConversationOverlay
local EnumScreensModule = require(AppChat.EnumScreens)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseTelemetryModule = require(AppChat.Telemetry.useTelemetry)
local ChatConversationTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local ConversationTopModalTelemetryModule = require(script.Parent.Parent.ConversationTopModalTelemetry)
local ModalTelemetryModule = require(AppChat.Components.ModalTelemetry)
local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
local UseGetOneToOneFriendIdFromConversationIdModule = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)
local _ = require(AppChat.Models.ConversationChannels)
local ConversationBannerModule = require(script.Parent.ConversationBanner)
local Map = {
	[ConversationTopModal.AddTrustedConnection] = {
		onActivatedOverlayVariant = ConversationOverlay.AddTrustedConnectionU18
	},
	[ConversationTopModal.TrustedConnectionRequest] = {
		onActivatedOverlayVariant = ConversationOverlay.TrustedConnectionRequestU18
	}
}
local Data = {
	actionText = "PLACEHOLDER Action",
	bodyText = "PLACEHOLDER Body",
	onDismissed = function() end
}

return ReactModule.memo(function(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseNavigationFunction (copy), Map (copy), UseTelemetryModule (copy), ChatConversationTelemetryLayerModule (copy), UseGetConversationFromIdModule (copy), UseGetOneToOneFriendIdFromConversationIdModule (copy), ReactModule (copy), ConversationTopModalTelemetryModule (copy), ModalTelemetryModule (copy), EnumScreensModule (copy), ConversationBannerModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Data, p1)
	local UseNavigationResult = UseNavigationFunction()
	local Entry = Map[UnionResult.modalVariant]
	local ModalContext: string? = nil
	local UseTelemetryModuleResult = UseTelemetryModule(ChatConversationTelemetryLayerModule.Context)
	local UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule(UnionResult.conversationId)
	
	if UseGetConversationFromIdModuleResult and UseGetConversationFromIdModuleResult.participants then
		ModalContext = table.concat(UseGetConversationFromIdModuleResult.participants, ",")
	end
	local UseGetOneToOneFriendIdFromConversationIdModuleResult = UseGetOneToOneFriendIdFromConversationIdModule(UnionResult.conversationId)
	ReactModule.useEffect(function()
		-- upvalues: UseTelemetryModuleResult (copy), ConversationTopModalTelemetryModule (upval), UnionResult (copy), ModalContext (ref)
		UseTelemetryModuleResult.emit(ConversationTopModalTelemetryModule.Events.ModalRendered, {
			modalVariant = UnionResult.modalVariant,
			modalContext = ModalContext
		})
	end, { UnionResult.modalVariant })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UnionResult (copy), UseTelemetryModuleResult (copy), ConversationTopModalTelemetryModule (upval), ModalTelemetryModule (upval), ModalContext (ref)
		UnionResult.onDismissed()
		UseTelemetryModuleResult.emit(ConversationTopModalTelemetryModule.Events.ModalAction, {
			modalVariant = UnionResult.modalVariant,
			action = ModalTelemetryModule.Enums.ModalActions.Dismiss,
			modalContext = ModalContext
		})
	end, { UnionResult.onDismissed })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: Entry (copy), UseNavigationResult (copy), EnumScreensModule (upval), UseGetOneToOneFriendIdFromConversationIdModuleResult (copy), UnionResult (copy), UseTelemetryModuleResult (copy), ConversationTopModalTelemetryModule (upval), ModalTelemetryModule (upval), ModalContext (ref)
		if Entry then
			UseNavigationResult.navigate(EnumScreensModule.TrustedConnectionsUpsell, {
				isOverlay = true,
				userId = UseGetOneToOneFriendIdFromConversationIdModuleResult,
				modalVariant = Entry.onActivatedOverlayVariant,
				conversationId = UnionResult.conversationId
			})
		end
		UseTelemetryModuleResult.emit(ConversationTopModalTelemetryModule.Events.ModalAction, {
			modalVariant = UnionResult.modalVariant,
			action = ModalTelemetryModule.Enums.ModalActions.PrimaryCta,
			modalContext = ModalContext
		})
	end, {
		UseNavigationResult,
		Entry,
		UseGetOneToOneFriendIdFromConversationIdModuleResult
	})
	
	if Entry then
		return ReactModule.createElement(ConversationBannerModule, {
			actionText = UnionResult.actionText,
			bodyText = UnionResult.bodyText,
			onDismissed = UseResult,
			onActivated = UseResult1,
			layoutOrder = UnionResult.layoutOrder
		})
	else
		return nil
	end
end)