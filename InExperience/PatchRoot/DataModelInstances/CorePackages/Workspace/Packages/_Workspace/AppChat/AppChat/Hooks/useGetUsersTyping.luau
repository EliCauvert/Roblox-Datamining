local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local SelectUsersTypingModule = require(AppChat.Components.ChatConversation.Conversations.Selectors.selectUsersTyping)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local t = {}
local t1 = {}

local function areStringListsEqual(List, p1): boolean
	if #List ~= #p1 then
		return false
	end
	for i, value in List do
		if p1[i] ~= value then
			return false
		end
	end
	return true
end

local function selectLocalUserId(p2)
	return p2.LocalUserId
end

local function selectUsers(p2)
	return p2.Users
end

return function(p2)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), UseSelectorFunction (copy), SelectUsersTypingModule (copy), GetConversationStoreModule (copy), selectLocalUserId (copy), selectUsers (copy), ReactModule (copy), SignalsModule (copy), t (copy), areStringListsEqual (copy), UseSignalStateFunction (copy), t1 (copy)
	if FFlagAppChatUseSignalsForConversationsModule then
		local ConversationStoreModule = GetConversationStoreModule(false)
		local UseSelectorResult = UseSelectorFunction(selectLocalUserId)
		local UseSelectorResult1 = UseSelectorFunction(selectUsers)
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), p2 (copy), t (upval), ConversationStoreModule (copy), UseSelectorResult (copy), areStringListsEqual (upval)
			return SignalsModule.createComputed(function(p3)
				-- upvalues: p2 (upval), t (upval), ConversationStoreModule (upval), UseSelectorResult (upval)
				if not p2 then
					return t
				end
				local Conversation = ConversationStoreModule.getConversation(p2, p3)
				
				if not Conversation or not Conversation.usersTyping then
					return t
				end
				local List = {}
				
				for i, value in pairs(Conversation.usersTyping) do
					if i ~= UseSelectorResult and value then
						table.insert(List, i)
					end
				end
				if #List == 0 then
					return t
				else
					table.sort(List)
					
					return List
				end
			end, areStringListsEqual)
		end, {
			ConversationStoreModule,
			p2 or false,
			UseSelectorResult or false
		})
		UseSignalStateFunction(UseMemoResult)
		local UseMemoResultResult = UseMemoResult(false)
		
		return ReactModule.useMemo(function()
			-- upvalues: UseSelectorResult1 (copy), UseMemoResultResult (copy), t1 (upval)
			if not UseSelectorResult1 or #UseMemoResultResult == 0 then
				return t1
			end
			local List = {}
			
			for _, value in UseMemoResultResult do
				local UseSelectorResultEntry = UseSelectorResult1[value]
				
				if UseSelectorResultEntry ~= nil then
					table.insert(List, UseSelectorResultEntry)
				end
			end
			return if #List == 0 then t1 else List
		end, { UseSelectorResult1, UseMemoResultResult })
	else
		return UseSelectorFunction(function(p3)
			-- upvalues: SelectUsersTypingModule (upval), p2 (copy)
			return SelectUsersTypingModule(p3, p2)
		end)
	end
end