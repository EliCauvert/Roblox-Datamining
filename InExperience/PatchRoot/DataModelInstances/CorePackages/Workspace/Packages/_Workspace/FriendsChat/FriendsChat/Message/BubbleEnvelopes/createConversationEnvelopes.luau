-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.ChatUIPrimitives.MessageEnvelopeModel)
local GetConversationMessageStoreModule = require(Parent.AppChat.GetConversationMessageStore)
local _ = require(script.Parent.Parent.MessageDisplayStore.NameInfo)
local CreateFrozenSortTimesModule = require(script.Parent.Parent.MessageDisplayStore.createFrozenSortTimes)
local ResolveNameInfosModule = require(script.Parent.Parent.MessageDisplayStore.resolveNameInfos)
local GetLocalUserIdModule = require(script.Parent.Parent.Parent.Utils.getLocalUserId)
local _ = require(script.Parent.Parent.Parent.Utils.useLocalize)
local BuildMessageEnvelopesModule = require(script.Parent.buildMessageEnvelopes)
local GetReplyQuoteModule = require(script.Parent.getReplyQuote)
local Frozen = table.freeze({})

local function currentUnixMilliseconds()
	return DateTime.now().UnixTimestampMillis
end

local function isSameNameInfo(p1, p2): boolean
	return p1.name == p2.name and p1.username == p2.username
end

