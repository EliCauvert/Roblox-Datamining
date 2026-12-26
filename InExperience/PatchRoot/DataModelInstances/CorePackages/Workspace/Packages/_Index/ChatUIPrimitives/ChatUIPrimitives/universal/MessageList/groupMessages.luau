-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.2ms ]]

local UnpackContentModule = require(script.Parent.Parent.ContentKinds.unpackContent)
local _ = require(script.Parent.projectMessageEnvelope)
local GetReplyPreviewModule = require(script.Parent.Reply.getReplyPreview)
local IsSystemMessageFunction = require(script.Parent.Parent.ContentKinds.System.SystemContentModel).isSystemMessage

local function sameSender(p1, p2): boolean --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	local Author = p1.author
	local Author1 = p2.author
	
	return Author ~= nil and Author1 ~= nil and Author.userId == Author1.userId
end

local function getGroupBreakReason(p1, p2, p3, p4, p5, p6)
	-- upvalues: IsSystemMessageFunction (copy), GetReplyPreviewModule (copy), sameSender (copy)
	if p6 ~= nil and p2 ~= nil and not IsSystemMessageFunction(p3) and p6 <= p3.sentAtUnixMilliseconds - p2.sentAtUnixMilliseconds then
		return "time"
	elseif IsSystemMessageFunction(p1) or IsSystemMessageFunction(p3) then
		return "system"
	else
		local SameSenderResult: boolean = sameSender(p1, p3)
		
		return if SameSenderResult then if GetReplyPreviewModule.getReplyText(p3) == nil then if p5 == nil or not (p5 <= p4) then nil else "count" else "reply" else "sender"
	end
end

local function hasRenderableContent(p1): boolean
	-- upvalues: UnpackContentModule (copy)
	local Contents = p1.contents
	
	if type(Contents) ~= "table" then
		return false
	end
	for _, Content in Contents do
		if UnpackContentModule(Content) ~= nil then
			return true
		end
	end
	return false
end

local function orderedMessages(List)
	-- upvalues: UnpackContentModule (copy)
	local List1 = {}
	local Flag = nil
	
	for _, Value in List do
		if type(Value) == "table" then
			local Contents = Value.contents
			
			if type(Contents) == "table" then
				Flag = false
				
				for _, Content in Contents do
					if UnpackContentModule(Content) ~= nil then
						Flag = true
						break
					end
				end
			else
				Flag = false
			end
			if Flag then
				table.insert(List1, Value)
			end
		end
	end
	table.sort(List1, function(A, B): boolean
		return if A.sentAtUnixMilliseconds == B.sentAtUnixMilliseconds then A.id < B.id else A.sentAtUnixMilliseconds < B.sentAtUnixMilliseconds
	end)
	
	return List1
end

local function indexPrevious(List)
	local T = {}
	
	if List == nil then
		return T
	end
	for _, Value in List do
		T[Value.id] = Value
	end
	return T
end

local function messageRow(p2, Message, IsFirst, IsLast)
	local v1 = p2[Message.id]
	
	return if v1 == nil or v1.kind ~= "message" or v1.message ~= Message or v1.groupPosition.isFirst ~= IsFirst or v1.groupPosition.isLast ~= IsLast then {
		kind = "message",
		id = Message.id,
		message = Message,
		groupPosition = { isFirst = IsFirst, isLast = IsLast }
	} else v1
end

local function systemRow(p2, Message) --[[ Line: 167 | Recovered 3 calls inlined by the compiler ]]
	local v1 = p2[Message.id]
	
	return if v1 == nil or v1.kind ~= "system" or v1.message ~= Message then { kind = "system", id = Message.id, message = Message } else v1
end

