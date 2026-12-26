-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SignalsModule = require(Parent.Signals)
local FFlagMomentsLinkCopiedOnceModule = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local CreateSignalFunction = SignalsModule.createSignal

local function v4(_): boolean
	return false
end

return function()
	-- upvalues: CreateSignalFunction (copy), v4 (copy), FFlagMomentsLinkCopiedOnceModule (copy), Parent (copy), SignalsModule (copy)
	local Id = 0
	local Signal, Signal2 = CreateSignalFunction({})
	local v1 = nil
	local GetHasPendingReplacement = v4
	
	if FFlagMomentsLinkCopiedOnceModule then
		local Signal1, Signal2_1 = CreateSignalFunction(false)
		v1 = { pending = {}, setHasPending = Signal2_1 }
		GetHasPendingReplacement = Signal1
	end
	local function addEntry(p1)
		-- upvalues: Signal (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		
		if #SignalResult < 4 then
			local Copy = table.clone(SignalResult)
			table.insert(Copy, p1)
			Signal2(Copy)
			
			return
		end
		local List = {}
		
		for i = #SignalResult - 4 + 2, #SignalResult do
			table.insert(List, SignalResult[i])
		end
		table.insert(List, p1)
		Signal2(List)
	end
	
	local function triggerReplacingToast(p2, Entry, ReplaceKey)
		-- upvalues: Signal (copy), addEntry (copy), Parent (upval), Signal2 (copy)
		local PendingEntry = p2.pending[ReplaceKey]
		
		if PendingEntry ~= nil then
			PendingEntry.entry = Entry
			
			return Entry.id
		end
		local SignalResult = Signal(false)
		local List = {}
		
		for _, Value in SignalResult do
			if Value.data.replaceKey ~= ReplaceKey then
				table.insert(List, Value)
			end
		end
		if #List == #SignalResult then
			addEntry(Entry)
			
			return Entry.id
		else
			local Data = { thread = nil, entry = Entry }
			Data.thread = task.delay(math.max(0, require(Parent.SharedFlags).FIntMomentsLinkCopiedReplaceGapMs) / 1000, function()
				-- upvalues: p2 (copy), ReplaceKey (copy), addEntry (upval), Data (copy)
				p2.pending[ReplaceKey] = nil
				addEntry(Data.entry)
				p2.setHasPending(next(p2.pending) ~= nil)
			end)
			p2.pending[ReplaceKey] = Data
			p2.setHasPending(true)
			Signal2(List)
			
			return Entry.id
		end
	end
	
	local function cancelPendingReplacement(p3, Id)
		for i, Value in p3.pending do
			if Value.entry.id == Id then
				if Value.thread ~= nil then
					task.cancel(Value.thread)
				end
				p3.pending[i] = nil
				p3.setHasPending(next(p3.pending) ~= nil)
			end
		end
	end
	
	return {
		getToasts = Signal,
		getHasPendingReplacement = GetHasPendingReplacement,
		getToast = SignalsModule.createComputed(function(p4)
			-- upvalues: Signal (copy)
			local SignalResult = Signal(p4)
			
			return if #SignalResult == 0 then nil else SignalResult[#SignalResult].data
		end),
		triggerToast = function(Data)
			-- upvalues: Id (ref), FFlagMomentsLinkCopiedOnceModule (upval), v1 (ref), triggerReplacingToast (copy), Signal (copy), Signal2 (copy)
			Id += 1
			local Data1 = { id = Id, data = Data }
			
			if FFlagMomentsLinkCopiedOnceModule and v1 ~= nil and Data.replaceKey ~= nil then
				return (triggerReplacingToast(v1, Data1, Data.replaceKey))
			end
			local SignalResult = Signal(false)
			
			if #SignalResult >= 4 then
				local List = {}
				
				for i = #SignalResult - 4 + 2, #SignalResult do
					table.insert(List, SignalResult[i])
				end
				table.insert(List, Data1)
				Signal2(List)
			else
				local Copy = table.clone(SignalResult)
				table.insert(Copy, Data1)
				Signal2(Copy)
			end
			return Data1.id
		end,
		dismissToast = function(Id)
			-- upvalues: FFlagMomentsLinkCopiedOnceModule (upval), v1 (ref), cancelPendingReplacement (copy), Signal (copy), Signal2 (copy)
			if FFlagMomentsLinkCopiedOnceModule and v1 ~= nil then
				cancelPendingReplacement(v1, Id)
			end
			local List = {}
			
			for _, Value in Signal(false) do
				if Value.id ~= Id then
					table.insert(List, Value)
				end
			end
			Signal2(List)
		end
	}
end