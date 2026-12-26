-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local PromiseModule = require(Parent.Promise)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local ConversationRoduxSeedModule = require(AppChat.Utils.ConversationRoduxSeed)
local GetConversationMessageListStoreModule = require(AppChat.Stores.GetConversationMessageListStore)
local GetConversationMessageStoreModule = require(AppChat.Stores.GetConversationMessageStore)
local MessageStatus = require(AppChat.MessageData.Enums).MessageStatus
local ReconciledPushHistoryModule = require(AppChat.Conversations.Actions.ReconciledPushHistory)
local NewResult = require(AppChat.Logger):new(script.Name)

return function(p1)
	-- upvalues: ConversationRoduxSeedModule (copy), GetConversationMessageListStoreModule (copy), GetConversationMessageStoreModule (copy), MessageStatus (copy), PromiseModule (copy), AppChatNetworkingModule (copy), FFlagAppChatEnableReactions (copy), ReconciledPushHistoryModule (copy), NewResult (copy)
	return function(p2)
		-- upvalues: p1 (copy), ConversationRoduxSeedModule (upval), GetConversationMessageListStoreModule (upval), GetConversationMessageStoreModule (upval), MessageStatus (upval), PromiseModule (upval), AppChatNetworkingModule (upval), FFlagAppChatEnableReactions (upval), ReconciledPushHistoryModule (upval), NewResult (upval)
		local function getConversation() --[[ Line: 21 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: p2 (copy), p1 (upval)
			local ChatAppReducer = p2:getState().ChatAppReducer
			
			return if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
		end
		
		
		local Conversation = getConversation()
		
		if ConversationRoduxSeedModule.isFriendsPlaceholderConversation(p1, Conversation) then
			return nil
		end
		local ConversationMessageListStoreModule = GetConversationMessageListStoreModule(false)
		local PushHistory = ConversationMessageListStoreModule.getPushHistory(p1)
		
		if not PushHistory then
			return nil
		end
		local AnchorId = PushHistory.anchorId
		
		if not AnchorId then
			local OrderedIds = ConversationMessageListStoreModule.getOrderedIds(p1, false)
			local ConversationMessageStoreModule = GetConversationMessageStoreModule(false)
			AnchorId = if Conversation then Conversation.messages:GetIds()[1] else nil
			for i = #OrderedIds, 1, -1 do
				local Message = ConversationMessageStoreModule.getMessage(OrderedIds[i], false)
				
				if not Message or Message.status == MessageStatus.Pending or Message.status == MessageStatus.Failed then
					continue
				end
				AnchorId = OrderedIds[i]
				break
			end
			PushHistory.anchorId = AnchorId
		end
		local Prepared = {}
		PushHistory.prepared = Prepared
		
		return function()
			-- upvalues: PushHistory (copy), Prepared (copy), ConversationMessageListStoreModule (copy), p1 (upval), p2 (copy), PromiseModule (upval), AppChatNetworkingModule (upval), FFlagAppChatEnableReactions (upval), ReconciledPushHistoryModule (upval), AnchorId (ref), NewResult (upval), getConversation (copy)
			if PushHistory.prepared == Prepared and ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory) then
				if getConversation() then
					PushHistory.prepared = nil
					local Resume = nil
					local T = {}
					local v1 = nil
					local Id = nil
					local Value = nil
					
					local function isCurrent() --[[ Line: 68 | Recovered 5 calls inlined by the compiler ]]
						-- upvalues: ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (ref), p2 (upval), getConversation (upval)
						local IsCurrentPushHistory = ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory)
						
						if IsCurrentPushHistory then
							IsCurrentPushHistory = false
							
							if PushHistory.backfill ~= nil then
								IsCurrentPushHistory = false
								
								if PushHistory.backfill.resume == Resume then
									IsCurrentPushHistory = getConversation() ~= nil
								end
							end
						end
						return IsCurrentPushHistory
					end
					
					local function fetchPage(A)
						-- upvalues: AppChatNetworkingModule (upval), p1 (upval), v1 (ref), FFlagAppChatEnableReactions (upval), ConversationMessageListStoreModule (upval), PushHistory (upval), Resume (ref), p2 (upval), ReconciledPushHistoryModule (upval), Id (ref), Value (ref), AnchorId (upval), T (copy), fetchPage (copy), isCurrent (copy)
						return AppChatNetworkingModule.http.GetConversationMessages(nil, p1, v1, FFlagAppChatEnableReactions):andThen(function(Result)
							-- upvalues: ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (upval), p2 (upval), ReconciledPushHistoryModule (upval), Id (upval), Value (upval), AnchorId (upval), T (upval), v1 (upval), A (copy), fetchPage (upval), isCurrent (upval)
							if not isCurrent() then return end
							local ResponseBody = Result.responseBody
							local v2 = ReconciledPushHistoryModule(p1, ResponseBody.messages, Id)
							local Messages = v2.messages
							local Message = Messages[1]
							Value = Value or (if Message then Message.id else nil)
							local Flag = AnchorId == nil
							
							for _, Message1 in Messages do
								if Message1.id == AnchorId then
									Flag = true
									break
								end
							end
							local Message1 = Messages[#Messages]
							
							if Message1 then
								p2:dispatch(v2)
								Id = Message1.id
							end
							local NextCursor = ResponseBody.next_cursor
							if not isCurrent() then return end
							if Flag or not NextCursor or NextCursor == "" then
								if Value and PushHistory.anchorId == AnchorId then
									PushHistory.anchorId = Value
								end
								PushHistory.backfill = nil
							elseif T[NextCursor] then
								PushHistory.backfill = nil
							else
								v1 = NextCursor
								T[NextCursor] = true
								
								if A > 1 then
									return fetchPage(A - 1)
								end
							end
							return nil
						end)
					end
					
					local Flag = false
					
					local function run(A)
						-- upvalues: Flag (ref), ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (ref), p2 (upval), PromiseModule (upval), AppChatNetworkingModule (upval), v1 (ref), FFlagAppChatEnableReactions (upval), ReconciledPushHistoryModule (upval), Id (ref), Value (ref), AnchorId (upval), T (copy), fetchPage (copy), NewResult (upval), isCurrent (copy)
						if not Flag then
							if isCurrent() then
								Flag = true
								
								return AppChatNetworkingModule.http.GetConversationMessages(nil, p1, v1, FFlagAppChatEnableReactions):andThen(function(Result)
									-- upvalues: ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (upval), p2 (upval), ReconciledPushHistoryModule (upval), Id (upval), Value (upval), AnchorId (upval), T (upval), v1 (upval), A (copy), fetchPage (upval)
									if not isCurrent() then return end
									local ResponseBody = Result.responseBody
									local v2 = ReconciledPushHistoryModule(p1, ResponseBody.messages, Id)
									local Messages = v2.messages
									local Message = Messages[1]
									Value = Value or (if Message then Message.id else nil)
									local Flag = AnchorId == nil
									
									for _, Message1 in Messages do
										if Message1.id == AnchorId then
											Flag = true
											break
										end
									end
									local Message1 = Messages[#Messages]
									
									if Message1 then
										p2:dispatch(v2)
										Id = Message1.id
									end
									local NextCursor = ResponseBody.next_cursor
									if not isCurrent() then return end
									if Flag or not NextCursor or NextCursor == "" then
										if Value and PushHistory.anchorId == AnchorId then
											PushHistory.anchorId = Value
										end
										PushHistory.backfill = nil
									elseif T[NextCursor] then
										PushHistory.backfill = nil
									else
										v1 = NextCursor
										T[NextCursor] = true
										
										if A > 1 then
											return fetchPage(A - 1)
										end
									end
									return nil
								end):catch(function(Err)
									-- upvalues: NewResult (upval)
									NewResult:warning("Could not refresh message history after notification: {}", (tostring(Err)))
								end):finally(function()
									-- upvalues: Flag (upval)
									Flag = false
								end)
							end
						end
						return PromiseModule.resolve()
					end
					
					Resume = function()
						-- upvalues: run (copy)
						return run(1)
					end
					
					PushHistory.backfill = {
						resume = Resume,
						acceptHeadPage = function(p3, Entry)
							-- upvalues: Value (ref), ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (ref), p2 (upval), ReconciledPushHistoryModule (upval), isCurrent (copy)
							if Value and table.find(Entry, Value) then
								if isCurrent() then
									p2:dispatch(ReconciledPushHistoryModule(p1, p3, nil))
									if isCurrent() then
										PushHistory.anchorId = Entry[1]
										PushHistory.backfill = nil
									end
								end
							end
						end
					}
					
					return run(3)
				end
			end
			return PromiseModule.resolve()
		end
	end
end