return {
	create = function(Callback, p1)
		-- upvalues: CreateFrozenSortTimesModule (copy), currentUnixMilliseconds (copy), SignalsModule (copy), ResolveNameInfosModule (copy), isSameNameInfo (copy), GetConversationMessageStoreModule (copy), Frozen (copy), GetReplyQuoteModule (copy), BuildMessageEnvelopesModule (copy), GetLocalUserIdModule (copy)
		local T = {}
		local FrozenSortTimesModule = CreateFrozenSortTimesModule({ now = p1.now or currentUnixMilliseconds })
		local T1 = {}
		
		local function getNameInfo(Key)
			-- upvalues: T1 (copy), SignalsModule (upval), ResolveNameInfosModule (upval), isSameNameInfo (upval)
			local Entry = T1[Key]
			
			if Entry == nil then
				local Computed = SignalsModule.createComputed(function(p2)
					-- upvalues: ResolveNameInfosModule (upval), Key (copy)
					return ResolveNameInfosModule({ Key }, p2)[Key] or { name = nil, username = nil }
				end, isSameNameInfo)
				T1[Key] = Computed
				
				return Computed
			else
				return Entry
			end
		end
		
		local function getMessageEnvelopes(Key)
			-- upvalues: T (copy), SignalsModule (upval), GetConversationMessageStoreModule (upval), Frozen (upval), GetReplyQuoteModule (upval), T1 (copy), ResolveNameInfosModule (upval), isSameNameInfo (upval), BuildMessageEnvelopesModule (upval), GetLocalUserIdModule (upval), FrozenSortTimesModule (copy), p1 (copy)
			local Entry = T[Key]
			
			if Entry == nil then
				local Computed = SignalsModule.createComputed(function(p2)
					-- upvalues: GetConversationMessageStoreModule (upval), Key (copy), Frozen (upval), GetReplyQuoteModule (upval), T1 (upval), SignalsModule (upval), ResolveNameInfosModule (upval), isSameNameInfo (upval), BuildMessageEnvelopesModule (upval), GetLocalUserIdModule (upval), FrozenSortTimesModule (upval), p1 (upval)
					local v1 = GetConversationMessageStoreModule(p2)
					local Message = v1.getMessage(Key, p2)
					
					if Message == nil then
						return Frozen
					end
					local SenderUserIds = {}
					
					if Message.sender_user_id ~= nil then
						table.insert(SenderUserIds, Message.sender_user_id)
					end
					local RepliesTo = Message.replies_to
					local ReplyQuote = nil
					
					if RepliesTo ~= nil then
						if RepliesTo.sender_user_id ~= nil then
							table.insert(SenderUserIds, RepliesTo.sender_user_id)
						end
						ReplyQuote = GetReplyQuoteModule(RepliesTo, if RepliesTo.id then v1.getMessage(RepliesTo.id, p2) else nil)
					end
					local NamesByUserId = {}
					
					for _, SenderUserId in SenderUserIds do
						local Callback = T1[SenderUserId]
						
						if Callback == nil then
							Callback = SignalsModule.createComputed(function(p3)
								-- upvalues: ResolveNameInfosModule (upval), SenderUserId (copy)
								return ResolveNameInfosModule({ SenderUserId }, p3)[SenderUserId] or { name = nil, username = nil }
							end, isSameNameInfo)
							T1[SenderUserId] = Callback
						end
						NamesByUserId[SenderUserId] = Callback(p2)
					end
					return BuildMessageEnvelopesModule(Message, {
						localUserId = GetLocalUserIdModule(),
						namesByUserId = NamesByUserId,
						sentAtUnixMilliseconds = FrozenSortTimesModule(Key, p2),
						replyQuote = ReplyQuote,
						isGroup = p1.getIsGroup(p2),
						localize = p1.localize
					})
				end)
				T[Key] = Computed
				
				return Computed
			else
				return Entry
			end
		end
		
		return {
			getEnvelopes = SignalsModule.createComputed(function(p2)
				-- upvalues: Callback (copy), p1 (copy), T (copy), SignalsModule (upval), GetConversationMessageStoreModule (upval), Frozen (upval), GetReplyQuoteModule (upval), T1 (copy), ResolveNameInfosModule (upval), isSameNameInfo (upval), BuildMessageEnvelopesModule (upval), GetLocalUserIdModule (upval), FrozenSortTimesModule (copy)
				local List = {}
				local Count = 0
				
				for _, Value in Callback(p2) do
					if p1.maxMessages > 0 and p1.maxMessages <= Count then break end
					local Entry = T[Value]
					
					if Entry == nil then
						Entry = SignalsModule.createComputed(function(p3)
							-- upvalues: GetConversationMessageStoreModule (upval), Value (copy), Frozen (upval), GetReplyQuoteModule (upval), T1 (upval), SignalsModule (upval), ResolveNameInfosModule (upval), isSameNameInfo (upval), BuildMessageEnvelopesModule (upval), GetLocalUserIdModule (upval), FrozenSortTimesModule (upval), p1 (upval)
							local v1 = GetConversationMessageStoreModule(p3)
							local Message = v1.getMessage(Value, p3)
							
							if Message == nil then
								return Frozen
							end
							local SenderUserIds = {}
							
							if Message.sender_user_id ~= nil then
								table.insert(SenderUserIds, Message.sender_user_id)
							end
							local RepliesTo = Message.replies_to
							local ReplyQuote = nil
							
							if RepliesTo ~= nil then
								if RepliesTo.sender_user_id ~= nil then
									table.insert(SenderUserIds, RepliesTo.sender_user_id)
								end
								ReplyQuote = GetReplyQuoteModule(RepliesTo, if RepliesTo.id then v1.getMessage(RepliesTo.id, p3) else nil)
							end
							local NamesByUserId = {}
							
							for _, SenderUserId in SenderUserIds do
								local Callback = T1[SenderUserId]
								
								if Callback == nil then
									Callback = SignalsModule.createComputed(function(p4)
										-- upvalues: ResolveNameInfosModule (upval), SenderUserId (copy)
										return ResolveNameInfosModule({ SenderUserId }, p4)[SenderUserId] or { name = nil, username = nil }
									end, isSameNameInfo)
									T1[SenderUserId] = Callback
								end
								NamesByUserId[SenderUserId] = Callback(p3)
							end
							return BuildMessageEnvelopesModule(Message, {
								localUserId = GetLocalUserIdModule(),
								namesByUserId = NamesByUserId,
								sentAtUnixMilliseconds = FrozenSortTimesModule(Value, p3),
								replyQuote = ReplyQuote,
								isGroup = p1.getIsGroup(p3),
								localize = p1.localize
							})
						end)
						T[Value] = Entry
					end
					local EntryResult = Entry(p2)
					
					if #EntryResult > 0 then
						Count += 1
						
						for _, Value1 in EntryResult do
							table.insert(List, Value1)
						end
					end
				end
				return List
			end)
		}
	end
}