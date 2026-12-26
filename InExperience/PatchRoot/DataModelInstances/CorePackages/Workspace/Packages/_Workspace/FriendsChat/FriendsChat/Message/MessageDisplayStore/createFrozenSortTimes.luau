-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local GetConversationMessageStoreModule = require(script:FindFirstAncestor("FriendsChat").Parent.AppChat.GetConversationMessageStore)

local function messageSortTime(Message) --[[ Line: 10 | Recovered 1 call inlined by the compiler ]]
	local CreatedAt = if Message then Message.created_at else nil
	
	if CreatedAt == nil then
		return math.huge
	end
	local _DateTime = DateTime.fromIsoDate(CreatedAt)
	
	if _DateTime then
		return _DateTime.UnixTimestampMillis
	else
		local Number: number? = tonumber(CreatedAt)
		
		return if Number then Number * 1000 else math.huge
	end
end

return function(p1)
	-- upvalues: GetConversationMessageStoreModule (copy), messageSortTime (copy)
	local T = {}
	local Now = if p1 == nil then nil else p1.now
	
	return function(Key, p2)
		-- upvalues: T (copy), GetConversationMessageStoreModule (upval), Now (copy), messageSortTime (upval)
		local Entry = T[Key]
		
		if Entry ~= nil then
			return Entry
		end
		local Message = GetConversationMessageStoreModule(p2).getMessage(Key, p2)
		
		if Message == nil then
			return math.huge
		end
		local MessageSortTimeResult = messageSortTime(Message)
		if MessageSortTimeResult == math.huge and Now ~= nil then
			MessageSortTimeResult = Now()
		end
		T[Key] = MessageSortTimeResult
		
		return MessageSortTimeResult
	end
end