local function appendRows(List, p2, Message, IsFirst, IsLast) --[[ Line: 179 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: IsSystemMessageFunction (copy), messageRow (copy), systemRow (copy)
	if IsSystemMessageFunction(Message) then
		table.insert(List, systemRow(p2, Message))
	else
		table.insert(List, (messageRow(p2, Message, IsFirst, IsLast)))
	end
end

local function timestampRow(p2, p3, p4)
	local TimestampName: string = `timestamp:{p3.id}`
	local SentAtUnixMilliseconds = if p4 == nil then nil else p4.sentAtUnixMilliseconds
	local v1 = p2[TimestampName]
	
	return if v1 == nil or v1.kind ~= "timestamp" or v1.displayUnixMilliseconds ~= p3.sentAtUnixMilliseconds or v1.referenceUnixMilliseconds ~= SentAtUnixMilliseconds then {
		kind = "timestamp",
		id = TimestampName,
		displayUnixMilliseconds = p3.sentAtUnixMilliseconds,
		referenceUnixMilliseconds = SentAtUnixMilliseconds
	} else v1
end

local function finish(p2, List)
	if p2 == nil or #p2 ~= #List then
		return List
	end
	for i, Value in List do
		if p2[i] ~= Value then
			return List
		end
	end
	return p2
end

return {
	groupMessages = function(p3, p4, p5, List, p6)
		-- upvalues: orderedMessages (copy), IsSystemMessageFunction (copy), messageRow (copy), timestampRow (copy), getGroupBreakReason (copy), systemRow (copy), appendRows (copy)
		local Enabled: boolean = p6 == nil or p6.shouldInsertTimestampRows ~= false
		local OrderedMessagesResult = orderedMessages(p3)
		local T = {}
		
		if List ~= nil then
			for _, Value in List do
				T[Value.id] = Value
			end
		end
		local List1 = {}
		local A = 1
		
		local function appendGroup(Count: number)
			-- upvalues: A (ref), OrderedMessagesResult (copy), List1 (copy), T (copy), IsSystemMessageFunction (upval), messageRow (upval), systemRow (upval), appendRows (upval)
			local NewCount = Count - A + 1
			
			for i = 0, NewCount - 1 do
				local OrderedMessagesResultEntry = OrderedMessagesResult[A + i]
				local IsIMatch = i == 0
				local IsIMatch1 = i == NewCount - 1
				appendRows(List1, T, OrderedMessagesResultEntry, IsIMatch, IsIMatch1)
			end
		end
		
		local function appendTimestamp(p7, p8) --[[ Line: 256 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: List1 (copy), timestampRow (upval), T (copy)
			table.insert(List1, (timestampRow(T, p7, p8)))
		end
		
		local OrderedMessagesResultEntry = if #OrderedMessagesResult > 0 and not IsSystemMessageFunction(OrderedMessagesResult[1]) then OrderedMessagesResult[1] else nil
		for i = 2, #OrderedMessagesResult do
			local OrderedMessagesResultEntry1 = OrderedMessagesResult[i]
			local GroupBreakReason = getGroupBreakReason(OrderedMessagesResult[i - 1], OrderedMessagesResultEntry, OrderedMessagesResultEntry1, i - A, p4, p5)
			
			if GroupBreakReason ~= nil then
				appendGroup(i - 1)
				
				if GroupBreakReason == "time" and Enabled then
					appendTimestamp(OrderedMessagesResultEntry1, OrderedMessagesResultEntry)
				end
				A = i
			end
			if not IsSystemMessageFunction(OrderedMessagesResultEntry1) then
				OrderedMessagesResultEntry = OrderedMessagesResultEntry1
			end
		end
		if #OrderedMessagesResult > 0 then
			appendGroup(#OrderedMessagesResult)
		end
		local List2 = nil
		if List == nil or #List ~= #List1 then
			List2 = List1
		else
			for i, Value1 in List1 do
				if List[i] ~= Value1 then
					List2 = List1
					return List2
				end
			end
			List2 = List
		end
		return List2
	end,
	ungroupedRows = function(p7, List)
		-- upvalues: orderedMessages (copy), IsSystemMessageFunction (copy), messageRow (copy), systemRow (copy), appendRows (copy)
		local OrderedMessagesResult = orderedMessages(p7)
		local T = {}
		
		if List ~= nil then
			for _, Value in List do
				T[Value.id] = Value
			end
		end
		local T1 = {}
		
		for _, Value1 in OrderedMessagesResult do
			appendRows(T1, T, Value1, true, true)
		end
		if List == nil or #List ~= #T1 then
			return T1
		end
		for i, Value2 in T1 do
			if List[i] ~= Value2 then
				return T1
			end
		end
		return List
	end
}