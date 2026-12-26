-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("TextChannelWindow").Parent.Signals)
local _ = require(script.Parent.Message)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local T = {}
	
	local function getOrCreate(Key)
		-- upvalues: T (copy), SignalsModule (upval)
		if not T[Key] then
			local Signal, Signal2 = SignalsModule.createSignal({})
			local Signal1, Signal2_1 = SignalsModule.createSignal({})
			T[Key] = {
				getByMessageId = Signal,
				setByMessageId = Signal2,
				getOrderedIds = Signal1,
				setOrderedIds = Signal2_1,
				getMessages = SignalsModule.createComputed(function(p2)
					-- upvalues: Signal1 (copy), Signal (copy)
					local SignalResult = Signal1(p2)
					local SignalResult1 = Signal(p2)
					local Buffer = table.create(#SignalResult)
					
					for _, Value in SignalResult do
						local SignalResultEntry = SignalResult1[Value]
						
						if SignalResultEntry then
							table.insert(Buffer, SignalResultEntry)
						end
					end
					return Buffer
				end),
				messageGetters = {}
			}
		end
		return T[Key]
	end
	
	local function upsertMessage(p2, p3)
		-- upvalues: getOrCreate (copy)
		local OrCreate = getOrCreate(p2)
		local MessageId = p3.messageId
		OrCreate.setByMessageId(function(Tbl)
			-- upvalues: MessageId (copy), p3 (copy)
			local Copy = table.clone(Tbl)
			Copy[MessageId] = p3
			
			return Copy
		end)
		local List = {}
		OrCreate.setOrderedIds(function(Tbl)
			-- upvalues: MessageId (copy), List (copy)
			for _, Value in Tbl do
				if Value == MessageId then
					return Tbl
				end
			end
			local Copy = table.clone(Tbl)
			table.insert(Copy, MessageId)
			
			if #Copy <= 200 then
				return Copy
			end
			local Buffer = table.create(200)
			table.move(Copy, #Copy - 200 + 1, #Copy, 1, Buffer)
			
			if List then
				for i = 1, #Copy - 200 do
					table.insert(List, Copy[i])
				end
			end
			return Buffer
		end)
		
		if List and #List > 0 then
			OrCreate.setByMessageId(function(Tbl)
				-- upvalues: List (copy)
				local Copy = table.clone(Tbl)
				
				for _, Value in List do
					Copy[Value] = nil
				end
				return Copy
			end)
			
			for _, Value in List do
				OrCreate.messageGetters[Value] = nil
			end
		end
	end
	
	local function isHistorical(p4): boolean
		return p4 ~= nil and p4.isHistorical == true
	end
	
	return {
		insertHistorical = function(p4, List)
			-- upvalues: p1 (copy), getOrCreate (copy)
			local HistoryArm = if p1 and p1.getHistoryArm then p1.getHistoryArm() else nil
			
			if not HistoryArm or #List == 0 then return end
			local OrCreate = getOrCreate(p4)
			local ByMessageId = OrCreate.getByMessageId(false)
			local OrderedIds = OrCreate.getOrderedIds(false)
			local Count = 0
			
			for _, OrderedId in OrderedIds do
				local ByMessageIdEntry = ByMessageId[OrderedId]
				
				if ByMessageIdEntry == nil or ByMessageIdEntry.isHistorical ~= true then break end
				Count += 1
			end
			local Elapsed = if HistoryArm.maxAgeSeconds > 0 then workspace:GetServerTimeNow() - HistoryArm.maxAgeSeconds else nil
			local List1 = {}
			local T = {}
			
			for _, Value in List do
				local MessageId = Value.messageId
				
				if ByMessageId[MessageId] == nil and not T[MessageId] then
					T[MessageId] = true
					
					if not (Value.content == "" or Elapsed and Value.timestamp.UnixTimestamp < Elapsed) then
						table.insert(List1, Value)
					end
				end
			end
			if #List1 == 0 then return end
			local A = #OrderedIds - Count
			local Largest = math.max(0, (math.min(HistoryArm.maxCount, 200 - A)))
			local MoveResult = table.move(OrderedIds, 1, Count, 1, table.create(Count + #List1))
			
			for _, Value in List1 do
				table.insert(MoveResult, Value.messageId)
			end
			local Largest1 = math.max(0, #MoveResult - Largest)
			local MoveResult1 = table.move(MoveResult, 1, Largest1, 1, table.create(Largest1))
			local MoveResult2 = table.move(MoveResult, Largest1 + 1, #MoveResult, 1, table.create(Largest + A))
			table.move(OrderedIds, Count + 1, #OrderedIds, #MoveResult2 + 1, MoveResult2)
			OrCreate.setByMessageId(function(Tbl)
				-- upvalues: List1 (copy), MoveResult1 (copy)
				local Copy = table.clone(Tbl)
				
				for _, Value in List1 do
					Copy[Value.messageId] = Value
				end
				for _, Value1 in MoveResult1 do
					Copy[Value1] = nil
				end
				return Copy
			end)
			OrCreate.setOrderedIds(function()
				-- upvalues: MoveResult2 (copy)
				return MoveResult2
			end)
			
			for _, Value1 in MoveResult1 do
				OrCreate.messageGetters[Value1] = nil
			end
			if p1 and p1.logHistoryExposure then
				p1.logHistoryExposure()
			end
		end,
		upsertMessage = upsertMessage,
		removeMessage = function(p5, Value)
			-- upvalues: getOrCreate (copy)
			local OrCreate = getOrCreate(p5)
			OrCreate.setByMessageId(function(Tbl)
				-- upvalues: Value (copy)
				if Tbl[Value] == nil then
					return Tbl
				else
					local Copy = table.clone(Tbl)
					Copy[Value] = nil
					
					return Copy
				end
			end)
			OrCreate.setOrderedIds(function(List)
				-- upvalues: Value (copy)
				local FoundIndex: number? = table.find(List, Value)
				
				if FoundIndex then
					local Copy = table.clone(List)
					table.remove(Copy, FoundIndex)
					
					return Copy
				else
					return List
				end
			end)
		end,
		insertIfAbsent = function(p5, p6)
			-- upvalues: getOrCreate (copy), upsertMessage (copy)
			if getOrCreate(p5).getByMessageId(false)[p6.messageId] == nil then
				upsertMessage(p5, p6)
			end
		end,
		removeChannelEntry = function(Key)
			-- upvalues: T (copy)
			T[Key] = nil
		end,
		clearChannel = function(p5)
			-- upvalues: T (copy)
			local Entry = T[p5]
			
			if Entry then
				Entry.setByMessageId(function()
					return {}
				end)
				Entry.setOrderedIds(function()
					return {}
				end)
				table.clear(Entry.messageGetters)
			end
		end,
		getMessagesForChannel = function(p5)
			-- upvalues: getOrCreate (copy)
			return getOrCreate(p5).getMessages
		end,
		getMessageById = function(p5, p6)
			-- upvalues: getOrCreate (copy), SignalsModule (upval)
			local OrCreate = getOrCreate(p5)
			
			if not OrCreate.messageGetters[p6] then
				OrCreate.messageGetters[p6] = SignalsModule.createComputed(function(p7)
					-- upvalues: OrCreate (copy), p6 (copy)
					return OrCreate.getByMessageId(p7)[p6]
				end)
			end
			return OrCreate.messageGetters[p6]
		end
	}
end