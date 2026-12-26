-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.Models.ConversationChannels)
local ConversationModule = require(AppChat.Models.Conversation)

local function set(Tbl, Id, p1) --[[ Line: 10 | Recovered 2 calls inlined by the compiler ]]
	if Tbl[Id] == p1 then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy[Id] = p1
		
		return Copy
	end
end

local function updateConversationMessages(p1, InsertResults, Key)
	local List = {}
	
	for i, Value in p1[Key]:CreateIterator() do
		if not InsertResults[Key]:Get(i) then
			table.insert(List, Value)
		end
	end
	if #List > 0 then
		InsertResults[Key] = InsertResults[Key]:Insert(table.unpack(List))
	end
end

local function updateConversationField(p2, p3, Key) --[[ Line: 40 | Recovered 3 calls inlined by the compiler ]]
	if p3[Key] == nil then
		p3[Key] = p2[Key]
	end
end

return function(p2, p3)
	-- upvalues: ConversationModule (copy), updateConversationMessages (copy), set (copy), updateConversationField (copy)
	if p3.conversationType == ConversationModule.Type.ONE_TO_ONE_CONVERSATION then
		local IdForFakeOneOnOneResult = ConversationModule.IdForFakeOneOnOne(p3.participants)
		
		if p2[IdForFakeOneOnOneResult] ~= nil and p2[IdForFakeOneOnOneResult] ~= p3 then
			local v1 = p2
			p2 = set(v1, IdForFakeOneOnOneResult, nil)
		end
	end
	local Id = p3.id
	local SetResult = set(p2, Id, p3)
	local v2 = p2[p3.id]
	local SetResultEntry = SetResult[p3.id]
	
	if SetResultEntry and v2 then
		updateConversationMessages(v2, SetResultEntry, "messages")
		updateConversationMessages(v2, SetResultEntry, "sendingMessages")
		updateConversationField(v2, SetResultEntry, "previousCursor")
		updateConversationField(v2, SetResultEntry, "nextCursor")
		updateConversationField(v2, SetResultEntry, "fetchedOldestMessage")
	end
	return SetResult
end