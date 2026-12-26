-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local MessageEnvelopeModelModule = require(Parent.ChatUIPrimitives.MessageEnvelopeModel)
local MessageDraftModelModule = require(Parent.ChatUIPrimitives.MessageDraftModel)
local PlainTextContentModelModule = require(Parent.ChatUIPrimitives.PlainTextContentModel)
local SystemContentModelModule = require(Parent.ChatUIPrimitives.SystemContentModel)
local NameInfoModule = require(script.Parent.Parent.MessageDisplayStore.NameInfo)
local ClassifyMessageModule = require(script.Parent.Parent.MessageDisplayStore.classifyMessage)
local RowCopyModule = require(script.Parent.Parent.MessageDisplayStore.rowCopy)
local _ = require(script.Parent.Parent.Parent.Utils.useLocalize)

local function nameOf(NamesByUserId, SenderUserId) --[[ Line: 46 | Recovered 3 calls inlined by the compiler ]]
	local NamesByUserIdEntry = NamesByUserId[SenderUserId]
	
	return if NamesByUserIdEntry and NamesByUserIdEntry.name then NamesByUserIdEntry.name else ""
end

local function authorOf(p1, p2)
	-- upvalues: nameOf (copy)
	return { userId = tostring(p2), displayName = nameOf(p1, p2) }
end

local function systemEnvelope(Id, SentAtUnixMilliseconds, Body, HiddenIcon)
	-- upvalues: MessageEnvelopeModelModule (copy), SystemContentModelModule (copy)
	return MessageEnvelopeModelModule.incoming({
		author = nil,
		id = Id,
		sentAtUnixMilliseconds = SentAtUnixMilliseconds,
		contents = { SystemContentModelModule.fromSystem(Body, HiddenIcon) }
	})
end

local function repliesToOf(p1, p2)
	-- upvalues: RowCopyModule (copy)
	local RepliesTo = p1.replies_to
	local ReplyQuote = p2.replyQuote
	
	return if type(RepliesTo) == "table" and RepliesTo.sender_user_id ~= nil and ReplyQuote ~= nil then {
		{
			id = RepliesTo.id or "",
			preview = { fallbackText = ReplyQuote },
			label = RowCopyModule.replyLabelText({
				senderUserId = p1.sender_user_id,
				repliedToUserId = RepliesTo.sender_user_id,
				localUserId = p2.localUserId,
				isGroup = p2.isGroup == true,
				namesByUserId = p2.namesByUserId,
				localize = p2.localize
			})
		}
	} else nil
end

return function(p1, p2)
	-- upvalues: ClassifyMessageModule (copy), MessageEnvelopeModelModule (copy), MessageDraftModelModule (copy), RowCopyModule (copy), repliesToOf (copy), PlainTextContentModelModule (copy), NameInfoModule (copy), systemEnvelope (copy), nameOf (copy)
	local List = {}
	local SentAtUnixMilliseconds = p2.sentAtUnixMilliseconds
	local NamesByUserId = p2.namesByUserId
	
	for _, Value in ClassifyMessageModule(p1) do
		if Value.kind == "userText" then
			local SenderUserId = Value.senderUserId
			local Author = {
				userId = tostring(SenderUserId),
				displayName = nameOf(NamesByUserId, SenderUserId)
			}
			
			if p1.status == "Pending" and Value.senderUserId == p2.localUserId then
				table.insert(List, MessageEnvelopeModelModule.sending(p1.id, MessageDraftModelModule.fromPlainText(Value.body), Author, SentAtUnixMilliseconds))
			else
				local MaskedBodyResult = if Value.moderated then RowCopyModule.maskedBody(Value) else Value.body
				local Data = {
					id = p1.id,
					sentAtUnixMilliseconds = SentAtUnixMilliseconds,
					author = Author,
					contents = { PlainTextContentModelModule.fromText(MaskedBodyResult) },
					repliesTo = repliesToOf(p1, p2)
				}
				local StableKey = p1.stableKey
				
				if type(StableKey) == "string" and StableKey ~= p1.id then
					table.insert(List, MessageEnvelopeModelModule.acknowledged(MessageEnvelopeModelModule.sending(StableKey, MessageDraftModelModule.fromPlainText(Value.body), Author, SentAtUnixMilliseconds), Data, SentAtUnixMilliseconds))
				else
					table.insert(List, MessageEnvelopeModelModule.incoming(Data))
				end
			end
		else
			if Value.kind == "hiddenUser" then
				if not NameInfoModule.isNameLoading(NamesByUserId[Value.senderUserId]) then
					table.insert(List, systemEnvelope(p1.id, SentAtUnixMilliseconds, RowCopyModule.hiddenNoticeText(nameOf(NamesByUserId, Value.senderUserId), p2.localize), RowCopyModule.HIDDEN_ICON))
				end
			elseif Value.kind == "systemMessage" then
				table.insert(List, systemEnvelope(p1.id, SentAtUnixMilliseconds, Value.body, RowCopyModule.systemIcon(Value.variant)))
			elseif Value.kind == "moderationNotice" then
				table.insert(List, systemEnvelope(p1.id .. ":moderation", SentAtUnixMilliseconds, RowCopyModule.moderatedNoticeText(p2.localize), RowCopyModule.MODERATED_ICON))
			end
		end
	end
	return List
end