local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local _ = require(script.Parent.Parent.types)
local _ = require(script.Parent.serverQueueStoreTypes)
local config = {
	maxItems = 20,
	maxItemBytes = 40000,
	maxBatch = 1,
	itemTtlSeconds = 86400
}
local list = {
	1, 2, 4, 8, 16, 30
}
local config1 = {
	queue_full = true,
	item_too_large = true,
	doc_too_large = true,
	invalid_item = true
}

local function _(Tbl)
	return if Tbl == nil then {} else table.clone(Tbl)
end

local function toViewItem(ViewItem)
	local Resources = ViewItem.resources
	
	return {
		isPending = false,
		id = ViewItem.id,
		text = ViewItem.text or "",
		resources = if Resources == nil then {} else table.clone(Resources),
		images = if ViewItem.images == nil then {} else table.clone(ViewItem.images)
	}
end

local function defaultEncode(Input)
	return game:GetService("HttpService"):JSONEncode(Input)
end

local function callProtected(HandleResponse, ...)
	local Packed = table.pack(pcall(HandleResponse, ...))
	
	return Packed[1], Packed[2]
end

return function(p1)
	-- upvalues: defaultEncode (copy), config (copy), SignalsModule (copy), toViewItem (copy), list (copy), config1 (copy), callProtected (copy)
	local Transport = p1.transport
	local Persistence = p1.persistence
	local Now = p1.now or function()
		return DateTime.now().UnixTimestampMillis
	end
	local Delay = p1.delay or function(Delay, p2)
		local DelayedThread = task.delay(Delay, p2)
		
		return function()
			-- upvalues: DelayedThread (copy)
			pcall(task.cancel, DelayedThread)
		end
	end
	local NewId = p1.newId or function()
		return game:GetService("HttpService"):GenerateGUID(false)
	end
	local Encode = p1.encode or defaultEncode
	local Log: (any) -> () = p1.log or function(_) end
	local Flag = false
	local v1 = nil
	local Callback2 = nil
	local Status = "active"
	local Version = 0
	local Flag1 = false
	local Tbl = {}
	local Inflight = nil
	local IsPaused = false
	local PauseReason = nil
	local Limits = config
	local List = {}
	local T = {}
	local Flag2 = false
	local List1 = {}
	local ClientCopies = {}
	local t = {}
	local ServerTimeDelta = 0
	local Count = 0
	local _Random = p1.random or math.random
	local t1 = {}
	local Count1 = 0
	local Count2 = 0
	local Callback3: (() -> ())? = nil
	local Largest = 20
	local Flag3 = false
	local Flag4 = false
	local v2 = "refresh"
	local PollContext = { visible = false, turnRunning = false }
	local Callback1: (() -> ())? = nil
	local Count3 = 0
	local NoTurnRunning = false
	local v3 = nil
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Callback4 = nil
	
	local function emit(p2)
		-- upvalues: t1 (ref), Log (copy)
		for _, value in t1 do
			if not pcall(value, p2) then
				Log(`[ServerQueue] listener_error kind={p2.kind}`)
			end
		end
	end
	
	local function _()
		-- upvalues: Persistence (copy), List (copy), Log (copy)
		if Persistence ~= nil and not pcall(Persistence.save, List) then
			Log("[ServerQueue] outbox_save_failed")
		end
	end
	
	local _ = function(Key)
		-- upvalues: List (copy)
		for i, value in List do
			if value.key == Key then
				return i
			end
		end
		return nil
	end
	
	local _ = function(Key)
		-- upvalues: List (copy)
		local Index = nil
		
		for i, value in List do
			if value.key == Key then
				Index = i
				break
			end
		end
		if Index ~= nil then
			table.remove(List, Index)
		end
	end
	
	local function projectItems()
		-- upvalues: Tbl (ref), List (copy)
		local Copy = table.clone(Tbl)
		local Count = 0
		
		local function _(Id)
			-- upvalues: Copy (copy)
			for i, value in Copy do
				if value.id == Id then
					return i
				end
			end
			return nil
		end
		local v4 = nil
		local Index = nil
		local Index1 = nil
		
		for _, value in List do
			local Op = value.op
			
			if Op.op == "add" then
				Count += 1
				
				if value.optimistic then
					local Id = Op.item.id
					v4 = nil
					
					for i, value1 in Copy do
						if value1.id == Id then
							v4 = i
							break
						end
					end
					if v4 == nil then
						local Resources = Op.item.resources
						table.insert(Copy, {
							isPending = true,
							id = Op.item.id,
							text = Op.item.text or "",
							resources = if Resources == nil then {} else table.clone(Resources),
							images = if Op.item.images == nil then {} else table.clone(Op.item.images)
						})
					end
				end
			else
				if not value.optimistic or Op.op ~= "remove" then
					if value.optimistic and Op.op == "move" then
						local Id = Op.id
						Index1 = nil
						
						for i2, value3 in Copy do
							if value3.id == Id then
								Index1 = i2
								break
							end
						end
						if Index1 ~= nil then
							table.insert(Copy, math.clamp(Op.toIndex, 1, #Copy + 1), (table.remove(Copy, Index1)))
						end
						continue
					end
					continue
				end
				local Id = Op.id
				Index = nil
				
				for i1, value2 in Copy do
					if value2.id == Id then
						Index = i1
						break
					end
				end
				if Index ~= nil then
					table.remove(Copy, Index)
				end
			end
		end
		return Copy, Count
	end
	
	v3 = function()
		-- upvalues: projectItems (copy), Version (ref), Flag1 (ref), Inflight (ref), IsPaused (ref), PauseReason (ref), Limits (ref), List (copy), Flag2 (ref), Status (ref)
		local ProjectItemsResult, ProjectItemsResult2 = projectItems()
		
		return {
			version = Version,
			hasSynced = Flag1,
			items = ProjectItemsResult,
			inflight = Inflight,
			paused = IsPaused,
			pauseReason = PauseReason,
			limits = Limits,
			outboxCount = #List,
			pendingAddCount = ProjectItemsResult2,
			isSending = Flag2,
			status = Status
		}
	end
	
	local Callback = nil
	
	local _ = function()
		-- upvalues: Signal2 (copy), v3 (ref), Log (copy), Callback (ref)
		if not pcall(Signal2, v3()) then
			Log("[ServerQueue] state_listener_threw")
		end
		Callback()
	end
	
	local function applySnapshotData(Snapshot): boolean
		-- upvalues: toViewItem (upval), Tbl (ref), Inflight (ref), IsPaused (ref), PauseReason (ref), Limits (ref), Version (ref), Flag1 (ref), ServerTimeDelta (ref), Now (copy)
		local List = {}
		
		if typeof(Snapshot.items) == "table" then
			for _, item in Snapshot.items do
				table.insert(List, (toViewItem(item)))
			end
		end
		Tbl = List
		Inflight = Snapshot.inflight
		IsPaused = Snapshot.paused == true
		PauseReason = if Snapshot.paused == true then Snapshot.pauseReason else nil
		
		if Snapshot.limits ~= nil then
			Limits = Snapshot.limits
		end
		Version = Snapshot.version
		Flag1 = true
		
		if typeof(Snapshot.serverTime) == "number" then
			ServerTimeDelta = Snapshot.serverTime - Now()
		end
		return true
	end
	
	local _ = function(p3)
		-- upvalues: Flag1 (ref), Version (ref), applySnapshotData (copy)
		return p3 ~= nil and typeof(p3.version) == "number" and ((not Flag1 or p3.version > Version) and applySnapshotData(p3))
	end
	
	local function snapshotFromGet(p3)
		return {
			version = p3.version,
			items = p3.items or {},
			inflight = p3.inflight,
			paused = p3.paused == true,
			pauseReason = p3.pauseReason,
			limits = p3.limits,
			serverTime = p3.serverTime
		}
	end
	
	local function itemOfAdd(Op)
		if Op.op == "add" then
			local Resources = Op.item.resources
			
			return {
				isPending = true,
				id = Op.item.id,
				text = Op.item.text or "",
				resources = if Resources == nil then {} else table.clone(Resources),
				images = if Op.item.images == nil then {} else table.clone(Op.item.images)
			}
		else
			return nil
		end
	end
	
	local function setStatus(Value, ApplyName)
		-- upvalues: Status (ref), List (copy), ClientCopies (copy), emit (copy), itemOfAdd (copy), Persistence (copy), Log (copy)
		if Status == Value then return end
		Status = Value
		
		if Value == "disabled" then
			local Index = nil
			for i = #List, 1, -1 do
				local Entry = List[i]
				local Op = Entry.op
				
				if Op.op == "add" then
					local ClientCopy = ClientCopies[Op.item.id]
					ClientCopies[Op.item.id] = nil
					local Key = Entry.key
					Index = nil
					
					for i1, value in List do
						if value.key == Key then
							Index = i1
							break
						end
					end
					if Index ~= nil then
						table.remove(List, Index)
					end
					emit({
						kind = "rejected",
						outcome = "queue_off",
						itemId = Op.item.id,
						item = itemOfAdd(Op),
						clientCopy = ClientCopy
					})
				end
			end
			if Persistence ~= nil and not pcall(Persistence.save, List) then
				Log("[ServerQueue] outbox_save_failed")
			end
		end
		Log(`[ServerQueue] status={Value} reason={ApplyName}`)
		emit({
			kind = if Value == "disabled" then "disabled" else "unavailable",
			reason = ApplyName
		})
	end
	
	local _ = function(p3): boolean
		return p3.errorCode == -32601 or p3.errorCode == -32001 and (p3.errorReason == "product" or p3.errorReason == "disabled")
	end
	
	local _ = function()
		-- upvalues: Callback3 (ref)
		if Callback3 ~= nil then
			Callback3()
			Callback3 = nil
		end
	end
	
	local function scheduleRetry()
		-- upvalues: Callback3 (ref), Count2 (ref), list (upval), Log (copy), Delay (copy), Callback4 (ref)
		if Callback3 ~= nil then
			Callback3()
			Callback3 = nil
		end
		Count2 += 1
		local Entry = list[math.min(Count2, #list)]
		Log(`[ServerQueue] retry_in={Entry} failures={Count2}`)
		Callback3 = Delay(Entry, function()
			-- upvalues: Callback3 (upval), Callback4 (upval)
			Callback3 = nil
			Callback4()
		end)
	end
	
	local function refresh(Reason)
		-- upvalues: Flag (ref), Status (ref), Flag3 (ref), Flag4 (ref), v2 (ref), Flag1 (ref), Version (ref), Transport (copy), Count (ref), v1 (ref), Now (copy), applySnapshotData (copy), snapshotFromGet (copy), Log (copy), Callback2 (ref), Delay (copy), refresh (copy), Count3 (ref), Signal2 (copy), v3 (ref), Callback (ref), emit (copy), setStatus (copy)
		if Flag or Status ~= "active" then return end
		if Flag3 then
			Flag4 = true
			v2 = Reason
			
			return
		else
			Flag3 = true
			local Version1 = if Flag1 then Version else nil
			Transport.get(Version1, function(p3)
				-- upvalues: Flag3 (upval), Flag (upval), Count (upval), Version1 (copy), v1 (upval), Flag1 (upval), Now (upval), applySnapshotData (upval), snapshotFromGet (upval), Log (upval), Callback2 (upval), Delay (upval), refresh (upval), Version (upval), Count3 (upval), Signal2 (upval), v3 (upval), Callback (upval), emit (upval), Reason (copy), setStatus (upval), Status (upval), Flag4 (upval), v2 (upval)
				Flag3 = false
				
				if Flag then return end
				local Changed = false
				
				if p3.ok and p3.result ~= nil then
					Count = 0
					local Result = p3.result
					local IsVersionBelow: boolean = Result.unchanged ~= true and (Version1 ~= nil and Result.version < Version1)
					
					if not IsVersionBelow then
						v1 = nil
					end
					if Result.unchanged == true then
						Flag1 = true
					elseif IsVersionBelow then
						local v5 = Now()
						
						if v1 == nil then
							v1 = v5
						end
						if (v5 - v1) / 1000 >= 6 then
							v1 = nil
							Changed = applySnapshotData((snapshotFromGet(Result)))
							Log(`[ServerQueue] reset version={Result.version} was={Version1}`)
						else
							Log(`[ServerQueue] older_read version={Result.version} have={Version1}`)
							
							if Callback2 == nil then
								Callback2 = Delay(1.5, function()
									-- upvalues: Callback2 (upval), Flag (upval), refresh (upval)
									Callback2 = nil
									
									if not Flag then
										refresh("older_read")
									end
								end)
							end
						end
					else
						local v6 = snapshotFromGet(Result)
						Changed = v6 ~= nil and typeof(v6.version) == "number" and ((not Flag1 or v6.version > Version) and applySnapshotData(v6))
					end
					if Changed then
						Count3 = 0
					else
						Count3 += 1
					end
					if not pcall(Signal2, v3()) then
						Log("[ServerQueue] state_listener_threw")
					end
					Callback()
					emit({ kind = "synced", reason = Reason, changed = Changed })
				elseif p3.errorCode == -32601 or p3.errorCode == -32001 and (p3.errorReason == "product" or p3.errorReason == "disabled") then
					v1 = nil
					setStatus("disabled", `get_{p3.errorCode}`)
					
					if not pcall(Signal2, v3()) then
						Log("[ServerQueue] state_listener_threw")
					end
					Callback()
				elseif p3.errorCode == -32002 or p3.errorCode == -32005 then
					v1 = nil
					local Text: string = `get_{p3.errorCode}`
					
					if Status ~= "unavailable" then
						Status = "unavailable"
						Log(`[ServerQueue] status=unavailable reason={Text}`)
						emit({ kind = "unavailable", reason = Text })
					end
					if not pcall(Signal2, v3()) then
						Log("[ServerQueue] state_listener_threw")
					end
					Callback()
				else
					v1 = nil
					Count += 1
					Log(`[ServerQueue] get_failed reason={Reason} code={p3.errorCode or "none"} failures={Count}`)
				end
				if Flag4 then
					Flag4 = false
					refresh(v2)
				end
			end)
		end
	end
	
	local _ = function()
		-- upvalues: Tbl (ref), List (copy), Inflight (ref), Flag2 (ref)
		return #Tbl > 0 or (#List > 0 or (Inflight ~= nil or Flag2))
	end
	
	Callback = function()
		-- upvalues: Flag (ref), Status (ref), PollContext (ref), Callback1 (ref), Count3 (ref), Tbl (ref), List (copy), Inflight (ref), Flag2 (ref), NoTurnRunning (ref), Count (ref), _Random (copy), Delay (copy), Flag3 (ref), Flag4 (ref), v2 (ref), Flag1 (ref), Version (ref), Transport (copy), v1 (ref), Now (copy), applySnapshotData (copy), snapshotFromGet (copy), Log (copy), Callback2 (ref), refresh (copy), Signal2 (copy), v3 (ref), Callback (ref), emit (copy), setStatus (copy)
		if not Flag and (Status == "active" and PollContext.visible) then
			local NoTurnRunning1: boolean = not (#Tbl > 0 or (#List > 0 or (Inflight ~= nil or Flag2))) and not PollContext.turnRunning
			
			if Callback1 ~= nil then
				if NoTurnRunning1 == NoTurnRunning then return end
				Callback1()
				Callback1 = nil
			end
			NoTurnRunning = NoTurnRunning1
			local Largest = 5
			
			if NoTurnRunning1 then
				Largest = 60
			elseif Count3 >= 3 then
				Largest = 10
			end
			if Count > 0 then
				local Smallest = math.min(30, 2 ^ Count * 5)
				Largest = math.max(Largest, Smallest + Smallest * 0.2 * _Random())
			end
			Callback1 = Delay(Largest, function()
				-- upvalues: Callback1 (upval), Flag (upval), Status (upval), Flag3 (upval), Flag4 (upval), v2 (upval), Flag1 (upval), Version (upval), Transport (upval), Count (upval), v1 (upval), Now (upval), applySnapshotData (upval), snapshotFromGet (upval), Log (upval), Callback2 (upval), Delay (upval), refresh (upval), Count3 (upval), Signal2 (upval), v3 (upval), Callback (upval), emit (upval), setStatus (upval)
				Callback1 = nil
				
				if not Flag and Status == "active" then
					if Flag3 then
						Flag4 = true
						v2 = "poll"
					else
						Flag3 = true
						local Version1 = if Flag1 then Version else nil
						local Reason = "poll"
						Transport.get(Version1, function(p3)
							-- upvalues: Flag3 (upval), Flag (upval), Count (upval), Version1 (copy), v1 (upval), Flag1 (upval), Now (upval), applySnapshotData (upval), snapshotFromGet (upval), Log (upval), Callback2 (upval), Delay (upval), refresh (upval), Version (upval), Count3 (upval), Signal2 (upval), v3 (upval), Callback (upval), emit (upval), Reason (copy), setStatus (upval), Status (upval), Flag4 (upval), v2 (upval)
							Flag3 = false
							
							if Flag then return end
							local Changed = false
							
							if p3.ok and p3.result ~= nil then
								Count = 0
								local Result = p3.result
								local IsVersionBelow: boolean = Result.unchanged ~= true and (Version1 ~= nil and Result.version < Version1)
								
								if not IsVersionBelow then
									v1 = nil
								end
								if Result.unchanged == true then
									Flag1 = true
								elseif IsVersionBelow then
									local v5 = Now()
									
									if v1 == nil then
										v1 = v5
									end
									if (v5 - v1) / 1000 >= 6 then
										v1 = nil
										Changed = applySnapshotData((snapshotFromGet(Result)))
										Log(`[ServerQueue] reset version={Result.version} was={Version1}`)
									else
										Log(`[ServerQueue] older_read version={Result.version} have={Version1}`)
										
										if Callback2 == nil then
											Callback2 = Delay(1.5, function()
												-- upvalues: Callback2 (upval), Flag (upval), refresh (upval)
												Callback2 = nil
												
												if not Flag then
													refresh("older_read")
												end
											end)
										end
									end
								else
									local v6 = snapshotFromGet(Result)
									Changed = v6 ~= nil and typeof(v6.version) == "number" and ((not Flag1 or v6.version > Version) and applySnapshotData(v6))
								end
								if Changed then
									Count3 = 0
								else
									Count3 += 1
								end
								if not pcall(Signal2, v3()) then
									Log("[ServerQueue] state_listener_threw")
								end
								Callback()
								emit({ kind = "synced", reason = Reason, changed = Changed })
							elseif p3.errorCode == -32601 or p3.errorCode == -32001 and (p3.errorReason == "product" or p3.errorReason == "disabled") then
								v1 = nil
								setStatus("disabled", `get_{p3.errorCode}`)
								
								if not pcall(Signal2, v3()) then
									Log("[ServerQueue] state_listener_threw")
								end
								Callback()
							elseif p3.errorCode == -32002 or p3.errorCode == -32005 then
								v1 = nil
								local Text: string = `get_{p3.errorCode}`
								
								if Status ~= "unavailable" then
									Status = "unavailable"
									Log(`[ServerQueue] status=unavailable reason={Text}`)
									emit({ kind = "unavailable", reason = Text })
								end
								if not pcall(Signal2, v3()) then
									Log("[ServerQueue] state_listener_threw")
								end
								Callback()
							else
								v1 = nil
								Count += 1
								Log(`[ServerQueue] get_failed reason={Reason} code={p3.errorCode or "none"} failures={Count}`)
							end
							if Flag4 then
								Flag4 = false
								refresh(v2)
							end
						end)
					end
				end
				Callback()
			end)
			
			return
		else
			if Callback1 ~= nil then
				Callback1()
				Callback1 = nil
			end
			Count3 = 0
		end
	end
	
	local function dropEntry(p3, Outcome)
		-- upvalues: List (copy), ClientCopies (copy), Log (copy), emit (copy)
		local Key = p3.key
		local Index = nil
		
		for i, value in List do
			if value.key == Key then
				Index = i
				break
			end
		end
		if Index ~= nil then
			table.remove(List, Index)
		end
		local Op = p3.op
		
		if Op.op == "add" then
			ClientCopies[Op.item.id] = nil
		end
		Log(`[ServerQueue] outbox_dropped op={Op.op} outcome={Outcome}`)
		emit({ kind = "outbox_dropped", outcome = Outcome })
	end
	
	local function settleEntry(p4, Outcome)
		-- upvalues: List (copy), ClientCopies (copy), config1 (upval), Log (copy), emit (copy), itemOfAdd (copy)
		local Key = p4.key
		local Index = nil
		
		for i, value in List do
			if value.key == Key then
				Index = i
				break
			end
		end
		if Index ~= nil then
			table.remove(List, Index)
		end
		local Op = p4.op
		
		if Op.op == "add" then
			local ClientCopy = ClientCopies[Op.item.id]
			
			if config1[Outcome] == true then
				ClientCopies[Op.item.id] = nil
				Log(`[ServerQueue] add_rejected outcome={Outcome}`)
				emit({
					kind = "rejected",
					itemId = Op.item.id,
					outcome = Outcome,
					item = itemOfAdd(Op),
					clientCopy = ClientCopy
				})
				
				return
			else
				ClientCopies[Op.item.id] = nil
				emit({ kind = "acked", itemId = Op.item.id, outcome = Outcome })
			end
		end
	end
	
	local function sendOutboxBatch()
		-- upvalues: List (copy), Largest (ref), Flag2 (ref), T (ref), Persistence (copy), Log (copy), Signal2 (copy), v3 (ref), Callback (ref), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), emit (copy), scheduleRetry (copy), Count2 (ref), Callback3 (ref), settleEntry (copy), Status (ref), Flag3 (ref), Flag4 (ref), v2 (ref), Transport (copy), Count (ref), v1 (ref), Now (copy), snapshotFromGet (copy), Callback2 (ref), Delay (copy), refresh (copy), Count3 (ref), setStatus (copy), Callback4 (ref), dropEntry (copy), callProtected (upval)
		local List1 = {}
		local List2 = {}
		
		for _, value in List do
			if math.min(Largest, 20) <= #List1 then break end
			table.insert(List1, value)
			table.insert(List2, value.op)
		end
		Flag2 = true
		
		for _, value1 in List1 do
			T[value1.key] = true
			value1.attempted = true
		end
		if Persistence ~= nil and not pcall(Persistence.save, List) then
			Log("[ServerQueue] outbox_save_failed")
		end
		if not pcall(Signal2, v3()) then
			Log("[ServerQueue] state_listener_threw")
		end
		Callback()
		
		local function handleResponse(p5)
			-- upvalues: Flag2 (upval), T (upval), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), emit (upval), scheduleRetry (upval), Signal2 (upval), v3 (upval), Log (upval), Callback (upval), Count2 (upval), Callback3 (upval), List1 (copy), settleEntry (upval), Persistence (upval), List (upval), Status (upval), Flag3 (upval), Flag4 (upval), v2 (upval), Transport (upval), Count (upval), v1 (upval), Now (upval), snapshotFromGet (upval), Callback2 (upval), Delay (upval), refresh (upval), Count3 (upval), setStatus (upval), Callback4 (upval), Largest (upval), dropEntry (upval)
			Flag2 = false
			T = {}
			
			if Flag then return end
			if p5.ok and p5.result ~= nil then
				local Result = p5.result
				
				if Result.status == "contended" then
					local Snapshot = Result.snapshot
					
					if Snapshot ~= nil and typeof(Snapshot.version) == "number" and (not Flag1 or Snapshot.version > Version) then
						local _ = applySnapshotData(Snapshot)
					end
					emit({ kind = "contended" })
					scheduleRetry()
					
					if not pcall(Signal2, v3()) then
						Log("[ServerQueue] state_listener_threw")
					end
					Callback()
					
					return
				else
					Count2 = 0
					
					if Callback3 ~= nil then
						Callback3()
						Callback3 = nil
					end
					local Snapshot = Result.snapshot
					
					if Snapshot ~= nil and typeof(Snapshot.version) == "number" and (not Flag1 or Snapshot.version > Version) then
						local _ = applySnapshotData(Snapshot)
					end
					local Outcomes = {}
					
					if typeof(Result.results) == "table" then
						for _, result in Result.results do
							Outcomes[result.op + 1] = result.outcome
						end
					end
					for i, value in List1 do
						settleEntry(value, Outcomes[i] or "ok")
					end
					if Persistence ~= nil and not pcall(Persistence.save, List) then
						Log("[ServerQueue] outbox_save_failed")
					end
					if not pcall(Signal2, v3()) then
						Log("[ServerQueue] state_listener_threw")
					end
					Callback()
					
					for _, outcome in Outcomes do
						if outcome == "not_found" then
							if Flag or Status ~= "active" then break end
							if Flag3 then
								Flag4 = true
								v2 = "op_not_found"
								break
							else
								Flag3 = true
								local Version1 = if Flag1 then Version else nil
								local Reason = "op_not_found"
								Transport.get(Version1, function(p6)
									-- upvalues: Flag3 (upval), Flag (upval), Count (upval), Version1 (copy), v1 (upval), Flag1 (upval), Now (upval), applySnapshotData (upval), snapshotFromGet (upval), Log (upval), Callback2 (upval), Delay (upval), refresh (upval), Version (upval), Count3 (upval), Signal2 (upval), v3 (upval), Callback (upval), emit (upval), Reason (copy), setStatus (upval), Status (upval), Flag4 (upval), v2 (upval)
									Flag3 = false
									
									if Flag then return end
									local Changed = false
									
									if p6.ok and p6.result ~= nil then
										Count = 0
										local Result = p6.result
										local IsVersionBelow: boolean = Result.unchanged ~= true and (Version1 ~= nil and Result.version < Version1)
										
										if not IsVersionBelow then
											v1 = nil
										end
										if Result.unchanged == true then
											Flag1 = true
										elseif IsVersionBelow then
											local v5 = Now()
											
											if v1 == nil then
												v1 = v5
											end
											if (v5 - v1) / 1000 >= 6 then
												v1 = nil
												Changed = applySnapshotData((snapshotFromGet(Result)))
												Log(`[ServerQueue] reset version={Result.version} was={Version1}`)
											else
												Log(`[ServerQueue] older_read version={Result.version} have={Version1}`)
												
												if Callback2 == nil then
													Callback2 = Delay(1.5, function()
														-- upvalues: Callback2 (upval), Flag (upval), refresh (upval)
														Callback2 = nil
														
														if not Flag then
															refresh("older_read")
														end
													end)
												end
											end
										else
											local v6 = snapshotFromGet(Result)
											Changed = v6 ~= nil and typeof(v6.version) == "number" and ((not Flag1 or v6.version > Version) and applySnapshotData(v6))
										end
										if Changed then
											Count3 = 0
										else
											Count3 += 1
										end
										if not pcall(Signal2, v3()) then
											Log("[ServerQueue] state_listener_threw")
										end
										Callback()
										emit({ kind = "synced", reason = Reason, changed = Changed })
									elseif p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled") then
										v1 = nil
										setStatus("disabled", `get_{p6.errorCode}`)
										
										if not pcall(Signal2, v3()) then
											Log("[ServerQueue] state_listener_threw")
										end
										Callback()
									elseif p6.errorCode == -32002 or p6.errorCode == -32005 then
										v1 = nil
										local Text: string = `get_{p6.errorCode}`
										
										if Status ~= "unavailable" then
											Status = "unavailable"
											Log(`[ServerQueue] status=unavailable reason={Text}`)
											emit({ kind = "unavailable", reason = Text })
										end
										if not pcall(Signal2, v3()) then
											Log("[ServerQueue] state_listener_threw")
										end
										Callback()
									else
										v1 = nil
										Count += 1
										Log(`[ServerQueue] get_failed reason={Reason} code={p6.errorCode or "none"} failures={Count}`)
									end
									if Flag4 then
										Flag4 = false
										refresh(v2)
									end
								end)
								break
							end
						end
					end
					Callback4()
					
					return
				end
			else
				local ErrorCode = p5.errorCode
				
				if p5.errorCode == -32601 or p5.errorCode == -32001 and (p5.errorReason == "product" or p5.errorReason == "disabled") then
					setStatus("disabled", `apply_{ErrorCode}`)
					
					if not pcall(Signal2, v3()) then
						Log("[ServerQueue] state_listener_threw")
					end
					Callback()
					
					return
				elseif ErrorCode == -32002 or ErrorCode == -32005 then
					local ApplyName: string = `apply_{ErrorCode}`
					
					if Status ~= "unavailable" then
						Status = "unavailable"
						Log(`[ServerQueue] status=unavailable reason={ApplyName}`)
						emit({ kind = "unavailable", reason = ApplyName })
					end
					if not pcall(Signal2, v3()) then
						Log("[ServerQueue] state_listener_threw")
					end
					Callback()
					
					return
				elseif ErrorCode == -32007 or ErrorCode == -32602 then
					if #List1 > 1 then
						Largest = if ErrorCode == -32007 then math.max(1, (math.floor(#List1 / 2))) else 1
						Log(`[ServerQueue] batch_split limit={Largest}`)
					else
						local Entry = List1[1]
						local ItemTooLarge: string = if ErrorCode == -32007 then "item_too_large" else "invalid_item"
						
						if Entry.op.op == "add" then
							settleEntry(Entry, ItemTooLarge)
						else
							dropEntry(Entry, ItemTooLarge)
						end
						if Persistence ~= nil and not pcall(Persistence.save, List) then
							Log("[ServerQueue] outbox_save_failed")
						end
					end
					if not pcall(Signal2, v3()) then
						Log("[ServerQueue] state_listener_threw")
					end
					Callback()
					Callback4()
					
					return
				else
					Log(`[ServerQueue] apply_failed code={ErrorCode or "none"} ops={#List1}`)
					scheduleRetry()
					
					if not pcall(Signal2, v3()) then
						Log("[ServerQueue] state_listener_threw")
					end
					Callback()
				end
			end
		end
		
		Transport.apply(List2, function(p6)
			-- upvalues: callProtected (upval), handleResponse (copy), Log (upval), List2 (copy), Flag2 (upval), T (upval), Flag (upval), scheduleRetry (upval), Callback4 (upval)
			local CallProtectedResult, CallProtectedResult2 = callProtected(handleResponse, p6)
			
			if CallProtectedResult then return end
			Log(`[ServerQueue] answer_handler_threw ops={#List2}`)
			Flag2 = false
			T = {}
			
			if not Flag then
				scheduleRetry()
				Callback4()
			end
			error(CallProtectedResult2, 0)
		end)
	end
	
	local _ = function()
		-- upvalues: List1 (copy), Flag2 (ref), Signal2 (copy), v3 (ref), Log (copy), Callback (ref), Callback4 (ref)
		local Removed: (any) -> () = table.remove(List1, 1)
		Flag2 = true
		
		if not pcall(Signal2, v3()) then
			Log("[ServerQueue] state_listener_threw")
		end
		Callback()
		Removed(function()
			-- upvalues: Flag2 (upval), Signal2 (upval), v3 (upval), Log (upval), Callback (upval), Callback4 (upval)
			Flag2 = false
			
			if not pcall(Signal2, v3()) then
				Log("[ServerQueue] state_listener_threw")
			end
			Callback()
			Callback4()
		end)
	end
	
	Callback4 = function()
		-- upvalues: Flag (ref), Status (ref), Flag2 (ref), List1 (copy), Signal2 (copy), v3 (ref), Log (copy), Callback (ref), Callback4 (ref), List (copy), Callback3 (ref), sendOutboxBatch (copy)
		if Flag or Status ~= "active" or Flag2 then return end
		if #List1 > 0 then
			local Removed: (any) -> () = table.remove(List1, 1)
			Flag2 = true
			
			if not pcall(Signal2, v3()) then
				Log("[ServerQueue] state_listener_threw")
			end
			Callback()
			Removed(function()
				-- upvalues: Flag2 (upval), Signal2 (upval), v3 (upval), Log (upval), Callback (upval), Callback4 (upval)
				Flag2 = false
				
				if not pcall(Signal2, v3()) then
					Log("[ServerQueue] state_listener_threw")
				end
				Callback()
				Callback4()
			end)
			
			return
		elseif #List > 0 and Callback3 == nil then
			sendOutboxBatch()
		end
	end
	
	local _ = function(p6, p7)
		-- upvalues: List1 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref)
		table.insert(List1, function(Callback)
			-- upvalues: Transport (upval), p6 (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), p7 (copy), Log (upval)
			Transport.apply(p6, function(p8)
				-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), p7 (upval), Log (upval)
				if Flag then
					Callback()
					
					return
				end
				if p8.ok and p8.result ~= nil and p8.result.status ~= "contended" then
					local Snapshot = p8.result.snapshot
					
					if Snapshot ~= nil and typeof(Snapshot.version) == "number" and (not Flag1 or Snapshot.version > Version) then
						local _ = applySnapshotData(Snapshot)
					end
				elseif p8.errorCode == -32601 or p8.errorCode == -32001 and (p8.errorReason == "product" or p8.errorReason == "disabled") then
					setStatus("disabled", `apply_{p8.errorCode}`)
				end
				local v5, v6 = callProtected(p7, p8)
				Callback()
				
				if not v5 then
					Log("[ServerQueue] direct_callback_threw")
					error(v6, 0)
				end
			end)
		end)
		Callback4()
	end
	
	local _ = function(p6)
		if not p6.ok or p6.result == nil then
			local IsErrorCodeMatch: boolean = p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled")
			
			return if IsErrorCodeMatch then "disabled" else "transport_error"
		elseif p6.result.status == "contended" then
			return "contended"
		else
			local Result = p6.result.results[1]
			
			return if Result == nil then "ok" else Result.outcome
		end
	end
	
	local function pushOutbox(Op, Optimistic)
		-- upvalues: List (copy), NewId (copy), Now (copy), Persistence (copy), Log (copy), Signal2 (copy), v3 (ref), Callback (ref), Callback4 (ref)
		table.insert(List, {
			key = NewId(),
			op = Op,
			optimistic = Optimistic,
			addedAtMs = Now()
		})
		
		if Persistence ~= nil and not pcall(Persistence.save, List) then
			Log("[ServerQueue] outbox_save_failed")
		end
		if not pcall(Signal2, v3()) then
			Log("[ServerQueue] state_listener_threw")
		end
		Callback()
		Callback4()
	end
	
	local _ = function(Id)
		-- upvalues: projectItems (copy)
		for _, value in projectItems() do
			if value.id == Id then
				return value
			end
		end
		return nil
	end
	
	local function enqueue(ViewItem)
		-- upvalues: Status (ref), NewId (copy), projectItems (copy), v3 (ref), Limits (ref), Encode (copy), ClientCopies (copy), t (copy), pushOutbox (copy)
		if Status == "disabled" then
			return false, "disabled"
		end
		local Id = ViewItem.id or NewId()
		local v5 = nil
		
		for _, value in projectItems() do
			if value.id == Id then
				v5 = value
				break
			end
		end
		if v5 ~= nil then
			return true, Id
		end
		local v6: boolean = ViewItem.images ~= nil and #ViewItem.images > 0
		local v7: boolean = ViewItem.resources ~= nil and #ViewItem.resources > 0
		
		if string.match(ViewItem.text, "^%s*$") ~= nil and not v6 and not v7 then
			return false, "empty"
		end
		if Limits.maxItems <= #v3().items then
			return false, "queue_full"
		end
		local Item = {
			id = Id,
			text = if ViewItem.text == "" then nil else ViewItem.text,
			resources = if ViewItem.resources == nil or #ViewItem.resources <= 0 then nil else ViewItem.resources,
			images = if ViewItem.images == nil or #ViewItem.images <= 0 then nil else ViewItem.images
		}
		local config = { op = "add", item = Item }
		local Success, Result = pcall(Encode, Item)
		
		if Success and Limits.maxItemBytes < #Result then
			return false, "item_too_large"
		end
		if ViewItem.clientCopy ~= nil then
			ClientCopies[Id] = ViewItem.clientCopy
		end
		t[Id] = true
		pushOutbox(config, true)
		
		return true, Id
	end
	
	local function isUnsentAdd(Id)
		-- upvalues: List (copy), T (ref)
		for _, value in List do
			local Op = value.op
			
			if Op.op == "add" and Op.item.id == Id and T[value.key] ~= true and value.attempted ~= true then
				return value
			end
		end
		return nil
	end
	
	local function remove(Id)
		-- upvalues: Status (ref), isUnsentAdd (copy), List (copy), ClientCopies (copy), Persistence (copy), Log (copy), Signal2 (copy), v3 (ref), Callback (ref), projectItems (copy), pushOutbox (copy)
		if Status == "disabled" then return end
		local IsUnsentAdd = isUnsentAdd(Id)
		
		if IsUnsentAdd == nil then
			local v8 = nil
			
			for _, value1 in projectItems() do
				if value1.id == Id then
					v8 = value1
					break
				end
			end
			if v8 ~= nil then
				pushOutbox({ op = "remove", id = Id }, true)
				
				return
			end
			return
		else
			local Key = IsUnsentAdd.key
			local Index = nil
			
			for i, value in List do
				if value.key == Key then
					Index = i
					break
				end
			end
			if Index ~= nil then
				table.remove(List, Index)
			end
			ClientCopies[Id] = nil
			local Index1 = 1
			while Index1 <= #List do
				local Op = List[Index1].op
				
				if Op.op == "move" and Op.id == Id then
					table.remove(List, Index1)
				else
					Index1 += 1
				end
			end
			if Persistence ~= nil and not pcall(Persistence.save, List) then
				Log("[ServerQueue] outbox_save_failed")
			end
			if not pcall(Signal2, v3()) then
				Log("[ServerQueue] state_listener_threw")
			end
			Callback()
		end
	end
	
	local function move(Id, Value: number)
		-- upvalues: Status (ref), projectItems (copy), pushOutbox (copy)
		if Status ~= "disabled" then
			local v9 = nil
			
			for _, value in projectItems() do
				if value.id == Id then
					v9 = value
					break
				end
			end
			if v9 ~= nil then
				pushOutbox({
					op = "move",
					id = Id,
					toIndex = math.max(1, (math.floor(Value)))
				}, true)
				
				return
			end
		end
	end
	
	local function pause(Reason, Callback: (any) -> ())
		-- upvalues: Status (ref), List1 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref)
		if Status == "active" then
			local list = { { op = "pause", reason = Reason } }
			
			local function v167(p6)
				-- upvalues: Callback (copy)
				if Callback ~= nil then
					local Disabled = nil
					if p6.ok and p6.result ~= nil then
						if p6.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p6.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsErrorCodeMatch: boolean = p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled")
						Disabled = if IsErrorCodeMatch then "disabled" else "transport_error"
					end
					Callback(Disabled)
				end
			end
			
			table.insert(List1, function(Callback)
				-- upvalues: Transport (upval), list (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v167 (copy), Log (upval)
				Transport.apply(list, function(p6)
					-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v167 (upval), Log (upval)
					if Flag then
						Callback()
						
						return
					end
					if p6.ok and p6.result ~= nil and p6.result.status ~= "contended" then
						local Snapshot = p6.result.snapshot
						
						if Snapshot ~= nil and typeof(Snapshot.version) == "number" and (not Flag1 or Snapshot.version > Version) then
							local _ = applySnapshotData(Snapshot)
						end
					elseif p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled") then
						setStatus("disabled", `apply_{p6.errorCode}`)
					end
					local v10, v11 = callProtected(v167, p6)
					Callback()
					
					if not v10 then
						Log("[ServerQueue] direct_callback_threw")
						error(v11, 0)
					end
				end)
			end)
			Callback4()
			
			return
		elseif Callback ~= nil then
			Callback("disabled")
		end
	end
	
	local function resume(Callback: (any) -> ())
		-- upvalues: Status (ref), List1 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref)
		if Status == "active" then
			local list = { { op = "resume" } }
			
			local function v172(p6)
				-- upvalues: Callback (copy)
				if Callback ~= nil then
					local Disabled = nil
					if p6.ok and p6.result ~= nil then
						if p6.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p6.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsErrorCodeMatch: boolean = p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled")
						Disabled = if IsErrorCodeMatch then "disabled" else "transport_error"
					end
					Callback(Disabled)
				end
			end
			
			table.insert(List1, function(Callback)
				-- upvalues: Transport (upval), list (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v172 (copy), Log (upval)
				Transport.apply(list, function(p6)
					-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v172 (upval), Log (upval)
					if Flag then
						Callback()
						
						return
					end
					if p6.ok and p6.result ~= nil and p6.result.status ~= "contended" then
						local Snapshot = p6.result.snapshot
						
						if Snapshot ~= nil and typeof(Snapshot.version) == "number" and (not Flag1 or Snapshot.version > Version) then
							local _ = applySnapshotData(Snapshot)
						end
					elseif p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled") then
						setStatus("disabled", `apply_{p6.errorCode}`)
					end
					local v10, v11 = callProtected(v172, p6)
					Callback()
					
					if not v10 then
						Log("[ServerQueue] direct_callback_threw")
						error(v11, 0)
					end
				end)
			end)
			Callback4()
			
			return
		elseif Callback ~= nil then
			Callback("disabled")
		end
	end
	
	local function resumeInOrder()
		-- upvalues: Status (ref), pushOutbox (copy)
		if Status ~= "disabled" then
			pushOutbox({ op = "resume" }, false)
			
			return
		end
	end
	
	local function takeForEdit(Id, Callback: (any, any) -> ())
		-- upvalues: projectItems (copy), isUnsentAdd (copy), remove (copy), Status (ref), Delay (copy), List1 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref)
		local v10 = nil
		
		for _, value in projectItems() do
			if value.id == Id then
				v10 = value
				break
			end
		end
		if v10 == nil then
			Callback(nil, "not_found")
			
			return
		end
		if isUnsentAdd(Id) ~= nil then
			remove(Id)
			Callback(v10, "ok")
			
			return
		end
		if v10.isPending then
			Callback(nil, "busy")
			
			return
		end
		if Status == "active" then
			local Count = 0
			
			local function attempt()
				-- upvalues: Count (ref), Id (copy), Status (upval), Delay (upval), attempt (copy), Callback (copy), v10 (copy), List1 (upval), Transport (upval), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), Log (upval), Callback4 (upval)
				Count += 1
				local list = { { op = "remove", id = Id } }
				
				local function v180(p6)
					-- upvalues: Count (upval), Status (upval), Delay (upval), attempt (upval), Callback (upval), v10 (upval)
					local Disabled = nil
					if p6.ok and p6.result ~= nil then
						if p6.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p6.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsErrorCodeMatch: boolean = p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled")
						Disabled = if IsErrorCodeMatch then "disabled" else "transport_error"
					end
					if Disabled == "transport_error" and Count < 3 and Status == "active" then
						Delay(1, attempt)
						
						return
					end
					if Disabled == "ok" or (Disabled == "not_found" or Disabled == "noop") and Count > 1 then
						Callback(v10, "ok")
						
						return
					else
						Callback(nil, Disabled)
					end
				end
				
				table.insert(List1, function(Callback)
					-- upvalues: Transport (upval), list (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v180 (copy), Log (upval)
					Transport.apply(list, function(p6)
						-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v180 (upval), Log (upval)
						if Flag then
							Callback()
							
							return
						end
						if p6.ok and p6.result ~= nil and p6.result.status ~= "contended" then
							local Snapshot = p6.result.snapshot
							
							if Snapshot ~= nil and typeof(Snapshot.version) == "number" and (not Flag1 or Snapshot.version > Version) then
								local _ = applySnapshotData(Snapshot)
							end
						elseif p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled") then
							setStatus("disabled", `apply_{p6.errorCode}`)
						end
						local v11, v12 = callProtected(v180, p6)
						Callback()
						
						if not v11 then
							Log("[ServerQueue] direct_callback_threw")
							error(v12, 0)
						end
					end)
				end)
				Callback4()
			end
			
			attempt()
			
			return
		else
			Callback(nil, "disabled")
		end
	end
	
	local function claim(Ids, p6, Callback: (any) -> ())
		-- upvalues: NewId (copy), Status (ref), Delay (copy), List1 (copy), Transport (copy), Flag1 (ref), Version (ref), applySnapshotData (copy), Callback4 (ref), Flag (ref), setStatus (copy), callProtected (upval), Log (copy)
		local Id = NewId()
		
		if Status == "active" then
			local Count = 0
			
			local function attempt()
				-- upvalues: Count (ref), Id (copy), Ids (copy), p6 (copy), Status (upval), Delay (upval), attempt (copy), List1 (upval), Transport (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), Callback4 (upval), Callback (copy), Flag (upval), setStatus (upval), callProtected (upval), Log (upval)
				Count += 1
				local list = {
					{
						op = "claim",
						claimId = Id,
						ids = Ids,
						sendNow = if p6 then true else nil
					}
				}
				
				local function v188(p7)
					-- upvalues: Count (upval), Status (upval), Delay (upval), attempt (upval), List1 (upval), Transport (upval), Id (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), Callback4 (upval), Callback (upval)
					local Disabled = nil
					if p7.ok and p7.result ~= nil then
						if p7.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p7.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsErrorCodeMatch: boolean = p7.errorCode == -32601 or p7.errorCode == -32001 and (p7.errorReason == "product" or p7.errorReason == "disabled")
						Disabled = if IsErrorCodeMatch then "disabled" else "transport_error"
					end
					if Disabled == "transport_error" and Count < 3 and Status == "active" then
						Delay(1, attempt)
						
						return
					end
					if Disabled == "transport_error" or Disabled == "contended" then
						if Status == "active" then
							table.insert(List1, function(Callback)
								-- upvalues: Transport (upval), Id (upval), Flag1 (upval), Version (upval), applySnapshotData (upval)
								Transport.apply({ { op = "release", claimId = Id } }, function(p8)
									-- upvalues: Flag1 (upval), Version (upval), applySnapshotData (upval), Callback (copy)
									if p8.ok and p8.result ~= nil and p8.result.status == "ok" then
										local Snapshot = p8.result.snapshot
										
										if Snapshot ~= nil and typeof(Snapshot.version) == "number" and (not Flag1 or Snapshot.version > Version) then
											local _ = applySnapshotData(Snapshot)
										end
									end
									Callback()
								end)
							end)
							Callback4()
						end
						Callback({ ok = false, outcome = Disabled, claimId = Id })
						
						return
					else
						local Result = if p7.result == nil then nil else p7.result
						
						if Disabled == "ok" and Result ~= nil and Result.claim ~= nil then
							Callback({ ok = true, claim = Result.claim, claimId = Id })
							
							return
						else
							local Result1 = if Result == nil then nil else Result.results[1]
							Callback({
								ok = false,
								outcome = Disabled,
								inflight = if Result1 == nil then nil else Result1.inflight,
								claimId = Id
							})
						end
					end
				end
				
				table.insert(List1, function(Callback)
					-- upvalues: Transport (upval), list (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v188 (copy), Log (upval)
					Transport.apply(list, function(p7)
						-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v188 (upval), Log (upval)
						if Flag then
							Callback()
							
							return
						end
						if p7.ok and p7.result ~= nil and p7.result.status ~= "contended" then
							local Snapshot = p7.result.snapshot
							
							if Snapshot ~= nil and typeof(Snapshot.version) == "number" and (not Flag1 or Snapshot.version > Version) then
								local _ = applySnapshotData(Snapshot)
							end
						elseif p7.errorCode == -32601 or p7.errorCode == -32001 and (p7.errorReason == "product" or p7.errorReason == "disabled") then
							setStatus("disabled", `apply_{p7.errorCode}`)
						end
						local v11, v12 = callProtected(v188, p7)
						Callback()
						
						if not v11 then
							Log("[ServerQueue] direct_callback_threw")
							error(v12, 0)
						end
					end)
				end)
				Callback4()
			end
			
			attempt()
			
			return
		else
			Callback({ ok = false, outcome = "disabled", claimId = Id })
		end
	end
	
	local function release(ClaimId, Callback: (any) -> ())
		-- upvalues: Status (ref), List1 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref)
		if Status == "active" then
			local list = { { op = "release", claimId = ClaimId } }
			
			local function v197(p6)
				-- upvalues: Callback (copy)
				if Callback ~= nil then
					local Disabled = nil
					if p6.ok and p6.result ~= nil then
						if p6.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p6.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsErrorCodeMatch: boolean = p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled")
						Disabled = if IsErrorCodeMatch then "disabled" else "transport_error"
					end
					Callback(Disabled)
				end
			end
			
			table.insert(List1, function(Callback)
				-- upvalues: Transport (upval), list (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v197 (copy), Log (upval)
				Transport.apply(list, function(p6)
					-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v197 (upval), Log (upval)
					if Flag then
						Callback()
						
						return
					end
					if p6.ok and p6.result ~= nil and p6.result.status ~= "contended" then
						local Snapshot = p6.result.snapshot
						
						if Snapshot ~= nil and typeof(Snapshot.version) == "number" and (not Flag1 or Snapshot.version > Version) then
							local _ = applySnapshotData(Snapshot)
						end
					elseif p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled") then
						setStatus("disabled", `apply_{p6.errorCode}`)
					end
					local v11, v12 = callProtected(v197, p6)
					Callback()
					
					if not v11 then
						Log("[ServerQueue] direct_callback_threw")
						error(v12, 0)
					end
				end)
			end)
			Callback4()
			
			return
		elseif Callback ~= nil then
			Callback("disabled")
		end
	end
	
	local function retryNow(Reason)
		-- upvalues: Flag (ref), Status (ref), Count2 (ref), Callback3 (ref), Flag3 (ref), Flag4 (ref), v2 (ref), Flag1 (ref), Version (ref), Transport (copy), Count (ref), v1 (ref), Now (copy), applySnapshotData (copy), snapshotFromGet (copy), Log (copy), Callback2 (ref), Delay (copy), refresh (copy), Count3 (ref), Signal2 (copy), v3 (ref), Callback (ref), emit (copy), setStatus (copy), Callback4 (ref)
		if Flag or Status == "disabled" then return end
		if Status == "unavailable" then
			Status = "active"
		end
		Count2 = 0
		
		if Callback3 ~= nil then
			Callback3()
			Callback3 = nil
		end
		if not Flag and Status == "active" then
			if Flag3 then
				Flag4 = true
				v2 = Reason
			else
				Flag3 = true
				local Version1 = if Flag1 then Version else nil
				Transport.get(Version1, function(p6)
					-- upvalues: Flag3 (upval), Flag (upval), Count (upval), Version1 (copy), v1 (upval), Flag1 (upval), Now (upval), applySnapshotData (upval), snapshotFromGet (upval), Log (upval), Callback2 (upval), Delay (upval), refresh (upval), Version (upval), Count3 (upval), Signal2 (upval), v3 (upval), Callback (upval), emit (upval), Reason (copy), setStatus (upval), Status (upval), Flag4 (upval), v2 (upval)
					Flag3 = false
					
					if Flag then return end
					local Changed = false
					
					if p6.ok and p6.result ~= nil then
						Count = 0
						local Result = p6.result
						local IsVersionBelow: boolean = Result.unchanged ~= true and (Version1 ~= nil and Result.version < Version1)
						
						if not IsVersionBelow then
							v1 = nil
						end
						if Result.unchanged == true then
							Flag1 = true
						elseif IsVersionBelow then
							local v11 = Now()
							
							if v1 == nil then
								v1 = v11
							end
							if (v11 - v1) / 1000 >= 6 then
								v1 = nil
								Changed = applySnapshotData((snapshotFromGet(Result)))
								Log(`[ServerQueue] reset version={Result.version} was={Version1}`)
							else
								Log(`[ServerQueue] older_read version={Result.version} have={Version1}`)
								
								if Callback2 == nil then
									Callback2 = Delay(1.5, function()
										-- upvalues: Callback2 (upval), Flag (upval), refresh (upval)
										Callback2 = nil
										
										if not Flag then
											refresh("older_read")
										end
									end)
								end
							end
						else
							local v12 = snapshotFromGet(Result)
							Changed = v12 ~= nil and typeof(v12.version) == "number" and ((not Flag1 or v12.version > Version) and applySnapshotData(v12))
						end
						if Changed then
							Count3 = 0
						else
							Count3 += 1
						end
						if not pcall(Signal2, v3()) then
							Log("[ServerQueue] state_listener_threw")
						end
						Callback()
						emit({ kind = "synced", reason = Reason, changed = Changed })
					elseif p6.errorCode == -32601 or p6.errorCode == -32001 and (p6.errorReason == "product" or p6.errorReason == "disabled") then
						v1 = nil
						setStatus("disabled", `get_{p6.errorCode}`)
						
						if not pcall(Signal2, v3()) then
							Log("[ServerQueue] state_listener_threw")
						end
						Callback()
					elseif p6.errorCode == -32002 or p6.errorCode == -32005 then
						v1 = nil
						local Text: string = `get_{p6.errorCode}`
						
						if Status ~= "unavailable" then
							Status = "unavailable"
							Log(`[ServerQueue] status=unavailable reason={Text}`)
							emit({ kind = "unavailable", reason = Text })
						end
						if not pcall(Signal2, v3()) then
							Log("[ServerQueue] state_listener_threw")
						end
						Callback()
					else
						v1 = nil
						Count += 1
						Log(`[ServerQueue] get_failed reason={Reason} code={p6.errorCode or "none"} failures={Count}`)
					end
					if Flag4 then
						Flag4 = false
						refresh(v2)
					end
				end)
			end
		end
		Callback4()
	end
	
	if Persistence ~= nil then
		local Success, Result = pcall(Persistence.load)
		
		if Success and typeof(Result) == "table" then
			local ScaledItemTtlSeconds = config.itemTtlSeconds * 1000
			local NowResult = Now()
			
			for _, value in Result do
				if NowResult - value.addedAtMs <= ScaledItemTtlSeconds then
					table.insert(List, value)
				end
			end
			if #List ~= #Result and Persistence ~= nil and not pcall(Persistence.save, List) then
				Log("[ServerQueue] outbox_save_failed")
			end
		end
	end
	Signal2(v3())
	
	return {
		getState = Signal,
		subscribeEvents = function(p6)
			-- upvalues: Count1 (ref), t1 (ref)
			Count1 += 1
			local Count: number = Count1
			t1[Count] = p6
			
			return function()
				-- upvalues: t1 (upval), Count (copy)
				t1[Count] = nil
			end
		end,
		enqueue = enqueue,
		remove = remove,
		move = move,
		pause = pause,
		resume = resume,
		resumeInOrder = resumeInOrder,
		takeForEdit = takeForEdit,
		claim = claim,
		release = release,
		refresh = refresh,
		retryNow = retryNow,
		setPollContext = function(Value)
			-- upvalues: PollContext (ref), Callback (ref), Callback4 (ref)
			PollContext = Value
			Callback()
			Callback4()
		end,
		getServerNow = function()
			-- upvalues: Now (copy), ServerTimeDelta (ref)
			return Now() + ServerTimeDelta
		end,
		wasEnqueuedHere = function(p6): boolean
			-- upvalues: t (copy)
			return t[p6] == true
		end,
		getClientCopy = function(p6)
			-- upvalues: ClientCopies (copy)
			return ClientCopies[p6]
		end,
		destroy = function()
			-- upvalues: Flag (ref), Callback3 (ref), Callback2 (ref), Callback1 (ref), t1 (ref)
			Flag = true
			
			if Callback3 ~= nil then
				Callback3()
				Callback3 = nil
			end
			if Callback2 ~= nil then
				Callback2()
				Callback2 = nil
			end
			if Callback1 ~= nil then
				Callback1()
				Callback1 = nil
			end
			t1 = {}
		end
	}
end