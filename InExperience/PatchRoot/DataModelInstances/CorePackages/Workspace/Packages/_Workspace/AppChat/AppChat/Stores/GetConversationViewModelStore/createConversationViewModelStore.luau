local LocalizationService = game:GetService("LocalizationService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SignalsModule = require(Parent.Signals)
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local GetConversationTitleModule = require(AppChat.Conversations.getConversationTitle)
local UseIsUserPendingModule = require(AppChat.Hooks.useIsUserPending)
local ConversationHasSquadAccessModule = require(AppChat.Utils.conversationHasSquadAccess)
local GetPartyMessageFunction = require(AppChat.Components.ChatConversation.PartyCards.partyMessageVisibility).getPartyMessage
local ShouldShowOSAForConversationModule = require(AppChat.Utils.shouldShowOSAForConversation)
local ShouldShowU13ChatOptInForConversationModule = require(AppChat.Utils.shouldShowU13ChatOptInForConversation)
local _ = require(AppChat.Stores.GetConversationStore.createConversationStore)
local _ = require(AppChat.Stores.GetConversationMessageStore.createConversationMessageStore)
local _ = require(AppChat.Stores.GetConversationMessageListStore.createConversationMessageListStore)
local GetUnixTimestampMillisModule = require(AppChat.Utils.getUnixTimestampMillis)
local EnumsModule = require(AppChat.MessageData.Enums)
local _ = require(AppChat.MessageData.Types)
local Localization = require(Parent.RobloxAppLocales).Localization
local FFlagEnableExperienceInviteCard = require(Parent.SharedFlags).FFlagEnableExperienceInviteCard
local FFlagAppChatDerivedConversationLatestActivityModule = require(AppChat.Flags.FFlagAppChatDerivedConversationLatestActivity)
local FFlagAppChatStartChattingSubtitleModule = require(AppChat.Flags.FFlagAppChatStartChattingSubtitle)
local MessageType = EnumsModule.MessageType
local MessageVisibility = EnumsModule.MessageVisibility

local function _(Entry)
	return if type(Entry) == "table" and type(Entry[1]) == "table" and type(Entry[1].alt_text) == "string" then Entry[1].alt_text else nil
end

local _ = function(p1)
	-- upvalues: MessageType (copy), MessageVisibility (copy), GetPartyMessageFunction (copy)
	if p1 == nil or p1.type ~= MessageType.System then
		return nil
	elseif p1.visibility == MessageVisibility.Hidden then
		return nil
	else
		local PartyMessage = GetPartyMessageFunction(p1.cards)
		
		return if PartyMessage == nil then nil else PartyMessage.kind
	end
end

local _ = function(Text: string)
	if type(Text) == "string" then
		local v1 = Text:split("\n")
		
		return v1 and v1[1] or ""
	else
		return ""
	end
end

local _ = function()
	-- upvalues: Localization (copy), LocalizationService (copy)
	return Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.MessageNotAvailable")
end

local function getStartChattingText()
	-- upvalues: Localization (copy), LocalizationService (copy)
	return Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.StartChatting")
end

local _ = function(p1): boolean
	return p1.previewMessageId == nil and (p1.previewContent == nil or p1.previewContent == "")
end

local _ = function(p1)
	return if p1 == nil then nil elseif typeof(p1) == "DateTime" then p1.UnixTimestamp elseif type(p1) == "table" and p1.GetUnixTimestamp ~= nil then p1:GetUnixTimestamp() else nil
end

local _ = function(p1, p2)
	-- upvalues: GetUnixTimestampMillisModule (copy)
	local UnixTimestampMillisModule = GetUnixTimestampMillisModule(p1.lastUpdated)
	local UnixTimestampMillisModule1 = if p2 == nil then nil else GetUnixTimestampMillisModule(p2.created_at)
	local UnixTimestampMillisModule2 = if UnixTimestampMillisModule1 == nil or UnixTimestampMillisModule ~= nil and UnixTimestampMillisModule >= UnixTimestampMillisModule1 then UnixTimestampMillisModule else UnixTimestampMillisModule1
	
	return if UnixTimestampMillisModule2 == nil then nil else UnixTimestampMillisModule2 / 1000
end

local _ = function(p1, p2): boolean
	-- upvalues: GetUnixTimestampMillisModule (copy)
	local UnixTimestampMillisModule = GetUnixTimestampMillisModule(p1.lastUpdated)
	local UnixTimestampMillisModule1 = GetUnixTimestampMillisModule(p2.created_at)
	
	return UnixTimestampMillisModule1 ~= nil and (UnixTimestampMillisModule == nil or UnixTimestampMillisModule <= UnixTimestampMillisModule1)
end

local function getSubtitle(Conversation, Message)
	-- upvalues: MessageVisibility (copy), Localization (copy), LocalizationService (copy), FFlagEnableExperienceInviteCard (copy), MessageType (copy), FFlagAppChatStartChattingSubtitleModule (copy), getStartChattingText (copy)
	if Message ~= nil then
		local FeatureChatLabelMessageNotAvailable = if Message.visibility == MessageVisibility.Hidden then Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.MessageNotAvailable") else Message.preview_content or (Message.content_to_display or Message.content)
		
		if (FeatureChatLabelMessageNotAvailable == nil or FFlagEnableExperienceInviteCard and FeatureChatLabelMessageNotAvailable == "") and Message.type == MessageType.System then
			local Cards = Message.cards
			FeatureChatLabelMessageNotAvailable = (if type(Cards) == "table" and type(Cards[1]) == "table" and type(Cards[1].alt_text) == "string" then Cards[1].alt_text else nil) or FeatureChatLabelMessageNotAvailable
		end
		if type(FeatureChatLabelMessageNotAvailable) == "string" then
			local v1 = FeatureChatLabelMessageNotAvailable:split("\n")
			
			return v1 and v1[1] or ""
		else
			return ""
		end
	elseif FFlagAppChatStartChattingSubtitleModule and (Conversation.previewMessageId == nil and (Conversation.previewContent == nil or Conversation.previewContent == "")) then
		return getStartChattingText()
	else
		local PreviewContent: string = Conversation.previewContent
		
		if type(PreviewContent) == "string" then
			local v2 = PreviewContent:split("\n")
			
			return v2 and v2[1] or ""
		else
			return ""
		end
	end
end

local _ = function(p1)
	-- upvalues: GetConversationTitleModule (copy)
	return GetConversationTitleModule(p1) or ""
end

local _ = function(p1)
	-- upvalues: GetConversationTitleModule (copy)
	return p1.title or (GetConversationTitleModule(p1) or "")
end

local _ = function(p1, Key, Key1, p2)
	-- upvalues: SignalsModule (copy)
	local v1 = p1[Key]
	
	if v1 then
		local v2 = v1[Key1]
		
		if v2 ~= nil then
			return v2
		end
	else
		v1 = {}
		p1[Key] = v1
	end
	local Computed = SignalsModule.createComputed(p2)
	v1[Key1] = Computed
	
	return Computed
end

return function(p1, p2, p3)
	-- upvalues: GetConversationTitleModule (copy), SignalsModule (copy), FFlagAppChatDerivedConversationLatestActivityModule (copy), GetUnixTimestampMillisModule (copy), getSubtitle (copy), MessageType (copy), MessageVisibility (copy), GetPartyMessageFunction (copy), ConversationHasSquadAccessModule (copy), UseIsUserPendingModule (copy), ShouldShowOSAForConversationModule (copy), ShouldShowU13ChatOptInForConversationModule (copy), DomLocatorsModule (copy)
	local t = {}
	
	local function _(Key)
		-- upvalues: t (copy), p3 (copy), p2 (copy), SignalsModule (upval)
		local function v58(p4)
			-- upvalues: p3 (upval), Key (copy), p2 (upval)
			local Message = nil
			for _, value in p3.getOrderedIds(Key, p4) do
				Message = p2.getMessage(value, p4)
				
				if Message ~= nil and Message.is_previewable == true then
					return Message
				end
			end
			return nil
		end
		
		local Entry = t[Key]
		
		if Entry then
			local NewestPreviewableMessage = Entry.newestPreviewableMessage
			
			if NewestPreviewableMessage ~= nil then
				return NewestPreviewableMessage
			end
		else
			Entry = {}
			t[Key] = Entry
		end
		local Computed = SignalsModule.createComputed(v58)
		Entry.newestPreviewableMessage = Computed
		
		return Computed
	end
	
	local _ = function(p4, Key, p5)
		-- upvalues: FFlagAppChatDerivedConversationLatestActivityModule (upval), t (copy), p3 (copy), p2 (copy), SignalsModule (upval), GetUnixTimestampMillisModule (upval)
		repeat
			if not FFlagAppChatDerivedConversationLatestActivityModule then break end
			local function v63(p6)
				-- upvalues: p3 (upval), Key (copy), p2 (upval)
				local Message = nil
				for _, value in p3.getOrderedIds(Key, p6) do
					Message = p2.getMessage(value, p6)
					
					if Message ~= nil and Message.is_previewable == true then
						return Message
					end
				end
				return nil
			end
			
			local Entry = t[Key]
			local Callback = nil
			repeat
				if Entry then
					local NewestPreviewableMessage = Entry.newestPreviewableMessage
					
					if NewestPreviewableMessage ~= nil then
						Callback = NewestPreviewableMessage
						break
					end
				else
					Entry = {}
					t[Key] = Entry
				end
				local Computed = SignalsModule.createComputed(v63)
				Entry.newestPreviewableMessage = Computed
				Callback = Computed
			until true
			local CallbackResult = Callback(p5)
			
			if CallbackResult == nil then break end
			local UnixTimestampMillisModule = GetUnixTimestampMillisModule(p4.lastUpdated)
			local UnixTimestampMillisModule1 = GetUnixTimestampMillisModule(CallbackResult.created_at)
			
			if UnixTimestampMillisModule1 == nil or UnixTimestampMillisModule ~= nil and UnixTimestampMillisModule > UnixTimestampMillisModule1 then break end
			return CallbackResult
		until true
		return if p4.previewMessageId == nil then nil else p2.getMessage(p4.previewMessageId, p5)
	end
	
	return {
		getTitle = function(Key)
			-- upvalues: t (copy), p1 (copy), GetConversationTitleModule (upval), SignalsModule (upval)
			local function v53(p4)
				-- upvalues: p1 (upval), Key (copy), GetConversationTitleModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return if Conversation == nil then nil else GetConversationTitleModule(Conversation) or ""
			end
			
			local Entry = t[Key]
			
			if Entry then
				local Title = Entry.title
				
				if Title ~= nil then
					return Title
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v53)
			Entry.title = Computed
			
			return Computed
		end,
		getSubtitle = function(Key)
			-- upvalues: t (copy), p1 (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), p3 (copy), p2 (copy), SignalsModule (upval), GetUnixTimestampMillisModule (upval), getSubtitle (upval)
			local function v70(p4)
				-- upvalues: p1 (upval), Key (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), t (upval), p3 (upval), p2 (upval), SignalsModule (upval), GetUnixTimestampMillisModule (upval), getSubtitle (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				if Conversation == nil then
					return ""
				end
				repeat
					if not FFlagAppChatDerivedConversationLatestActivityModule then break end
					local function v75(p5)
						-- upvalues: p3 (upval), Key (copy), p2 (upval)
						local Message = nil
						for _, value in p3.getOrderedIds(Key, p5) do
							Message = p2.getMessage(value, p5)
							
							if Message ~= nil and Message.is_previewable == true then
								return Message
							end
						end
						return nil
					end
					
					local Entry = t[Key]
					local Callback = nil
					repeat
						if Entry then
							local NewestPreviewableMessage = Entry.newestPreviewableMessage
							
							if NewestPreviewableMessage ~= nil then
								Callback = NewestPreviewableMessage
								break
							end
						else
							Entry = {}
							t[Key] = Entry
						end
						local Computed = SignalsModule.createComputed(v75)
						Entry.newestPreviewableMessage = Computed
						Callback = Computed
					until true
					local CallbackResult = Callback(p4)
					
					if CallbackResult == nil then break end
					local UnixTimestampMillisModule = GetUnixTimestampMillisModule(Conversation.lastUpdated)
					local UnixTimestampMillisModule1 = GetUnixTimestampMillisModule(CallbackResult.created_at)
					
					if UnixTimestampMillisModule1 == nil or UnixTimestampMillisModule ~= nil and UnixTimestampMillisModule > UnixTimestampMillisModule1 then break end
					return getSubtitle(Conversation, CallbackResult)
				until true
				return getSubtitle(Conversation, if Conversation.previewMessageId == nil then nil else p2.getMessage(Conversation.previewMessageId, p4))
			end
			
			local Entry = t[Key]
			
			if Entry then
				local Subtitle = Entry.subtitle
				
				if Subtitle ~= nil then
					return Subtitle
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v70)
			Entry.subtitle = Computed
			
			return Computed
		end,
		getIsSubtitlePending = function(Key)
			-- upvalues: t (copy), p1 (copy), UseIsUserPendingModule (upval), SignalsModule (upval)
			local function v117(p4)
				-- upvalues: p1 (upval), Key (copy), UseIsUserPendingModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and UseIsUserPendingModule(Conversation)
			end
			
			local Entry = t[Key]
			
			if Entry then
				local IsSubtitlePending = Entry.isSubtitlePending
				
				if IsSubtitlePending ~= nil then
					return IsSubtitlePending
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v117)
			Entry.isSubtitlePending = Computed
			
			return Computed
		end,
		getHasUnreadMessages = function(Key)
			-- upvalues: t (copy), p1 (copy), SignalsModule (upval)
			local function v122(p4): boolean
				-- upvalues: p1 (upval), Key (copy)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and Conversation.hasUnreadMessages == true
			end
			
			local Entry = t[Key]
			
			if Entry then
				local HasUnreadMessages = Entry.hasUnreadMessages
				
				if HasUnreadMessages ~= nil then
					return HasUnreadMessages
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v122)
			Entry.hasUnreadMessages = Computed
			
			return Computed
		end,
		getHasGroupUp = function(Key)
			-- upvalues: t (copy), p1 (copy), SignalsModule (upval)
			local function v127(p4): boolean
				-- upvalues: p1 (upval), Key (copy)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and Conversation.hasGroupUp == true
			end
			
			local Entry = t[Key]
			
			if Entry then
				local HasGroupUp = Entry.hasGroupUp
				
				if HasGroupUp ~= nil then
					return HasGroupUp
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v127)
			Entry.hasGroupUp = Computed
			
			return Computed
		end,
		getIsPreviewPartyMessage = function(Key)
			-- upvalues: t (copy), p1 (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), p3 (copy), p2 (copy), SignalsModule (upval), GetUnixTimestampMillisModule (upval), MessageType (upval), MessageVisibility (upval), GetPartyMessageFunction (upval)
			local function v82(p4): boolean
				-- upvalues: p1 (upval), Key (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), t (upval), p3 (upval), p2 (upval), SignalsModule (upval), GetUnixTimestampMillisModule (upval), MessageType (upval), MessageVisibility (upval), GetPartyMessageFunction (upval)
				local Conversation = p1.getConversation(Key, p4)
				local Message = nil
				
				if Conversation == nil then
					return false
				end
				repeat
					if FFlagAppChatDerivedConversationLatestActivityModule then
						local function v87(p5)
							-- upvalues: p3 (upval), Key (copy), p2 (upval)
							local Message = nil
							for _, value in p3.getOrderedIds(Key, p5) do
								Message = p2.getMessage(value, p5)
								
								if Message ~= nil and Message.is_previewable == true then
									return Message
								end
							end
							return nil
						end
						
						local Entry = t[Key]
						local Callback = nil
						repeat
							if Entry then
								local NewestPreviewableMessage = Entry.newestPreviewableMessage
								
								if NewestPreviewableMessage ~= nil then
									Callback = NewestPreviewableMessage
									break
								end
							else
								Entry = {}
								t[Key] = Entry
							end
							local Computed = SignalsModule.createComputed(v87)
							Entry.newestPreviewableMessage = Computed
							Callback = Computed
						until true
						local CallbackResult = Callback(p4)
						
						if CallbackResult ~= nil then
							local UnixTimestampMillisModule = GetUnixTimestampMillisModule(Conversation.lastUpdated)
							local UnixTimestampMillisModule1 = GetUnixTimestampMillisModule(CallbackResult.created_at)
							
							if UnixTimestampMillisModule1 ~= nil and (UnixTimestampMillisModule == nil or UnixTimestampMillisModule <= UnixTimestampMillisModule1) then
								Message = CallbackResult
								break
							end
						end
					end
					Message = if Conversation.previewMessageId == nil then nil else p2.getMessage(Conversation.previewMessageId, p4)
				until true
				local Kind = nil
				if Message == nil or Message.type ~= MessageType.System then
					Kind = nil
				elseif Message.visibility == MessageVisibility.Hidden then
					Kind = nil
				else
					local PartyMessage = GetPartyMessageFunction(Message.cards)
					Kind = if PartyMessage == nil then nil else PartyMessage.kind
				end
				return Kind ~= nil
			end
			
			local Entry = t[Key]
			
			if Entry then
				local IsPreviewPartyMessage = Entry.isPreviewPartyMessage
				
				if IsPreviewPartyMessage ~= nil then
					return IsPreviewPartyMessage
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v82)
			Entry.isPreviewPartyMessage = Computed
			
			return Computed
		end,
		getIsPreviewPartyEnded = function(Key)
			-- upvalues: t (copy), p1 (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), p3 (copy), p2 (copy), SignalsModule (upval), GetUnixTimestampMillisModule (upval), MessageType (upval), MessageVisibility (upval), GetPartyMessageFunction (upval)
			local function v97(p4): boolean
				-- upvalues: p1 (upval), Key (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), t (upval), p3 (upval), p2 (upval), SignalsModule (upval), GetUnixTimestampMillisModule (upval), MessageType (upval), MessageVisibility (upval), GetPartyMessageFunction (upval)
				local Conversation = p1.getConversation(Key, p4)
				local Message = nil
				
				if Conversation == nil then
					return false
				end
				repeat
					if FFlagAppChatDerivedConversationLatestActivityModule then
						local function v102(p5)
							-- upvalues: p3 (upval), Key (copy), p2 (upval)
							local Message = nil
							for _, value in p3.getOrderedIds(Key, p5) do
								Message = p2.getMessage(value, p5)
								
								if Message ~= nil and Message.is_previewable == true then
									return Message
								end
							end
							return nil
						end
						
						local Entry = t[Key]
						local Callback = nil
						repeat
							if Entry then
								local NewestPreviewableMessage = Entry.newestPreviewableMessage
								
								if NewestPreviewableMessage ~= nil then
									Callback = NewestPreviewableMessage
									break
								end
							else
								Entry = {}
								t[Key] = Entry
							end
							local Computed = SignalsModule.createComputed(v102)
							Entry.newestPreviewableMessage = Computed
							Callback = Computed
						until true
						local CallbackResult = Callback(p4)
						
						if CallbackResult ~= nil then
							local UnixTimestampMillisModule = GetUnixTimestampMillisModule(Conversation.lastUpdated)
							local UnixTimestampMillisModule1 = GetUnixTimestampMillisModule(CallbackResult.created_at)
							
							if UnixTimestampMillisModule1 ~= nil and (UnixTimestampMillisModule == nil or UnixTimestampMillisModule <= UnixTimestampMillisModule1) then
								Message = CallbackResult
								break
							end
						end
					end
					Message = if Conversation.previewMessageId == nil then nil else p2.getMessage(Conversation.previewMessageId, p4)
				until true
				local Kind = nil
				if Message == nil or Message.type ~= MessageType.System then
					Kind = nil
				elseif Message.visibility == MessageVisibility.Hidden then
					Kind = nil
				else
					local PartyMessage = GetPartyMessageFunction(Message.cards)
					Kind = if PartyMessage == nil then nil else PartyMessage.kind
				end
				return Kind == "ended"
			end
			
			local Entry = t[Key]
			
			if Entry then
				local IsPreviewPartyEnded = Entry.isPreviewPartyEnded
				
				if IsPreviewPartyEnded ~= nil then
					return IsPreviewPartyEnded
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v97)
			Entry.isPreviewPartyEnded = Computed
			
			return Computed
		end,
		getHasPartyAccess = function(Key)
			-- upvalues: t (copy), p1 (copy), ConversationHasSquadAccessModule (upval), SignalsModule (upval)
			local function v112(p4)
				-- upvalues: p1 (upval), Key (copy), ConversationHasSquadAccessModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and ConversationHasSquadAccessModule(Conversation)
			end
			
			local Entry = t[Key]
			
			if Entry then
				local HasPartyAccess = Entry.hasPartyAccess
				
				if HasPartyAccess ~= nil then
					return HasPartyAccess
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v112)
			Entry.hasPartyAccess = Computed
			
			return Computed
		end,
		getShouldShowOSA = function(Key)
			-- upvalues: t (copy), p1 (copy), ShouldShowOSAForConversationModule (upval), SignalsModule (upval)
			local function v132(p4): boolean
				-- upvalues: p1 (upval), Key (copy), ShouldShowOSAForConversationModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and ShouldShowOSAForConversationModule(Conversation) == true
			end
			
			local Entry = t[Key]
			
			if Entry then
				local ShouldShowOSA = Entry.shouldShowOSA
				
				if ShouldShowOSA ~= nil then
					return ShouldShowOSA
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v132)
			Entry.shouldShowOSA = Computed
			
			return Computed
		end,
		getShouldShowU13ChatOptIn = function(Key)
			-- upvalues: t (copy), p1 (copy), ShouldShowU13ChatOptInForConversationModule (upval), SignalsModule (upval)
			local function v137(p4): boolean
				-- upvalues: p1 (upval), Key (copy), ShouldShowU13ChatOptInForConversationModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and ShouldShowU13ChatOptInForConversationModule(Conversation) == true
			end
			
			local Entry = t[Key]
			
			if Entry then
				local ShouldShowU13ChatOptIn = Entry.shouldShowU13ChatOptIn
				
				if ShouldShowU13ChatOptIn ~= nil then
					return ShouldShowU13ChatOptIn
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v137)
			Entry.shouldShowU13ChatOptIn = Computed
			
			return Computed
		end,
		getConversationType = function(Key)
			-- upvalues: t (copy), p1 (copy), SignalsModule (upval)
			local function v142(p4)
				-- upvalues: p1 (upval), Key (copy)
				local Conversation = p1.getConversation(Key, p4)
				
				return if Conversation == nil then nil else Conversation.conversationType
			end
			
			local Entry = t[Key]
			
			if Entry then
				local ConversationType = Entry.conversationType
				
				if ConversationType ~= nil then
					return ConversationType
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v142)
			Entry.conversationType = Computed
			
			return Computed
		end,
		getUnixTime = function(Key)
			-- upvalues: t (copy), p1 (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), p3 (copy), p2 (copy), SignalsModule (upval), GetUnixTimestampMillisModule (upval)
			local function v147(p4)
				-- upvalues: p1 (upval), Key (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), t (upval), p3 (upval), p2 (upval), SignalsModule (upval), GetUnixTimestampMillisModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				if FFlagAppChatDerivedConversationLatestActivityModule then
					if Conversation == nil then
						return nil
					end
					local function v152(p5)
						-- upvalues: p3 (upval), Key (copy), p2 (upval)
						local Message = nil
						for _, value in p3.getOrderedIds(Key, p5) do
							Message = p2.getMessage(value, p5)
							
							if Message ~= nil and Message.is_previewable == true then
								return Message
							end
						end
						return nil
					end
					
					local Entry = t[Key]
					local Callback = nil
					repeat
						if Entry then
							local NewestPreviewableMessage = Entry.newestPreviewableMessage
							
							if NewestPreviewableMessage ~= nil then
								Callback = NewestPreviewableMessage
								break
							end
						else
							Entry = {}
							t[Key] = Entry
						end
						local Computed = SignalsModule.createComputed(v152)
						Entry.newestPreviewableMessage = Computed
						Callback = Computed
					until true
					local CallbackResult = Callback(p4)
					local UnixTimestampMillisModule = GetUnixTimestampMillisModule(Conversation.lastUpdated)
					local UnixTimestampMillisModule1 = if CallbackResult == nil then nil else GetUnixTimestampMillisModule(CallbackResult.created_at)
					local UnixTimestampMillisModule2 = if UnixTimestampMillisModule1 == nil or UnixTimestampMillisModule ~= nil and UnixTimestampMillisModule >= UnixTimestampMillisModule1 then UnixTimestampMillisModule else UnixTimestampMillisModule1
					
					return if UnixTimestampMillisModule2 == nil then nil else UnixTimestampMillisModule2 / 1000
				elseif Conversation == nil then
					return nil
				else
					local LastUpdated = Conversation.lastUpdated
					
					return if LastUpdated == nil then nil elseif typeof(LastUpdated) == "DateTime" then LastUpdated.UnixTimestamp elseif type(LastUpdated) == "table" and LastUpdated.GetUnixTimestamp ~= nil then LastUpdated:GetUnixTimestamp() else nil
				end
			end
			
			local Entry = t[Key]
			
			if Entry then
				local UnixTime = Entry.unixTime
				
				if UnixTime ~= nil then
					return UnixTime
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v147)
			Entry.unixTime = Computed
			
			return Computed
		end,
		getTestId = function(Key)
			-- upvalues: t (copy), p1 (copy), DomLocatorsModule (upval), GetConversationTitleModule (upval), SignalsModule (upval)
			local function v161(p4)
				-- upvalues: p1 (upval), Key (copy), DomLocatorsModule (upval), GetConversationTitleModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return if Conversation == nil then nil else DomLocatorsModule.chatLandingConversationEntry(Conversation.title or (GetConversationTitleModule(Conversation) or ""))
			end
			
			local Entry = t[Key]
			
			if Entry then
				local TestId = Entry.testId
				
				if TestId ~= nil then
					return TestId
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v161)
			Entry.testId = Computed
			
			return Computed
		end,
		getLocatorTitle = function(Key)
			-- upvalues: t (copy), p1 (copy), GetConversationTitleModule (upval), SignalsModule (upval)
			local function v166(p4)
				-- upvalues: p1 (upval), Key (copy), GetConversationTitleModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				local Title = nil
				
				if Conversation == nil then
					Title = nil
				else
					Title = Conversation.title
					
					if not Title then
						return GetConversationTitleModule(Conversation) or ""
					end
				end
				return Title
			end
			
			local Entry = t[Key]
			
			if Entry then
				local LocatorTitle = Entry.locatorTitle
				
				if LocatorTitle ~= nil then
					return LocatorTitle
				end
			else
				Entry = {}
				t[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v166)
			Entry.locatorTitle = Computed
			
			return Computed
		end
	}
end