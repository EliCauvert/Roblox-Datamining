-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.7ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local AppChatModule = require(Parent.AppChat)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local ConversationChannelsModule = require(Parent.AppChat.ConversationChannels)
local CreateConversationFromFriendPlaceholderModule = require(Parent.AppChat.createConversationFromFriendPlaceholder)
local FetchConversationDetailsToSignalsModule = require(Parent.AppChat.fetchConversationDetailsToSignals)
local FetchConversationListPageToSignalsModule = require(Parent.AppChat.fetchConversationListPageToSignals)
local GetConversationTitleModule = require(Parent.AppChat.getConversationTitle)
local GetConversationStoreModule = require(Parent.AppChat.GetConversationStore)
local Logger = AppChatModule.Components.ChatConversation.logger

local function getMessageTimestamp(p1) --[[ Line: 75 | Recovered 1 call inlined by the compiler ]]
	if type(p1.created_at) == "string" then
		local Success, Result = pcall(function()
			-- upvalues: p1 (copy)
			return DateTime.fromIsoDate(p1.created_at)
		end)
		
		if Success then
			return Result
		end
	end
	return nil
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

local function getPreviewContent(p1) --[[ Line: 101 | Recovered 3 calls inlined by the compiler ]]
	return p1.preview_content or p1.content
end

local function getMessageUnixTime(p1) --[[ Line: 105 | Recovered 1 call inlined by the compiler ]]
	local Flag = false
	local v1 = nil
	
	if type(p1.created_at) == "string" then
		local Success, Result = pcall(function()
			-- upvalues: p1 (copy)
			return DateTime.fromIsoDate(p1.created_at)
		end)
		
		if Success then
			v1 = Result
		else
			Flag = true
		end
	else
		Flag = true
	end
	if Flag then
		v1 = nil
	end
	return if v1 == nil then nil else v1.UnixTimestamp
end

