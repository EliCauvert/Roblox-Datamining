local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local PromiseModule = require(Parent.Promise)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local ConversationRoduxSeedModule = require(AppChat.Utils.ConversationRoduxSeed)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local GetConversationMessageListStoreModule = require(AppChat.Stores.GetConversationMessageListStore)
local GetConversationMessageStoreModule = require(AppChat.Stores.GetConversationMessageStore)
local GetConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Stores.GetConversationStore) else nil
local MessageStatus = require(AppChat.MessageData.Enums).MessageStatus
local ReconciledPushHistoryModule = require(AppChat.Conversations.Actions.ReconciledPushHistory)
local NewResult = require(AppChat.Logger):new(script.Name)

return function(p1)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), ConversationRoduxSeedModule (copy), GetConversationMessageListStoreModule (copy), GetConversationMessageStoreModule (copy), MessageStatus (copy), PromiseModule (copy), AppChatNetworkingModule (copy), FFlagAppChatEnableReactions (copy), ReconciledPushHistoryModule (copy), NewResult (copy)
	return function(p2)
		-- upvalues: p1 (copy), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), ConversationRoduxSeedModule (upval), GetConversationMessageListStoreModule (upval), GetConversationMessageStoreModule (upval), MessageStatus (upval), PromiseModule (upval), AppChatNetworkingModule (upval), FFlagAppChatEnableReactions (upval), ReconciledPushHistoryModule (upval), NewResult (upval)
		local function _()
			-- upvalues: p2 (copy), p1 (upval)
			local ChatAppReducer = p2:getState().ChatAppReducer
			
			return if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
		end
		
		local _ = function()
			-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), p1 (upval), p2 (copy)
			if FFlagAppChatUseSignalsForConversationsModule then
				return GetConversationStoreModule(false).getConversation(p1, false)
			else
				local ChatAppReducer = p2:getState().ChatAppReducer
				
				return if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
			end
		end
		local Conversation = nil
		
		if FFlagAppChatUseSignalsForConversationsModule then
			Conversation = nil
		else
			local ChatAppReducer = p2:getState().ChatAppReducer
			Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
		end
		if ConversationRoduxSeedModule.isFriendsPlaceholderConversation(p1, if FFlagAppChatUseSignalsForConversationsModule then GetConversationStoreModule(false).getConversation(p1, false) else Conversation) then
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
			-- upvalues: PushHistory (copy), Prepared (copy), ConversationMessageListStoreModule (copy), p1 (upval), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), p2 (copy), PromiseModule (upval), AppChatNetworkingModule (upval), FFlagAppChatEnableReactions (upval), ReconciledPushHistoryModule (upval), AnchorId (ref), NewResult (upval)
			if PushHistory.prepared == Prepared and ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory) then
				local Conversation = nil
				if FFlagAppChatUseSignalsForConversationsModule then
					Conversation = GetConversationStoreModule(false).getConversation(p1, false)
				else
					local ChatAppReducer = p2:getState().ChatAppReducer
					Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
				end
				if Conversation then
					PushHistory.prepared = nil
					local Resume = nil
					local t = {}
					local v1 = nil
					local Id = nil
					local Value = nil
					
					local function _()
						-- upvalues: ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (ref), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), p2 (upval)
						local IsCurrentPushHistory = ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory)
						
						if IsCurrentPushHistory then
							IsCurrentPushHistory = false
							
							if PushHistory.backfill ~= nil then
								IsCurrentPushHistory = false
								
								if PushHistory.backfill.resume == Resume then
									local Conversation = nil
									if FFlagAppChatUseSignalsForConversationsModule then
										Conversation = GetConversationStoreModule(false).getConversation(p1, false)
									else
										local ChatAppReducer = p2:getState().ChatAppReducer
										Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
									end
									IsCurrentPushHistory = Conversation ~= nil
								end
							end
						end
						return IsCurrentPushHistory
					end
					
					local function fetchPage(p3)
						-- upvalues: AppChatNetworkingModule (upval), p1 (upval), v1 (ref), FFlagAppChatEnableReactions (upval), ConversationMessageListStoreModule (upval), PushHistory (upval), Resume (ref), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), p2 (upval), ReconciledPushHistoryModule (upval), Id (ref), Value (ref), AnchorId (upval), t (copy), fetchPage (copy)
						return AppChatNetworkingModule.http.GetConversationMessages(nil, p1, v1, FFlagAppChatEnableReactions):andThen(function(Result)
							-- upvalues: ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (upval), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), p2 (upval), ReconciledPushHistoryModule (upval), Id (upval), Value (upval), AnchorId (upval), t (upval), v1 (upval), p3 (copy), fetchPage (upval)
							local IsCurrentPushHistory = ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory)
							
							if IsCurrentPushHistory then
								IsCurrentPushHistory = false
								
								if PushHistory.backfill ~= nil then
									IsCurrentPushHistory = false
									
									if PushHistory.backfill.resume == Resume then
										local Conversation = nil
										if FFlagAppChatUseSignalsForConversationsModule then
											Conversation = GetConversationStoreModule(false).getConversation(p1, false)
										else
											local ChatAppReducer = p2:getState().ChatAppReducer
											Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
										end
										IsCurrentPushHistory = Conversation ~= nil
									end
								end
							end
							if not IsCurrentPushHistory then return end
							local ResponseBody = Result.responseBody
							local v2 = ReconciledPushHistoryModule(p1, ResponseBody.messages, Id)
							local Messages = v2.messages
							local Message = Messages[1]
							Value = Value or (if Message then Message.id else nil)
							local Flag = AnchorId == nil
							for _, message in Messages do
								if message.id == AnchorId then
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
							local IsCurrentPushHistory1 = ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory)
							
							if IsCurrentPushHistory1 then
								IsCurrentPushHistory1 = false
								
								if PushHistory.backfill ~= nil then
									IsCurrentPushHistory1 = false
									
									if PushHistory.backfill.resume == Resume then
										local Conversation = nil
										if FFlagAppChatUseSignalsForConversationsModule then
											Conversation = GetConversationStoreModule(false).getConversation(p1, false)
										else
											local ChatAppReducer = p2:getState().ChatAppReducer
											Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
										end
										IsCurrentPushHistory1 = Conversation ~= nil
									end
								end
							end
							if not IsCurrentPushHistory1 then return end
							if Flag or not NextCursor or NextCursor == "" then
								if Value and PushHistory.anchorId == AnchorId then
									PushHistory.anchorId = Value
								end
								PushHistory.backfill = nil
							elseif t[NextCursor] then
								PushHistory.backfill = nil
							else
								v1 = NextCursor
								t[NextCursor] = true
								
								if p3 > 1 then
									return fetchPage(p3 - 1)
								end
							end
							return nil
						end)
					end
					
					local Flag = false
					
					local function run(p4)
						-- upvalues: Flag (ref), ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (ref), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), p2 (upval), PromiseModule (upval), AppChatNetworkingModule (upval), v1 (ref), FFlagAppChatEnableReactions (upval), ReconciledPushHistoryModule (upval), Id (ref), Value (ref), AnchorId (upval), t (copy), fetchPage (copy), NewResult (upval)
						if not Flag then
							local IsCurrentPushHistory = ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory)
							
							if IsCurrentPushHistory then
								IsCurrentPushHistory = false
								
								if PushHistory.backfill ~= nil then
									IsCurrentPushHistory = false
									
									if PushHistory.backfill.resume == Resume then
										local Conversation = nil
										if FFlagAppChatUseSignalsForConversationsModule then
											Conversation = GetConversationStoreModule(false).getConversation(p1, false)
										else
											local ChatAppReducer = p2:getState().ChatAppReducer
											Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
										end
										IsCurrentPushHistory = Conversation ~= nil
									end
								end
							end
							if IsCurrentPushHistory then
								Flag = true
								
								return AppChatNetworkingModule.http.GetConversationMessages(nil, p1, v1, FFlagAppChatEnableReactions):andThen(function(Result)
									-- upvalues: ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (upval), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), p2 (upval), ReconciledPushHistoryModule (upval), Id (upval), Value (upval), AnchorId (upval), t (upval), v1 (upval), p4 (copy), fetchPage (upval)
									local IsCurrentPushHistory = ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory)
									
									if IsCurrentPushHistory then
										IsCurrentPushHistory = false
										
										if PushHistory.backfill ~= nil then
											IsCurrentPushHistory = false
											
											if PushHistory.backfill.resume == Resume then
												local Conversation = nil
												if FFlagAppChatUseSignalsForConversationsModule then
													Conversation = GetConversationStoreModule(false).getConversation(p1, false)
												else
													local ChatAppReducer = p2:getState().ChatAppReducer
													Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
												end
												IsCurrentPushHistory = Conversation ~= nil
											end
										end
									end
									if not IsCurrentPushHistory then return end
									local ResponseBody = Result.responseBody
									local v2 = ReconciledPushHistoryModule(p1, ResponseBody.messages, Id)
									local Messages = v2.messages
									local Message = Messages[1]
									Value = Value or (if Message then Message.id else nil)
									local Flag = AnchorId == nil
									for _, message in Messages do
										if message.id == AnchorId then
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
									local IsCurrentPushHistory1 = ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory)
									
									if IsCurrentPushHistory1 then
										IsCurrentPushHistory1 = false
										
										if PushHistory.backfill ~= nil then
											IsCurrentPushHistory1 = false
											
											if PushHistory.backfill.resume == Resume then
												local Conversation = nil
												if FFlagAppChatUseSignalsForConversationsModule then
													Conversation = GetConversationStoreModule(false).getConversation(p1, false)
												else
													local ChatAppReducer = p2:getState().ChatAppReducer
													Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
												end
												IsCurrentPushHistory1 = Conversation ~= nil
											end
										end
									end
									if not IsCurrentPushHistory1 then return end
									if Flag or not NextCursor or NextCursor == "" then
										if Value and PushHistory.anchorId == AnchorId then
											PushHistory.anchorId = Value
										end
										PushHistory.backfill = nil
									elseif t[NextCursor] then
										PushHistory.backfill = nil
									else
										v1 = NextCursor
										t[NextCursor] = true
										
										if p4 > 1 then
											return fetchPage(p4 - 1)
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
						acceptHeadPage = function(p5, Entry)
							-- upvalues: Value (ref), ConversationMessageListStoreModule (upval), p1 (upval), PushHistory (upval), Resume (ref), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), p2 (upval), ReconciledPushHistoryModule (upval)
							if Value and table.find(Entry, Value) then
								local IsCurrentPushHistory = ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory)
								
								if IsCurrentPushHistory then
									IsCurrentPushHistory = false
									
									if PushHistory.backfill ~= nil then
										IsCurrentPushHistory = false
										
										if PushHistory.backfill.resume == Resume then
											local Conversation = nil
											if FFlagAppChatUseSignalsForConversationsModule then
												Conversation = GetConversationStoreModule(false).getConversation(p1, false)
											else
												local ChatAppReducer = p2:getState().ChatAppReducer
												Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
											end
											IsCurrentPushHistory = Conversation ~= nil
										end
									end
								end
								if IsCurrentPushHistory then
									p2:dispatch(ReconciledPushHistoryModule(p1, p5, nil))
									local IsCurrentPushHistory1 = ConversationMessageListStoreModule.isCurrentPushHistory(p1, PushHistory)
									
									if IsCurrentPushHistory1 then
										IsCurrentPushHistory1 = false
										
										if PushHistory.backfill ~= nil then
											IsCurrentPushHistory1 = false
											
											if PushHistory.backfill.resume == Resume then
												local Conversation = nil
												if FFlagAppChatUseSignalsForConversationsModule then
													Conversation = GetConversationStoreModule(false).getConversation(p1, false)
												else
													local ChatAppReducer = p2:getState().ChatAppReducer
													Conversation = if ChatAppReducer and ChatAppReducer.Conversations then ChatAppReducer.Conversations[p1] else nil
												end
												IsCurrentPushHistory1 = Conversation ~= nil
											end
										end
									end
									if IsCurrentPushHistory1 then
										PushHistory.anchorId = Entry[1]
										PushHistory.backfill = nil
									end
									return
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