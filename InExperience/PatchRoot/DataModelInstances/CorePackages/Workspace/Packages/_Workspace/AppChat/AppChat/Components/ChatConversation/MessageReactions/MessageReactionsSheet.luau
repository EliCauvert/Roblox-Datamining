local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ReactModule = require(Parent.React)
local ReactionsUserListModule = require(Parent.ReactionsUserList)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local BackHandlerContextModule = require(AppChat.Contexts.BackHandlerContext)
local EnumsModule = require(AppChat.MessageData.Enums)
local FFlagAppChatCloseEmptyReactionsSheetModule = require(AppChat.Flags.FFlagAppChatCloseEmptyReactionsSheet)
local GetConversationMessageStoreModule = require(AppChat.Stores.GetConversationMessageStore)
local GetMessageReactionsSheetStoreModule = require(AppChat.Stores.GetMessageReactionsSheetStore)
local SendMessageReactionModule = require(AppChat.Stores.GetMessageReactionsStore.sendMessageReaction)
local ReactionTelemetryConstantsModule = require(script.Parent.ReactionTelemetryConstants)
local GetViewerEmoteIdModule = require(script.Parent.getViewerEmoteId)
local UseReactionTelemetryModule = require(script.Parent.useReactionTelemetry)
local UseSheetUserReactionsModule = require(script.Parent.useSheetUserReactions)
local Component = ReactionTelemetryConstantsModule.Component
local EventType = ReactionTelemetryConstantsModule.EventType
local ReactionSource = ReactionTelemetryConstantsModule.ReactionSource

local function closeSheet()
	-- upvalues: GetMessageReactionsSheetStoreModule (copy)
	GetMessageReactionsSheetStoreModule(false).closeSheet()
end

local function OpenSheet(p1)
	-- upvalues: UseSheetUserReactionsModule (copy), SignalsReactModule (copy), LocalUserIdStore (copy), UseLocalizationFunction (copy), UserInputService (copy), ReactModule (copy), SignalsModule (copy), GetConversationMessageStoreModule (copy), EnumsModule (copy), BackHandlerContextModule (copy), closeSheet (copy), UseReactionTelemetryModule (copy), EventType (copy), Component (copy), GetViewerEmoteIdModule (copy), SendMessageReactionModule (copy), ReactionSource (copy), ReactionsUserListModule (copy), FFlagAppChatCloseEmptyReactionsSheetModule (copy)
	local UseSheetUserReactionsModuleResult = UseSheetUserReactionsModule(p1.messageId)
	local UseSignalStateResult = SignalsReactModule.useSignalState(LocalUserIdStore.getCurrentUserId)
	local FeatureChatLabelReactions = UseLocalizationFunction({
		title = "Feature.Chat.Label.Reactions",
		removeHint = if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then "Feature.Chat.Label.TapToRemove" else "Feature.Chat.Label.SelectToRemove"
	})
	local UseSignalStateResult1 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), GetConversationMessageStoreModule (upval), p1 (copy), EnumsModule (upval)
		return SignalsModule.createComputed(function(p2): boolean
			-- upvalues: GetConversationMessageStoreModule (upval), p1 (upval), EnumsModule (upval)
			local Message = GetConversationMessageStoreModule(false).getMessage(p1.messageId, p2)
			
			return Message == nil or Message.visibility == EnumsModule.MessageVisibility.Hidden
		end)
	end, { p1.messageId })))
	local UseContextResult = ReactModule.useContext(BackHandlerContextModule)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), closeSheet (upval)
		return UseContextResult(closeSheet)
	end, { UseContextResult })
	local UseReactionTelemetryModuleResult = UseReactionTelemetryModule(p1.conversationId, p1.messageId)
	ReactModule.useEffect(function()
		-- upvalues: UseReactionTelemetryModuleResult (copy), EventType (upval), Component (upval)
		UseReactionTelemetryModuleResult(EventType.Show, Component.WhoReactedList)
	end, {})
	
	return ReactModule.createElement(ReactionsUserListModule.ReactionsUserListSheet, {
		title = FeatureChatLabelReactions.title,
		userReactions = UseSheetUserReactionsModuleResult,
		localUserId = if UseSignalStateResult1 then nil else UseSignalStateResult,
		tapToRemoveText = FeatureChatLabelReactions.removeHint,
		onRemoveReaction = ReactModule.useCallback(function()
			-- upvalues: GetViewerEmoteIdModule (upval), p1 (copy), SendMessageReactionModule (upval), UseReactionTelemetryModuleResult (copy), EventType (upval), Component (upval), ReactionSource (upval)
			local ViewerEmoteIdModule = GetViewerEmoteIdModule(p1.messageId)
			SendMessageReactionModule(p1.conversationId, p1.messageId, nil)
			UseReactionTelemetryModuleResult(EventType.Remove, Component.ReactionEmoji, ViewerEmoteIdModule, { reaction_source = ReactionSource.WhoReactedList })
		end, {
			p1.conversationId,
			p1.messageId,
			UseReactionTelemetryModuleResult
		}),
		onClose = closeSheet,
		isOpen = if FFlagAppChatCloseEmptyReactionsSheetModule then #UseSheetUserReactionsModuleResult > 0 else nil
	})
end

return ReactModule.memo(function()
	-- upvalues: SignalsReactModule (copy), GetMessageReactionsSheetStoreModule (copy), ReactModule (copy), OpenSheet (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetMessageReactionsSheetStoreModule(false).getOpenSheet)
	
	return if UseSignalStateResult == nil then nil else ReactModule.createElement(OpenSheet, {
		key = UseSignalStateResult.messageId,
		conversationId = UseSignalStateResult.conversationId,
		messageId = UseSignalStateResult.messageId
	})
end)