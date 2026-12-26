-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactionsModule = require(Parent.Reactions)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ConstantsModule = require(AppChat.Stores.GetEmojiSetsStore.Constants)
local GetEmojiSetsStoreModule = require(AppChat.Stores.GetEmojiSetsStore)
local GetMessageReactionPickerStoreModule = require(AppChat.Stores.GetMessageReactionPickerStore)
local GetMessageReactionsViewModelStoreModule = require(AppChat.Stores.GetMessageReactionsViewModelStore)
local SendMessageReactionModule = require(AppChat.Stores.GetMessageReactionsStore.sendMessageReaction)
local ReactionTelemetryConstantsModule = require(script.Parent.ReactionTelemetryConstants)
local GetViewerEmoteIdModule = require(script.Parent.getViewerEmoteId)
local UseReactionTelemetryModule = require(script.Parent.useReactionTelemetry)
local ClickAction = ReactionTelemetryConstantsModule.ClickAction
local Component = ReactionTelemetryConstantsModule.Component
local EventType = ReactionTelemetryConstantsModule.EventType
local ReactionSource = ReactionTelemetryConstantsModule.ReactionSource
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide

local function useViewerReactionType(MessageId)
	-- upvalues: ReactModule (copy), GetMessageReactionsViewModelStoreModule (copy), SignalsModule (copy), GetEmojiSetsStoreModule (copy), SignalsReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetMessageReactionsViewModelStoreModule (upval), MessageId (copy), SignalsModule (upval), GetEmojiSetsStoreModule (upval)
		local DisplayReactions = GetMessageReactionsViewModelStoreModule(false).getDisplayReactions(MessageId)
		
		return (SignalsModule.createComputed(function(p1)
			-- upvalues: DisplayReactions (copy), GetEmojiSetsStoreModule (upval)
			for _, Value in DisplayReactions(p1) do
				if Value.has_user_reacted then
					return GetEmojiSetsStoreModule(p1).getReactionType(Value.emote_id, p1)
				end
			end
			return nil
		end))
	end, { MessageId })
	SignalsReactModule.useSignalState(UseMemoResult)
	
	return UseMemoResult(false)
end

return function(p1, IsOpen, AnchorRef)
	-- upvalues: FoundationModule (copy), GetMessageReactionPickerStoreModule (copy), UseReactionTelemetryModule (copy), ReactModule (copy), EventType (copy), Component (copy), useViewerReactionType (copy), GetEmojiSetsStoreModule (copy), GetViewerEmoteIdModule (copy), SendMessageReactionModule (copy), ClickAction (copy), ReactionSource (copy), ConstantsModule (copy), ReactionsModule (copy), PopoverSide (copy), PopoverAlign (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local MessageReactionPickerStoreModule = GetMessageReactionPickerStoreModule(false)
	local ConversationId = p1.conversationId
	local MessageId = p1.messageId
	local UseReactionTelemetryModuleResult = UseReactionTelemetryModule(ConversationId, MessageId)
	ReactModule.useEffect(function()
		-- upvalues: IsOpen (copy), UseReactionTelemetryModuleResult (copy), EventType (upval), Component (upval), p1 (copy)
		if IsOpen then
			UseReactionTelemetryModuleResult(EventType.Show, Component.ReactionBar, nil, { open_source = p1.openSource })
		end
	end, { p1, IsOpen })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: MessageReactionPickerStoreModule (copy), UseReactionTelemetryModuleResult (copy), EventType (upval), Component (upval)
		if MessageReactionPickerStoreModule.getOpenPicker(false) ~= nil then
			UseReactionTelemetryModuleResult(EventType.Dismiss, Component.ReactionBar)
			MessageReactionPickerStoreModule.closePicker()
		end
	end, {
		MessageReactionPickerStoreModule,
		UseReactionTelemetryModuleResult
	})
	local UseViewerReactionTypeResult = useViewerReactionType(MessageId)
	
	return {
		isOpen = IsOpen,
		anchorRef = AnchorRef,
		onReactionSelected = ReactModule.useCallback(function(p2, _)
			-- upvalues: MessageReactionPickerStoreModule (copy), GetEmojiSetsStoreModule (upval), UseViewerReactionTypeResult (copy), GetViewerEmoteIdModule (upval), MessageId (copy), SendMessageReactionModule (upval), ConversationId (copy), ClickAction (upval), UseReactionTelemetryModuleResult (copy), EventType (upval), Component (upval), ReactionSource (upval)
			MessageReactionPickerStoreModule.closePicker()
			local EmojiSetsStoreModule = GetEmojiSetsStoreModule(false)
			local IsUseViewerReactionTypeResultMatch = p2 == UseViewerReactionTypeResult
			local EmoteId = if IsUseViewerReactionTypeResultMatch then nil else EmojiSetsStoreModule.getEmoteId(p2, false)
			
			if not IsUseViewerReactionTypeResultMatch and EmoteId == nil then return end
			local ViewerEmoteIdModule = GetViewerEmoteIdModule(MessageId)
			SendMessageReactionModule(ConversationId, MessageId, EmoteId)
			UseReactionTelemetryModuleResult(EventType.Click, Component.ReactionEmoji, EmoteId or ViewerEmoteIdModule, {
				action = if IsUseViewerReactionTypeResultMatch then ClickAction.RemoveExisting elseif ViewerEmoteIdModule == nil then ClickAction.AttachNew else ClickAction.ReplaceExisting
			})
			
			if IsUseViewerReactionTypeResultMatch then
				UseReactionTelemetryModuleResult(EventType.Remove, Component.ReactionEmoji, ViewerEmoteIdModule, { reaction_source = ReactionSource.ReactionBar })
			else
				UseReactionTelemetryModuleResult(EventType.Sent, Component.ReactionEmoji, EmoteId, {
					reaction_source = ReactionSource.ReactionBar,
					previous_reaction_emoji_id = ViewerEmoteIdModule
				})
			end
		end, {
			MessageReactionPickerStoreModule,
			ConversationId,
			MessageId,
			UseViewerReactionTypeResult,
			UseReactionTelemetryModuleResult
		}),
		onDismiss = UseResult,
		reactions = ConstantsModule.PICKER_REACTION_ORDER,
		reactionSize = ReactionsModule.Enums.ReactionSize.Medium,
		selectedReactions = ReactModule.useMemo(function()
			-- upvalues: UseViewerReactionTypeResult (copy)
			return if UseViewerReactionTypeResult == nil then nil else { [UseViewerReactionTypeResult] = true }
		end, { UseViewerReactionTypeResult }),
		side = {
			position = PopoverSide.Top,
			offset = UseTokensResult.Size.Size_300
		},
		align = if p1.isIncoming then PopoverAlign.Start else PopoverAlign.End
	}
end