local function isPreviewableMessage(p1): boolean --[[ Line: 110 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: getPreviewContent (copy)
	return p1 ~= nil and (p1.id ~= nil and (p1.is_previewable == true and getPreviewContent(p1) ~= nil))
end

local function getNewestPreviewableMessage(List)
	-- upvalues: getMessageUnixTime (copy), getPreviewContent (copy), isPreviewableMessage (copy)
	local v1 = nil
	local v2 = nil
	
	for _, Value in List do
		if isPreviewableMessage(Value) then
			local MessageUnixTime = getMessageUnixTime(Value)
			
			if v1 == nil then
				v1 = Value
				v2 = MessageUnixTime
			elseif MessageUnixTime ~= nil and (v2 == nil or v2 < MessageUnixTime) then
				v1 = Value
				v2 = MessageUnixTime
			end
		end
	end
	return v1
end

local function shouldUpdatePreview(Conversation, p1): boolean --[[ Line: 138 | Recovered 1 call inlined by the compiler ]]
	if p1 == nil then
		return true
	else
		local LastUpdated = Conversation.lastUpdated
		local UnixTimestamp = if LastUpdated == nil then nil elseif typeof(LastUpdated) == "DateTime" then LastUpdated.UnixTimestamp elseif type(LastUpdated) == "table" and LastUpdated.GetUnixTimestamp ~= nil then LastUpdated:GetUnixTimestamp() else nil
		
		return UnixTimestamp == nil or UnixTimestamp <= p1.UnixTimestamp
	end
end

local function isUnreadCandidateMessage(p1, p2): boolean --[[ Line: 151 | Recovered 1 call inlined by the compiler ]]
	if p1 == nil or p1.is_badgeable ~= true then
		return false
	else
		local SenderUserId = p1.sender_user_id
		
		return SenderUserId ~= nil and (p2 == nil or p2.localUserId == nil or tostring(SenderUserId) ~= tostring(p2.localUserId))
	end
end

local function hasNewerUnreadMessage(List, p1): boolean
	-- upvalues: getMessageTimestamp (copy), isUnreadCandidateMessage (copy)
	if p1 == nil or p1.hasUnreadMessages ~= true then
		return false
	end
	local UnreadFreshnessLastUpdated = p1.unreadFreshnessLastUpdated
	local UnixTimestamp = (if UnreadFreshnessLastUpdated == nil then nil elseif typeof(UnreadFreshnessLastUpdated) == "DateTime" then UnreadFreshnessLastUpdated.UnixTimestamp elseif type(UnreadFreshnessLastUpdated) == "table" and UnreadFreshnessLastUpdated.GetUnixTimestamp ~= nil then UnreadFreshnessLastUpdated:GetUnixTimestamp() else nil) or 0
	
	for _, Value in List do
		local IsUnreadCandidateMessage: boolean = isUnreadCandidateMessage(Value, p1)
		if IsUnreadCandidateMessage then
			local MessageTimestamp = getMessageTimestamp(Value)
			local UnixTimestamp1 = if MessageTimestamp == nil then nil else MessageTimestamp.UnixTimestamp
			
			if UnixTimestamp1 ~= nil and UnixTimestamp < UnixTimestamp1 then
				return true
			end
		end
	end
	return false
end

return {
	ConversationSource = ConversationChannelsModule.Source,
	createConversationFromFriendPlaceholder = CreateConversationFromFriendPlaceholderModule,
	fetchConversationDetailsToSignals = FetchConversationDetailsToSignalsModule,
	fetchConversationListPageToSignals = FetchConversationListPageToSignalsModule,
	getConversationStore = function()
		-- upvalues: GetConversationStoreModule (copy)
		return GetConversationStoreModule(false)
	end,
	getConversationTitle = GetConversationTitleModule,
	isFriendPlaceholder = function(Text: string, p2): boolean
		-- upvalues: GetConversationStoreModule (copy), ConversationChannelsModule (copy)
		if Text == nil or Text == "" then
			return false
		else
			local Conversation = GetConversationStoreModule(false).getConversation(Text, p2 or false)
			
			return if Conversation == nil then string.sub(Text, 1, 8) == "friends:" else Conversation.source == ConversationChannelsModule.Source.Friends
		end
	end,
	markConversationRead = function(p2, Enabled)
		-- upvalues: GetConversationStoreModule (copy), AppChatNetworkingModule (copy), Logger (copy)
		local ConversationStoreModule = GetConversationStoreModule(false)
		local Conversation = ConversationStoreModule.getConversation(p2, false)
		local IsEnabled = Enabled == true
		
		if Conversation ~= nil then
			if Conversation.hasUnreadMessages == true then
				local Copy = table.clone(Conversation)
				Copy.hasUnreadMessages = false
				ConversationStoreModule.upsertConversation(Copy, false)
				IsEnabled = true
			end
		elseif not IsEnabled then
			return
		end
		if not IsEnabled then return end
		return AppChatNetworkingModule.http.MarkConversationRead(nil, p2):catch(function(Err)
			-- upvalues: Logger (upval), p2 (copy)
			Logger:warning(`Failed to mark conversation read for {p2}: {tostring(Err)}`)
		end)
	end,
	removeConversation = function(p3)
		-- upvalues: GetConversationStoreModule (copy)
		GetConversationStoreModule(false).removeConversation(p3)
	end,
	updateConversationPreviewFromMessages = function(p3, p4, p5)
		-- upvalues: GetConversationStoreModule (copy), FetchConversationListPageToSignalsModule (copy), Logger (copy), hasNewerUnreadMessage (copy), getNewestPreviewableMessage (copy), shouldUpdatePreview (copy), getPreviewContent (copy)
		local ConversationStoreModule = GetConversationStoreModule(false)
		local Conversation = ConversationStoreModule.getConversation(p3, false)
		
		if Conversation == nil then
			if p5 ~= nil and p5.refreshListOnMissingConversation == true then
				FetchConversationListPageToSignalsModule():catch(function(Err)
					-- upvalues: Logger (upval)
					Logger:warning(`Failed to refresh conversation list after realtime update: {tostring(Err)}`)
				end)
			end
			return false, (hasNewerUnreadMessage(p4, p5))
		else
			local v3 = nil
			local NewestPreviewableMessage = getNewestPreviewableMessage(p4)
			
			if NewestPreviewableMessage ~= nil then
				local Flag = false
				local v4 = nil
				
				if type(NewestPreviewableMessage.created_at) == "string" then
					local Success, Result = pcall(function()
						-- upvalues: NewestPreviewableMessage (copy)
						return DateTime.fromIsoDate(NewestPreviewableMessage.created_at)
					end)
					
					if Success then
						v4 = Result
					else
						Flag = true
					end
				else
					Flag = true
				end
				if Flag then
					v4 = nil
				end
				local ShouldUpdatePreview: boolean = shouldUpdatePreview(Conversation, v4)
				if ShouldUpdatePreview then
					v3 = table.clone(Conversation)
					v3.previewMessageId = tostring(NewestPreviewableMessage.id)
					v3.previewContent = getPreviewContent(NewestPreviewableMessage)
					v3.lastUpdated = v4 or DateTime.now()
				end
			end
			local HasNewerUnreadMessage = hasNewerUnreadMessage(p4, p5)
			
			if Conversation.hasUnreadMessages ~= true and HasNewerUnreadMessage then
				v3 = v3 or table.clone(Conversation)
				v3.hasUnreadMessages = true
			end
			if v3 == nil then
				return false, HasNewerUnreadMessage
			else
				ConversationStoreModule.upsertConversation(v3, false)
				
				return true, HasNewerUnreadMessage
			end
		end
	end
}