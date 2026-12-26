-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.1ms ]]

local LocalizationService = game:GetService("LocalizationService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SignalsModule = require(Parent.Signals)
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local GetConversationTitleModule = require(AppChat.Conversations.getConversationTitle)
local UseIsUserPendingModule = require(AppChat.Hooks.useIsUserPending)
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

local function getFirstCardAltText(Entry) --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	return if type(Entry) == "table" and type(Entry[1]) == "table" and type(Entry[1].alt_text) == "string" then Entry[1].alt_text else nil
end

local function getContentFirstLine(Text: string)
	if type(Text) == "string" then
		local v1 = Text:split("\n")
		
		return v1 and v1[1] or ""
	else
		return ""
	end
end

local function getHiddenMessageText()
	-- upvalues: Localization (copy), LocalizationService (copy)
	return Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.MessageNotAvailable")
end

local function getStartChattingText()
	-- upvalues: Localization (copy), LocalizationService (copy)
	return Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.StartChatting")
end

local function hasNoMessages(p1): boolean --[[ Line: 74 | Recovered 1 call inlined by the compiler ]]
	return p1.previewMessageId == nil and (p1.previewContent == nil or p1.previewContent == "")
end

local function getUnixTime(p1)
	if p1 == nil then
		return nil
	elseif typeof(p1) == "DateTime" then
		return p1.UnixTimestamp
	elseif type(p1) == "table" and p1.GetUnixTimestamp ~= nil then
		return p1:GetUnixTimestamp()
	else
		return nil
	end
end

local function getLatestUnixSeconds(p1, p2)
	-- upvalues: GetUnixTimestampMillisModule (copy)
	local UnixTimestampMillisModule = GetUnixTimestampMillisModule(p1.lastUpdated)
	local UnixTimestampMillisModule1 = if p2 == nil then nil else GetUnixTimestampMillisModule(p2.created_at)
	local UnixTimestampMillisModule2 = if UnixTimestampMillisModule1 == nil or not (UnixTimestampMillisModule == nil or UnixTimestampMillisModule < UnixTimestampMillisModule1) then UnixTimestampMillisModule else UnixTimestampMillisModule1
	
	return if UnixTimestampMillisModule2 == nil then nil else UnixTimestampMillisModule2 / 1000
end

local function isNewerPreviewThanServer(Conversation, p1): boolean --[[ Line: 108 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetUnixTimestampMillisModule (copy)
	local UnixTimestampMillisModule = GetUnixTimestampMillisModule(Conversation.lastUpdated)
	local UnixTimestampMillisModule1 = GetUnixTimestampMillisModule(p1.created_at)
	
	return UnixTimestampMillisModule1 ~= nil and (UnixTimestampMillisModule == nil or UnixTimestampMillisModule <= UnixTimestampMillisModule1)
end

local function getSubtitle(Conversation, Message)
	-- upvalues: MessageVisibility (copy), Localization (copy), LocalizationService (copy), FFlagEnableExperienceInviteCard (copy), MessageType (copy), FFlagAppChatStartChattingSubtitleModule (copy), getStartChattingText (copy), hasNoMessages (copy), getFirstCardAltText (copy)
	if Message ~= nil then
		local FeatureChatLabelMessageNotAvailable = if Message.visibility == MessageVisibility.Hidden then Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.Chat.Label.MessageNotAvailable") else Message.preview_content or (Message.content_to_display or Message.content)
		
		if (FeatureChatLabelMessageNotAvailable == nil or FFlagEnableExperienceInviteCard and FeatureChatLabelMessageNotAvailable == "") and Message.type == MessageType.System then
			local Cards = Message.cards
			FeatureChatLabelMessageNotAvailable = getFirstCardAltText(Cards) or FeatureChatLabelMessageNotAvailable
		end
		if type(FeatureChatLabelMessageNotAvailable) == "string" then
			local v1 = FeatureChatLabelMessageNotAvailable:split("\n")
			
			return v1 and v1[1] or ""
		else
			return ""
		end
	elseif FFlagAppChatStartChattingSubtitleModule and hasNoMessages(Conversation) then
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

local function getTitle(Conversation) --[[ Line: 133 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: GetConversationTitleModule (copy)
	return GetConversationTitleModule(Conversation) or ""
end

local function getLocatorTitle(Conversation) --[[ Line: 137 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetConversationTitleModule (copy), getTitle (copy)
	return Conversation.title or getTitle(Conversation)
end

local function getCachedGetter(p1, Key, Key1, p2)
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
	-- upvalues: GetConversationTitleModule (copy), SignalsModule (copy), FFlagAppChatDerivedConversationLatestActivityModule (copy), GetUnixTimestampMillisModule (copy), getSubtitle (copy), UseIsUserPendingModule (copy), ShouldShowOSAForConversationModule (copy), ShouldShowU13ChatOptInForConversationModule (copy), DomLocatorsModule (copy), getTitle (copy), isNewerPreviewThanServer (copy), getLocatorTitle (copy)
	local T = {}
	
	local function getNewestPreviewableMessageGetter(Key)
		-- upvalues: T (copy), p3 (copy), p2 (copy), SignalsModule (upval)
		local function v54(p4)
			-- upvalues: p3 (upval), Key (copy), p2 (upval)
			local Message = nil
			for _, Value in p3.getOrderedIds(Key, p4) do
				Message = p2.getMessage(Value, p4)
				
				if Message ~= nil and Message.is_previewable == true then
					return Message
				end
			end
			return nil
		end
		
		local Entry = T[Key]
		
		if Entry then
			local NewestPreviewableMessage = Entry.newestPreviewableMessage
			
			if NewestPreviewableMessage ~= nil then
				return NewestPreviewableMessage
			end
		else
			Entry = {}
			T[Key] = Entry
		end
		local Computed = SignalsModule.createComputed(v54)
		Entry.newestPreviewableMessage = Computed
		
		return Computed
	end
	
	return {
		getTitle = function(Key)
			-- upvalues: T (copy), p1 (copy), GetConversationTitleModule (upval), SignalsModule (upval), getTitle (upval)
			local function v49(p4)
				-- upvalues: p1 (upval), Key (copy), GetConversationTitleModule (upval), getTitle (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return if Conversation == nil then nil else getTitle(Conversation)
			end
			
			local Entry = T[Key]
			
			if Entry then
				local Title = Entry.title
				
				if Title ~= nil then
					return Title
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v49)
			Entry.title = Computed
			
			return Computed
		end,
		getSubtitle = function(Key)
			-- upvalues: T (copy), p1 (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), p3 (copy), p2 (copy), SignalsModule (upval), GetUnixTimestampMillisModule (upval), getSubtitle (upval), isNewerPreviewThanServer (upval)
			local function v59(p4)
				-- upvalues: p1 (upval), Key (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), T (upval), p3 (upval), p2 (upval), SignalsModule (upval), GetUnixTimestampMillisModule (upval), getSubtitle (upval), isNewerPreviewThanServer (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				if Conversation == nil then
					return ""
				end
				repeat
					if not FFlagAppChatDerivedConversationLatestActivityModule then break end
					local function v64(p5)
						-- upvalues: p3 (upval), Key (copy), p2 (upval)
						local Message = nil
						for _, Value in p3.getOrderedIds(Key, p5) do
							Message = p2.getMessage(Value, p5)
							
							if Message ~= nil and Message.is_previewable == true then
								return Message
							end
						end
						return nil
					end
					
					local Entry = T[Key]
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
							T[Key] = Entry
						end
						local Computed = SignalsModule.createComputed(v64)
						Entry.newestPreviewableMessage = Computed
						Callback = Computed
					until true
					local CallbackResult = Callback(p4)
					
					if CallbackResult == nil then break end
					if not isNewerPreviewThanServer(Conversation, CallbackResult) then break end
					return getSubtitle(Conversation, CallbackResult)
				until true
				return getSubtitle(Conversation, if Conversation.previewMessageId == nil then nil else p2.getMessage(Conversation.previewMessageId, p4))
			end
			
			local Entry = T[Key]
			
			if Entry then
				local Subtitle = Entry.subtitle
				
				if Subtitle ~= nil then
					return Subtitle
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v59)
			Entry.subtitle = Computed
			
			return Computed
		end,
		getIsSubtitlePending = function(Key)
			-- upvalues: T (copy), p1 (copy), UseIsUserPendingModule (upval), SignalsModule (upval)
			local function v69(p4)
				-- upvalues: p1 (upval), Key (copy), UseIsUserPendingModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and UseIsUserPendingModule(Conversation)
			end
			
			local Entry = T[Key]
			
			if Entry then
				local IsSubtitlePending = Entry.isSubtitlePending
				
				if IsSubtitlePending ~= nil then
					return IsSubtitlePending
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v69)
			Entry.isSubtitlePending = Computed
			
			return Computed
		end,
		getHasUnreadMessages = function(Key)
			-- upvalues: T (copy), p1 (copy), SignalsModule (upval)
			local function v74(p4): boolean
				-- upvalues: p1 (upval), Key (copy)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and Conversation.hasUnreadMessages == true
			end
			
			local Entry = T[Key]
			
			if Entry then
				local HasUnreadMessages = Entry.hasUnreadMessages
				
				if HasUnreadMessages ~= nil then
					return HasUnreadMessages
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v74)
			Entry.hasUnreadMessages = Computed
			
			return Computed
		end,
		getHasGroupUp = function(Key)
			-- upvalues: T (copy), p1 (copy), SignalsModule (upval)
			local function v79(p4): boolean
				-- upvalues: p1 (upval), Key (copy)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and Conversation.hasGroupUp == true
			end
			
			local Entry = T[Key]
			
			if Entry then
				local HasGroupUp = Entry.hasGroupUp
				
				if HasGroupUp ~= nil then
					return HasGroupUp
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v79)
			Entry.hasGroupUp = Computed
			
			return Computed
		end,
		getShouldShowOSA = function(Key)
			-- upvalues: T (copy), p1 (copy), ShouldShowOSAForConversationModule (upval), SignalsModule (upval)
			local function v84(p4): boolean
				-- upvalues: p1 (upval), Key (copy), ShouldShowOSAForConversationModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and ShouldShowOSAForConversationModule(Conversation) == true
			end
			
			local Entry = T[Key]
			
			if Entry then
				local ShouldShowOSA = Entry.shouldShowOSA
				
				if ShouldShowOSA ~= nil then
					return ShouldShowOSA
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v84)
			Entry.shouldShowOSA = Computed
			
			return Computed
		end,
		getShouldShowU13ChatOptIn = function(Key)
			-- upvalues: T (copy), p1 (copy), ShouldShowU13ChatOptInForConversationModule (upval), SignalsModule (upval)
			local function v89(p4): boolean
				-- upvalues: p1 (upval), Key (copy), ShouldShowU13ChatOptInForConversationModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				return Conversation ~= nil and ShouldShowU13ChatOptInForConversationModule(Conversation) == true
			end
			
			local Entry = T[Key]
			
			if Entry then
				local ShouldShowU13ChatOptIn = Entry.shouldShowU13ChatOptIn
				
				if ShouldShowU13ChatOptIn ~= nil then
					return ShouldShowU13ChatOptIn
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v89)
			Entry.shouldShowU13ChatOptIn = Computed
			
			return Computed
		end,
		getConversationType = function(Key)
			-- upvalues: T (copy), p1 (copy), SignalsModule (upval)
			local function v94(p4)
				-- upvalues: p1 (upval), Key (copy)
				local Conversation = p1.getConversation(Key, p4)
				
				return if Conversation == nil then nil else Conversation.conversationType
			end
			
			local Entry = T[Key]
			
			if Entry then
				local ConversationType = Entry.conversationType
				
				if ConversationType ~= nil then
					return ConversationType
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v94)
			Entry.conversationType = Computed
			
			return Computed
		end,
		getUnixTime = function(Key)
			-- upvalues: T (copy), p1 (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), p3 (copy), p2 (copy), SignalsModule (upval), GetUnixTimestampMillisModule (upval)
			local function v99(p4)
				-- upvalues: p1 (upval), Key (copy), FFlagAppChatDerivedConversationLatestActivityModule (upval), T (upval), p3 (upval), p2 (upval), SignalsModule (upval), GetUnixTimestampMillisModule (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				if FFlagAppChatDerivedConversationLatestActivityModule then
					if Conversation == nil then
						return nil
					end
					local function v104(p5)
						-- upvalues: p3 (upval), Key (copy), p2 (upval)
						local Message = nil
						for _, Value in p3.getOrderedIds(Key, p5) do
							Message = p2.getMessage(Value, p5)
							
							if Message ~= nil and Message.is_previewable == true then
								return Message
							end
						end
						return nil
					end
					
					local Entry = T[Key]
					local CallbackResult = nil
					local Callback = nil
					local UnixTimestampMillisModule = nil
					local UnixTimestampMillisModule1 = nil
					local UnixTimestampMillisModule2 = nil
					
					if Entry then
						local NewestPreviewableMessage = Entry.newestPreviewableMessage
						
						if NewestPreviewableMessage ~= nil then
							Callback = NewestPreviewableMessage
							CallbackResult = Callback(p4)
							UnixTimestampMillisModule = GetUnixTimestampMillisModule(Conversation.lastUpdated)
							UnixTimestampMillisModule1 = if CallbackResult == nil then nil else GetUnixTimestampMillisModule(CallbackResult.created_at)
							UnixTimestampMillisModule2 = if UnixTimestampMillisModule1 == nil or not (UnixTimestampMillisModule == nil or UnixTimestampMillisModule < UnixTimestampMillisModule1) then UnixTimestampMillisModule else UnixTimestampMillisModule1
							
							return if UnixTimestampMillisModule2 == nil then nil else UnixTimestampMillisModule2 / 1000
						end
					else
						Entry = {}
						T[Key] = Entry
					end
					local Computed = SignalsModule.createComputed(v104)
					Entry.newestPreviewableMessage = Computed
					Callback = Computed
					CallbackResult = Callback(p4)
					UnixTimestampMillisModule = GetUnixTimestampMillisModule(Conversation.lastUpdated)
					UnixTimestampMillisModule1 = if CallbackResult == nil then nil else GetUnixTimestampMillisModule(CallbackResult.created_at)
					UnixTimestampMillisModule2 = if UnixTimestampMillisModule1 == nil or not (UnixTimestampMillisModule == nil or UnixTimestampMillisModule < UnixTimestampMillisModule1) then UnixTimestampMillisModule else UnixTimestampMillisModule1
					
					return if UnixTimestampMillisModule2 == nil then nil else UnixTimestampMillisModule2 / 1000
				elseif Conversation == nil then
					return nil
				else
					local LastUpdated = Conversation.lastUpdated
					
					return if LastUpdated == nil then nil elseif typeof(LastUpdated) == "DateTime" then LastUpdated.UnixTimestamp elseif type(LastUpdated) == "table" and LastUpdated.GetUnixTimestamp ~= nil then LastUpdated:GetUnixTimestamp() else nil
				end
			end
			
			local Entry = T[Key]
			
			if Entry then
				local UnixTime = Entry.unixTime
				
				if UnixTime ~= nil then
					return UnixTime
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v99)
			Entry.unixTime = Computed
			
			return Computed
		end,
		getTestId = function(Key)
			-- upvalues: T (copy), p1 (copy), DomLocatorsModule (upval), GetConversationTitleModule (upval), SignalsModule (upval), getTitle (upval), getLocatorTitle (upval)
			local function v113(p4)
				-- upvalues: p1 (upval), Key (copy), DomLocatorsModule (upval), GetConversationTitleModule (upval), getTitle (upval), getLocatorTitle (upval)
				local Conversation = p1.getConversation(Key, p4)
				
				if Conversation == nil then
					return nil
				else
					return DomLocatorsModule.chatLandingConversationEntry(getLocatorTitle(Conversation))
				end
			end
			
			local Entry = T[Key]
			
			if Entry then
				local TestId = Entry.testId
				
				if TestId ~= nil then
					return TestId
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v113)
			Entry.testId = Computed
			
			return Computed
		end,
		getLocatorTitle = function(Key)
			-- upvalues: T (copy), p1 (copy), GetConversationTitleModule (upval), SignalsModule (upval), getTitle (upval)
			local function v118(p4)
				-- upvalues: p1 (upval), Key (copy), GetConversationTitleModule (upval), getTitle (upval)
				local Conversation = p1.getConversation(Key, p4)
				local Title = nil
				
				if Conversation == nil then
					Title = nil
				else
					Title = Conversation.title
					
					if not Title then
						return getTitle(Conversation)
					end
				end
				return Title
			end
			
			local Entry = T[Key]
			
			if Entry then
				local LocatorTitle = Entry.locatorTitle
				
				if LocatorTitle ~= nil then
					return LocatorTitle
				end
			else
				Entry = {}
				T[Key] = Entry
			end
			local Computed = SignalsModule.createComputed(v118)
			Entry.locatorTitle = Computed
			
			return Computed
		end
	}
end