-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 38.6ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local _ = require(script.Parent.Parent.types)
local _ = require(script.Parent.serverQueueStoreTypes)
local Config = {
	maxItems = 20,
	maxItemBytes = 40000,
	maxBatch = 1,
	itemTtlSeconds = 86400
}
local List = {
	1, 2, 4, 8, 16, 30
}
local Set = {
	queue_full = true,
	item_too_large = true,
	doc_too_large = true,
	invalid_item = true
}

local function cloneBlocks(Tbl) --[[ Line: 90 | Recovered 6 calls inlined by the compiler ]]
	return if Tbl == nil then {} else table.clone(Tbl)
end

local function toViewItem(ViewItem)
	-- upvalues: cloneBlocks (copy)
	local Resources = ViewItem.resources
	
	return {
		isPending = false,
		id = ViewItem.id,
		text = ViewItem.text or "",
		resources = cloneBlocks(Resources),
		images = cloneBlocks(ViewItem.images)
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
	-- upvalues: defaultEncode (copy), Config (copy), SignalsModule (copy), toViewItem (copy), List (copy), Set (copy), callProtected (copy), cloneBlocks (copy)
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
	local Limits = Config
	local List1 = {}
	local T = {}
	local Flag2 = false
	local List2 = {}
	local ClientCopies = {}
	local T1 = {}
	local ServerTimeDelta = 0
	local Count = 0
	local _Random = p1.random or math.random
	local T2 = {}
	local Count1 = 0
	local Count2 = 0
	local Callback3: (() -> ())? = nil
	local Largest = 20
	local Flag3 = false
	local Flag4 = false
	local v2 = "refresh"
	local Flags = { visible = false, turnRunning = false }
	local Callback1: (() -> ())? = nil
	local Count3 = 0
	local NoTurnRunning = false
	local v3 = nil
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Callback4 = nil
	
	local function emit(RejectedInfo)
		-- upvalues: T2 (ref), Log (copy)
		for _, Value in T2 do
			if not pcall(Value, RejectedInfo) then
				Log(`[ServerQueue] listener_error kind={RejectedInfo.kind}`)
			end
		end
	end
	
	local function persist() --[[ Line: 188 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: Persistence (copy), List1 (copy), Log (copy)
		if Persistence ~= nil and not pcall(Persistence.save, List1) then
			Log("[ServerQueue] outbox_save_failed")
		end
	end
	
	local function findOutboxIndex(Key)
		-- upvalues: List1 (copy)
		for i, Value in List1 do
			if Value.key == Key then
				return i
			end
		end
		return nil
	end
	
	local function removeOutboxEntry(Key) --[[ Line: 206 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: List1 (copy)
		local Index = nil
		
		for i, Value in List1 do
			if Value.key == Key then
				Index = i
				break
			end
		end
		if Index ~= nil then
			table.remove(List1, Index)
		end
	end
	
	local function projectItems()
		-- upvalues: Tbl (ref), List1 (copy), cloneBlocks (upval)
		local Copy = table.clone(Tbl)
		local Count = 0
		
		local function indexOf(Id)
			-- upvalues: Copy (copy)
			for i, Value in Copy do
				if Value.id == Id then
					return i
				end
			end
			return nil
		end
		local v4 = nil
		local Index = nil
		local Index1 = nil
		
		for _, Value in List1 do
			local Op = Value.op
			
			if Op.op == "add" then
				Count += 1
				
				if Value.optimistic then
					local Id = Op.item.id
					v4 = nil
					
					for i, Value1 in Copy do
						if Value1.id == Id then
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
							resources = cloneBlocks(Resources),
							images = cloneBlocks(Op.item.images)
						})
					end
				end
			else
				if not Value.optimistic or Op.op ~= "remove" then
					if Value.optimistic and Op.op == "move" then
						local Id = Op.id
						Index1 = nil
						
						for i, Value2 in Copy do
							if Value2.id == Id then
								Index1 = i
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
				
				for i, Value3 in Copy do
					if Value3.id == Id then
						Index = i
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
		-- upvalues: projectItems (copy), Version (ref), Flag1 (ref), Inflight (ref), IsPaused (ref), PauseReason (ref), Limits (ref), List1 (copy), Flag2 (ref), Status (ref)
		local ProjectItemsResult, ProjectItemsResult2 = projectItems()
		
		return {
			version = Version,
			hasSynced = Flag1,
			items = ProjectItemsResult,
			inflight = Inflight,
			paused = IsPaused,
			pauseReason = PauseReason,
			limits = Limits,
			outboxCount = #List1,
			pendingAddCount = ProjectItemsResult2,
			isSending = Flag2,
			status = Status
		}
	end
	
	local Callback = nil
	
	local function notify() --[[ Line: 274 | Recovered 15 calls inlined by the compiler ]]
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
			for _, Item in Snapshot.items do
				table.insert(List, (toViewItem(Item)))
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
	
	local function applySnapshot(p2) --[[ Line: 307 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag1 (ref), Version (ref), applySnapshotData (copy)
		return p2 ~= nil and typeof(p2.version) == "number" and (not (Flag1 and p2.version <= Version) and applySnapshotData(p2))
	end
	
	local function snapshotFromGet(p2)
		return {
			version = p2.version,
			items = p2.items or {},
			inflight = p2.inflight,
			paused = p2.paused == true,
			pauseReason = p2.pauseReason,
			limits = p2.limits,
			serverTime = p2.serverTime
		}
	end
	
	local function itemOfAdd(Op)
		-- upvalues: cloneBlocks (upval)
		if Op.op == "add" then
			local Resources = Op.item.resources
			
			return {
				isPending = true,
				id = Op.item.id,
				text = Op.item.text or "",
				resources = cloneBlocks(Resources),
				images = cloneBlocks(Op.item.images)
			}
		else
			return nil
		end
	end
	
	local function setStatus(Value, ApplyName)
		-- upvalues: Status (ref), List1 (copy), ClientCopies (copy), emit (copy), itemOfAdd (copy), Persistence (copy), Log (copy), persist (copy), removeOutboxEntry (copy)
		if Status == Value then return end
		Status = Value
		
		if Value == "disabled" then
			for i = #List1, 1, -1 do
				local Item = List1[i]
				local Op = Item.op
				
				if Op.op == "add" then
					local ClientCopy = ClientCopies[Op.item.id]
					ClientCopies[Op.item.id] = nil
					local Key = Item.key
					removeOutboxEntry(Key)
					emit({
						kind = "rejected",
						outcome = "queue_off",
						itemId = Op.item.id,
						item = itemOfAdd(Op),
						clientCopy = ClientCopy
					})
				end
			end
			persist()
		end
		Log(`[ServerQueue] status={Value} reason={ApplyName}`)
		emit({
			kind = if Value == "disabled" then "disabled" else "unavailable",
			reason = ApplyName
		})
	end
	
	local function isDisabledResponse(p2): boolean --[[ Line: 375 | Recovered 9 calls inlined by the compiler ]]
		return p2.errorCode == -32601 or p2.errorCode == -32001 and (p2.errorReason == "product" or p2.errorReason == "disabled")
	end
	
	local function clearRetry() --[[ Line: 383 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: Callback3 (ref)
		if Callback3 ~= nil then
			Callback3()
			Callback3 = nil
		end
	end
	
	local function scheduleRetry()
		-- upvalues: Callback3 (ref), Count2 (ref), List (upval), Log (copy), Delay (copy), Callback4 (ref), clearRetry (copy)
		clearRetry()
		Count2 += 1
		local Item = List[math.min(Count2, #List)]
		Log(`[ServerQueue] retry_in={Item} failures={Count2}`)
		Callback3 = Delay(Item, function()
			-- upvalues: Callback3 (upval), Callback4 (upval)
			Callback3 = nil
			Callback4()
		end)
	end
	
	local function refresh(Reason)
		-- upvalues: Flag (ref), Status (ref), Flag3 (ref), Flag4 (ref), v2 (ref), Flag1 (ref), Version (ref), Transport (copy), Count (ref), v1 (ref), Now (copy), applySnapshotData (copy), snapshotFromGet (copy), Log (copy), Callback2 (ref), Delay (copy), refresh (copy), Count3 (ref), Signal2 (copy), v3 (ref), Callback (ref), emit (copy), setStatus (copy), notify (copy), isDisabledResponse (copy), applySnapshot (copy)
		if Flag or Status ~= "active" then return end
		if Flag3 then
			Flag4 = true
			v2 = Reason
		else
			Flag3 = true
			local Version1 = if Flag1 then Version else nil
			Transport.get(Version1, function(p2)
				-- upvalues: Flag3 (upval), Flag (upval), Count (upval), Version1 (copy), v1 (upval), Flag1 (upval), Now (upval), applySnapshotData (upval), snapshotFromGet (upval), Log (upval), Callback2 (upval), Delay (upval), refresh (upval), Version (upval), Count3 (upval), Signal2 (upval), v3 (upval), Callback (upval), emit (upval), Reason (copy), setStatus (upval), Status (upval), Flag4 (upval), v2 (upval), notify (upval), isDisabledResponse (upval), applySnapshot (upval)
				Flag3 = false
				
				if Flag then return end
				local Changed = false
				
				if p2.ok and p2.result ~= nil then
					Count = 0
					local Result = p2.result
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
						Changed = applySnapshot(v6)
					end
					if Changed then
						Count3 = 0
					else
						Count3 += 1
					end
					notify()
					emit({ kind = "synced", reason = Reason, changed = Changed })
				elseif isDisabledResponse(p2) then
					v1 = nil
					setStatus("disabled", `get_{p2.errorCode}`)
					notify()
				elseif p2.errorCode == -32002 or p2.errorCode == -32005 then
					v1 = nil
					local Text: string = `get_{p2.errorCode}`
					
					if Status ~= "unavailable" then
						Status = "unavailable"
						Log(`[ServerQueue] status=unavailable reason={Text}`)
						emit({ kind = "unavailable", reason = Text })
					end
					notify()
				else
					v1 = nil
					Count += 1
					Log(`[ServerQueue] get_failed reason={Reason} code={p2.errorCode or "none"} failures={Count}`)
				end
				if Flag4 then
					Flag4 = false
					refresh(v2)
				end
			end)
		end
	end
	
	local function hasQueueWork() --[[ Line: 489 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Tbl (ref), List1 (copy), Inflight (ref), Flag2 (ref)
		return #Tbl > 0 or (#List1 > 0 or (Inflight ~= nil or Flag2))
	end
	
	Callback = function()
		-- upvalues: Flag (ref), Status (ref), Flags (ref), Callback1 (ref), Count3 (ref), Tbl (ref), List1 (copy), Inflight (ref), Flag2 (ref), NoTurnRunning (ref), Count (ref), _Random (copy), Delay (copy), Flag3 (ref), Flag4 (ref), v2 (ref), Flag1 (ref), Version (ref), Transport (copy), v1 (ref), Now (copy), applySnapshotData (copy), snapshotFromGet (copy), Log (copy), Callback2 (ref), refresh (copy), Signal2 (copy), v3 (ref), Callback (ref), emit (copy), setStatus (copy), hasQueueWork (copy)
		if not Flag and (Status == "active" and Flags.visible) then
			local NoTurnRunning1: boolean = not hasQueueWork() and not Flags.turnRunning
			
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
						Transport.get(Version1, function(p2)
							-- upvalues: Flag3 (upval), Flag (upval), Count (upval), Version1 (copy), v1 (upval), Flag1 (upval), Now (upval), applySnapshotData (upval), snapshotFromGet (upval), Log (upval), Callback2 (upval), Delay (upval), refresh (upval), Version (upval), Count3 (upval), Signal2 (upval), v3 (upval), Callback (upval), emit (upval), Reason (copy), setStatus (upval), Status (upval), Flag4 (upval), v2 (upval)
							Flag3 = false
							
							if Flag then return end
							local Changed = false
							
							if p2.ok and p2.result ~= nil then
								Count = 0
								local Result = p2.result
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
									Changed = applySnapshot(v6)
								end
								if Changed then
									Count3 = 0
								else
									Count3 += 1
								end
								notify()
								emit({ kind = "synced", reason = Reason, changed = Changed })
							elseif isDisabledResponse(p2) then
								v1 = nil
								setStatus("disabled", `get_{p2.errorCode}`)
								notify()
							elseif p2.errorCode == -32002 or p2.errorCode == -32005 then
								v1 = nil
								local Text: string = `get_{p2.errorCode}`
								
								if Status ~= "unavailable" then
									Status = "unavailable"
									Log(`[ServerQueue] status=unavailable reason={Text}`)
									emit({ kind = "unavailable", reason = Text })
								end
								notify()
							else
								v1 = nil
								Count += 1
								Log(`[ServerQueue] get_failed reason={Reason} code={p2.errorCode or "none"} failures={Count}`)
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
		else
			if Callback1 ~= nil then
				Callback1()
				Callback1 = nil
			end
			Count3 = 0
		end
	end
	
	local function dropEntry(p2, Outcome)
		-- upvalues: List1 (copy), ClientCopies (copy), Log (copy), emit (copy), removeOutboxEntry (copy)
		local Key = p2.key
		removeOutboxEntry(Key)
		local Op = p2.op
		
		if Op.op == "add" then
			ClientCopies[Op.item.id] = nil
		end
		Log(`[ServerQueue] outbox_dropped op={Op.op} outcome={Outcome}`)
		emit({ kind = "outbox_dropped", outcome = Outcome })
	end
	
	local function settleEntry(p2, Outcome)
		-- upvalues: List1 (copy), ClientCopies (copy), Set (upval), Log (copy), emit (copy), itemOfAdd (copy), removeOutboxEntry (copy)
		local Key = p2.key
		removeOutboxEntry(Key)
		local Op = p2.op
		
		if Op.op == "add" then
			local ClientCopy = ClientCopies[Op.item.id]
			
			if Set[Outcome] == true then
				ClientCopies[Op.item.id] = nil
				Log(`[ServerQueue] add_rejected outcome={Outcome}`)
				emit({
					kind = "rejected",
					itemId = Op.item.id,
					outcome = Outcome,
					item = itemOfAdd(Op),
					clientCopy = ClientCopy
				})
			else
				ClientCopies[Op.item.id] = nil
				emit({ kind = "acked", itemId = Op.item.id, outcome = Outcome })
			end
		end
	end
	
	local function sendOutboxBatch()
		-- upvalues: List1 (copy), Largest (ref), Flag2 (ref), T (ref), Persistence (copy), Log (copy), Signal2 (copy), v3 (ref), Callback (ref), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), emit (copy), scheduleRetry (copy), Count2 (ref), Callback3 (ref), settleEntry (copy), Status (ref), Flag3 (ref), Flag4 (ref), v2 (ref), Transport (copy), Count (ref), v1 (ref), Now (copy), snapshotFromGet (copy), Callback2 (ref), Delay (copy), refresh (copy), Count3 (ref), setStatus (copy), Callback4 (ref), dropEntry (copy), callProtected (upval), persist (copy), notify (copy), clearRetry (copy), isDisabledResponse (copy)
		local List = {}
		local Ops = {}
		
		for _, Value in List1 do
			if math.min(Largest, 20) <= #List then break end
			table.insert(List, Value)
			table.insert(Ops, Value.op)
		end
		Flag2 = true
		
		for _, Value in List do
			T[Value.key] = true
			Value.attempted = true
		end
		persist()
		notify()
		local function handleResponse(p2)
			-- upvalues: Flag2 (upval), T (upval), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), emit (upval), scheduleRetry (upval), Signal2 (upval), v3 (upval), Log (upval), Callback (upval), Count2 (upval), Callback3 (upval), List (copy), settleEntry (upval), Persistence (upval), List1 (upval), Status (upval), Flag3 (upval), Flag4 (upval), v2 (upval), Transport (upval), Count (upval), v1 (upval), Now (upval), snapshotFromGet (upval), Callback2 (upval), Delay (upval), refresh (upval), Count3 (upval), setStatus (upval), Callback4 (upval), Largest (upval), dropEntry (upval), persist (upval), notify (upval), clearRetry (upval), isDisabledResponse (upval)
			Flag2 = false
			T = {}
			
			if Flag then return end
			if p2.ok and p2.result ~= nil then
				local Result = p2.result
				
				if Result.status == "contended" then
					local Snapshot = Result.snapshot
					
					if not (Snapshot == nil or typeof(Snapshot.version) ~= "number" or Flag1 and Snapshot.version <= Version) then
						local _ = applySnapshotData(Snapshot)
					end
					emit({ kind = "contended" })
					scheduleRetry()
					notify()
				else
					Count2 = 0
					clearRetry()
					local Snapshot = Result.snapshot
					
					if not (Snapshot == nil or typeof(Snapshot.version) ~= "number" or Flag1 and Snapshot.version <= Version) then
						local _ = applySnapshotData(Snapshot)
					end
					local Outcomes = {}
					
					if typeof(Result.results) == "table" then
						for _, Result1 in Result.results do
							Outcomes[Result1.op + 1] = Result1.outcome
						end
					end
					for i, Value in List do
						settleEntry(Value, Outcomes[i] or "ok")
					end
					persist()
					notify()
					for _, Outcome in Outcomes do
						if Outcome == "not_found" then
							if Flag or Status ~= "active" then break end
							if Flag3 then
								Flag4 = true
								v2 = "op_not_found"
								break
							else
								Flag3 = true
								local Version1 = if Flag1 then Version else nil
								local Reason = "op_not_found"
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
											Changed = applySnapshot(v6)
										end
										if Changed then
											Count3 = 0
										else
											Count3 += 1
										end
										notify()
										emit({ kind = "synced", reason = Reason, changed = Changed })
									elseif isDisabledResponse(p3) then
										v1 = nil
										setStatus("disabled", `get_{p3.errorCode}`)
										notify()
									elseif p3.errorCode == -32002 or p3.errorCode == -32005 then
										v1 = nil
										local Text: string = `get_{p3.errorCode}`
										
										if Status ~= "unavailable" then
											Status = "unavailable"
											Log(`[ServerQueue] status=unavailable reason={Text}`)
											emit({ kind = "unavailable", reason = Text })
										end
										notify()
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
								break
							end
						end
					end
					Callback4()
				end
			else
				local ErrorCode = p2.errorCode
				
				if isDisabledResponse(p2) then
					setStatus("disabled", `apply_{ErrorCode}`)
					notify()
				elseif ErrorCode == -32002 or ErrorCode == -32005 then
					local ApplyName: string = `apply_{ErrorCode}`
					
					if Status ~= "unavailable" then
						Status = "unavailable"
						Log(`[ServerQueue] status=unavailable reason={ApplyName}`)
						emit({ kind = "unavailable", reason = ApplyName })
					end
					notify()
				elseif ErrorCode == -32007 or ErrorCode == -32602 then
					if #List > 1 then
						Largest = if ErrorCode == -32007 then math.max(1, (math.floor(#List / 2))) else 1
						Log(`[ServerQueue] batch_split limit={Largest}`)
					else
						local Item = List[1]
						local ItemTooLarge: string = if ErrorCode == -32007 then "item_too_large" else "invalid_item"
						
						if Item.op.op == "add" then
							settleEntry(Item, ItemTooLarge)
						else
							dropEntry(Item, ItemTooLarge)
						end
						persist()
					end
					notify()
					Callback4()
				else
					Log(`[ServerQueue] apply_failed code={ErrorCode or "none"} ops={#List}`)
					scheduleRetry()
					notify()
				end
			end
		end
		
		Transport.apply(Ops, function(p3)
			-- upvalues: callProtected (upval), handleResponse (copy), Log (upval), Ops (copy), Flag2 (upval), T (upval), Flag (upval), scheduleRetry (upval), Callback4 (upval)
			local CallProtectedResult, CallProtectedResult2 = callProtected(handleResponse, p3)
			
			if CallProtectedResult then return end
			Log(`[ServerQueue] answer_handler_threw ops={#Ops}`)
			Flag2 = false
			T = {}
			
			if not Flag then
				scheduleRetry()
				Callback4()
			end
			error(CallProtectedResult2, 0)
		end)
	end
	
	local function runJob()
		-- upvalues: List2 (copy), Flag2 (ref), Signal2 (copy), v3 (ref), Log (copy), Callback (ref), Callback4 (ref), notify (copy)
		local Removed: (any) -> () = table.remove(List2, 1)
		Flag2 = true
		notify()
		Removed(function()
			-- upvalues: Flag2 (upval), Signal2 (upval), v3 (upval), Log (upval), Callback (upval), Callback4 (upval), notify (upval)
			Flag2 = false
			notify()
			Callback4()
		end)
	end
	
	Callback4 = function()
		-- upvalues: Flag (ref), Status (ref), Flag2 (ref), List2 (copy), Signal2 (copy), v3 (ref), Log (copy), Callback (ref), Callback4 (ref), List1 (copy), Callback3 (ref), sendOutboxBatch (copy), notify (copy)
		if Flag or Status ~= "active" or Flag2 then return end
		if #List2 > 0 then
			local Removed: (any) -> () = table.remove(List2, 1)
			Flag2 = true
			notify()
			Removed(function()
				-- upvalues: Flag2 (upval), Signal2 (upval), v3 (upval), Log (upval), Callback (upval), Callback4 (upval)
				Flag2 = false
				notify()
				Callback4()
			end)
		elseif #List1 > 0 and Callback3 == nil then
			sendOutboxBatch()
		end
	end
	
	local function runDirect(p3, p4)
		-- upvalues: List2 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref), isDisabledResponse (copy)
		table.insert(List2, function(Callback)
			-- upvalues: Transport (upval), p3 (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), p4 (copy), Log (upval), isDisabledResponse (upval)
			Transport.apply(p3, function(p5)
				-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), p4 (upval), Log (upval), isDisabledResponse (upval)
				if Flag then
					Callback()
					
					return
				end
				if p5.ok and p5.result ~= nil and p5.result.status ~= "contended" then
					local Snapshot = p5.result.snapshot
					
					if not (Snapshot == nil or typeof(Snapshot.version) ~= "number" or Flag1 and Snapshot.version <= Version) then
						local _ = applySnapshotData(Snapshot)
					end
				elseif isDisabledResponse(p5) then
					setStatus("disabled", `apply_{p5.errorCode}`)
				end
				local v5, v6 = callProtected(p4, p5)
				Callback()
				
				if not v5 then
					Log("[ServerQueue] direct_callback_threw")
					error(v6, 0)
				end
			end)
		end)
		Callback4()
	end
	
	local function firstOutcome(p3)
		-- upvalues: isDisabledResponse (copy)
		if not p3.ok or p3.result == nil then
			local IsDisabledResponse: boolean = isDisabledResponse(p3)
			
			return if IsDisabledResponse then "disabled" else "transport_error"
		elseif p3.result.status == "contended" then
			return "contended"
		else
			local Result = p3.result.results[1]
			
			return if Result == nil then "ok" else Result.outcome
		end
	end
	
	local function pushOutbox(Op, Optimistic)
		-- upvalues: List1 (copy), NewId (copy), Now (copy), Persistence (copy), Log (copy), Signal2 (copy), v3 (ref), Callback (ref), Callback4 (ref), persist (copy), notify (copy)
		table.insert(List1, {
			key = NewId(),
			op = Op,
			optimistic = Optimistic,
			addedAtMs = Now()
		})
		persist()
		notify()
		Callback4()
	end
	
	local function findViewItem(Id)
		-- upvalues: projectItems (copy)
		for _, Value in projectItems() do
			if Value.id == Id then
				return Value
			end
		end
		return nil
	end
	
	local function enqueue(ViewItem)
		-- upvalues: Status (ref), NewId (copy), projectItems (copy), v3 (ref), Limits (ref), Encode (copy), ClientCopies (copy), T1 (copy), pushOutbox (copy)
		if Status == "disabled" then
			return false, "disabled"
		end
		local Id = ViewItem.id or NewId()
		local v5 = nil
		
		for _, Value in projectItems() do
			if Value.id == Id then
				v5 = Value
				break
			end
		end
		if v5 ~= nil then
			return true, Id
		end
		local Enabled: boolean = ViewItem.images ~= nil and #ViewItem.images > 0
		local Enabled1: boolean = ViewItem.resources ~= nil and #ViewItem.resources > 0
		
		if string.match(ViewItem.text, "^%s*$") ~= nil and not Enabled and not Enabled1 then
			return false, "empty"
		end
		local CountItems = #v3().items
		
		if Limits.maxItems <= CountItems then
			return false, "queue_full"
		end
		local Item = {
			id = Id,
			text = if ViewItem.text == "" then nil else ViewItem.text,
			resources = if ViewItem.resources == nil or #ViewItem.resources <= 0 then nil else ViewItem.resources,
			images = if ViewItem.images == nil or #ViewItem.images <= 0 then nil else ViewItem.images
		}
		local Data = { op = "add", item = Item }
		local Success, Result = pcall(Encode, Item)
		
		if Success and Limits.maxItemBytes < #Result then
			return false, "item_too_large"
		end
		if ViewItem.clientCopy ~= nil then
			ClientCopies[Id] = ViewItem.clientCopy
		end
		T1[Id] = true
		pushOutbox(Data, true)
		
		return true, Id
	end
	
	local function isUnsentAdd(Id)
		-- upvalues: List1 (copy), T (ref)
		for _, Value in List1 do
			local Op = Value.op
			
			if Op.op == "add" and Op.item.id == Id and T[Value.key] ~= true and Value.attempted ~= true then
				return Value
			end
		end
		return nil
	end
	
	local function remove(Id)
		-- upvalues: Status (ref), isUnsentAdd (copy), List1 (copy), ClientCopies (copy), Persistence (copy), Log (copy), Signal2 (copy), v3 (ref), Callback (ref), projectItems (copy), pushOutbox (copy), persist (copy), removeOutboxEntry (copy), notify (copy)
		if Status == "disabled" then return end
		local IsUnsentAdd = isUnsentAdd(Id)
		
		if IsUnsentAdd == nil then
			local v6 = nil
			
			for _, Value in projectItems() do
				if Value.id == Id then
					v6 = Value
					break
				end
			end
			if v6 ~= nil then
				pushOutbox({ op = "remove", id = Id }, true)
				
				return
			end
		else
			local Key = IsUnsentAdd.key
			removeOutboxEntry(Key)
			ClientCopies[Id] = nil
			local Index = 1
			while Index <= #List1 do
				local Op = List1[Index].op
				
				if Op.op == "move" and Op.id == Id then
					table.remove(List1, Index)
				else
					Index += 1
				end
			end
			persist()
			notify()
		end
	end
	
	local function move(Id, Value: number)
		-- upvalues: Status (ref), projectItems (copy), pushOutbox (copy)
		if Status ~= "disabled" then
			local v7 = nil
			
			for _, Value1 in projectItems() do
				if Value1.id == Id then
					v7 = Value1
					break
				end
			end
			if v7 ~= nil then
				pushOutbox({
					op = "move",
					id = Id,
					toIndex = math.max(1, (math.floor(Value)))
				}, true)
			end
		end
	end
	
	local function pause(Reason, Callback: (any) -> ())
		-- upvalues: Status (ref), List2 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref), isDisabledResponse (copy)
		if Status == "active" then
			local List = { { op = "pause", reason = Reason } }
			
			local function v168(p3)
				-- upvalues: Callback (copy), isDisabledResponse (upval)
				if Callback ~= nil then
					local Disabled = nil
					if p3.ok and p3.result ~= nil then
						if p3.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p3.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsDisabledResponse: boolean = isDisabledResponse(p3)
						Disabled = if IsDisabledResponse then "disabled" else "transport_error"
					end
					Callback(Disabled)
				end
			end
			
			table.insert(List2, function(Callback)
				-- upvalues: Transport (upval), List (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v168 (copy), Log (upval)
				Transport.apply(List, function(p3)
					-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v168 (upval), Log (upval), isDisabledResponse (upval)
					if Flag then
						Callback()
						
						return
					end
					if p3.ok and p3.result ~= nil and p3.result.status ~= "contended" then
						local Snapshot = p3.result.snapshot
						
						if not (Snapshot == nil or typeof(Snapshot.version) ~= "number" or Flag1 and Snapshot.version <= Version) then
							local _ = applySnapshotData(Snapshot)
						end
					elseif isDisabledResponse(p3) then
						setStatus("disabled", `apply_{p3.errorCode}`)
					end
					local v8, v9 = callProtected(v168, p3)
					Callback()
					
					if not v8 then
						Log("[ServerQueue] direct_callback_threw")
						error(v9, 0)
					end
				end)
			end)
			Callback4()
		elseif Callback ~= nil then
			Callback("disabled")
		end
	end
	
	local function resume(Callback: (any) -> ())
		-- upvalues: Status (ref), List2 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref), isDisabledResponse (copy)
		if Status == "active" then
			local List = { { op = "resume" } }
			
			local function v173(p3)
				-- upvalues: Callback (copy), isDisabledResponse (upval)
				if Callback ~= nil then
					local Disabled = nil
					if p3.ok and p3.result ~= nil then
						if p3.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p3.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsDisabledResponse: boolean = isDisabledResponse(p3)
						Disabled = if IsDisabledResponse then "disabled" else "transport_error"
					end
					Callback(Disabled)
				end
			end
			
			table.insert(List2, function(Callback)
				-- upvalues: Transport (upval), List (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v173 (copy), Log (upval)
				Transport.apply(List, function(p3)
					-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v173 (upval), Log (upval), isDisabledResponse (upval)
					if Flag then
						Callback()
						
						return
					end
					if p3.ok and p3.result ~= nil and p3.result.status ~= "contended" then
						local Snapshot = p3.result.snapshot
						
						if not (Snapshot == nil or typeof(Snapshot.version) ~= "number" or Flag1 and Snapshot.version <= Version) then
							local _ = applySnapshotData(Snapshot)
						end
					elseif isDisabledResponse(p3) then
						setStatus("disabled", `apply_{p3.errorCode}`)
					end
					local v8, v9 = callProtected(v173, p3)
					Callback()
					
					if not v8 then
						Log("[ServerQueue] direct_callback_threw")
						error(v9, 0)
					end
				end)
			end)
			Callback4()
		elseif Callback ~= nil then
			Callback("disabled")
		end
	end
	
	local function resumeInOrder()
		-- upvalues: Status (ref), pushOutbox (copy)
		if Status ~= "disabled" then
			pushOutbox({ op = "resume" }, false)
		end
	end
	
	local function takeForEdit(Id, Callback: (any, any) -> ())
		-- upvalues: projectItems (copy), isUnsentAdd (copy), remove (copy), Status (ref), Delay (copy), List2 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref), isDisabledResponse (copy)
		local v8 = nil
		
		for _, Value in projectItems() do
			if Value.id == Id then
				v8 = Value
				break
			end
		end
		if v8 == nil then
			Callback(nil, "not_found")
			
			return
		end
		if isUnsentAdd(Id) ~= nil then
			remove(Id)
			Callback(v8, "ok")
			
			return
		end
		if v8.isPending then
			Callback(nil, "busy")
			
			return
		end
		if Status == "active" then
			local Count = 0
			
			local function attempt()
				-- upvalues: Count (ref), Id (copy), Status (upval), Delay (upval), attempt (copy), Callback (copy), v8 (copy), List2 (upval), Transport (upval), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), Log (upval), Callback4 (upval), isDisabledResponse (upval)
				Count += 1
				local List = { { op = "remove", id = Id } }
				
				local function v181(p3)
					-- upvalues: Count (upval), Status (upval), Delay (upval), attempt (upval), Callback (upval), v8 (upval), isDisabledResponse (upval)
					local Disabled = nil
					if p3.ok and p3.result ~= nil then
						if p3.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p3.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsDisabledResponse: boolean = isDisabledResponse(p3)
						Disabled = if IsDisabledResponse then "disabled" else "transport_error"
					end
					if Disabled == "transport_error" and Count < 3 and Status == "active" then
						Delay(1, attempt)
						
						return
					end
					if Disabled == "ok" or (Disabled == "not_found" or Disabled == "noop") and Count > 1 then
						Callback(v8, "ok")
					else
						Callback(nil, Disabled)
					end
				end
				
				table.insert(List2, function(Callback)
					-- upvalues: Transport (upval), List (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v181 (copy), Log (upval)
					Transport.apply(List, function(p3)
						-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v181 (upval), Log (upval), isDisabledResponse (upval)
						if Flag then
							Callback()
							
							return
						end
						if p3.ok and p3.result ~= nil and p3.result.status ~= "contended" then
							local Snapshot = p3.result.snapshot
							
							if not (Snapshot == nil or typeof(Snapshot.version) ~= "number" or Flag1 and Snapshot.version <= Version) then
								local _ = applySnapshotData(Snapshot)
							end
						elseif isDisabledResponse(p3) then
							setStatus("disabled", `apply_{p3.errorCode}`)
						end
						local v9, v10 = callProtected(v181, p3)
						Callback()
						
						if not v9 then
							Log("[ServerQueue] direct_callback_threw")
							error(v10, 0)
						end
					end)
				end)
				Callback4()
			end
			
			attempt()
		else
			Callback(nil, "disabled")
		end
	end
	
	local function claim(Ids, p3, Callback: (any) -> ())
		-- upvalues: NewId (copy), Status (ref), Delay (copy), List2 (copy), Transport (copy), Flag1 (ref), Version (ref), applySnapshotData (copy), Callback4 (ref), Flag (ref), setStatus (copy), callProtected (upval), Log (copy), isDisabledResponse (copy)
		local Id = NewId()
		
		if Status == "active" then
			local Count = 0
			
			local function attempt()
				-- upvalues: Count (ref), Id (copy), Ids (copy), p3 (copy), Status (upval), Delay (upval), attempt (copy), List2 (upval), Transport (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), Callback4 (upval), Callback (copy), Flag (upval), setStatus (upval), callProtected (upval), Log (upval), isDisabledResponse (upval)
				Count += 1
				local List = {
					{
						op = "claim",
						claimId = Id,
						ids = Ids,
						sendNow = if p3 then true else nil
					}
				}
				
				local function v189(p4)
					-- upvalues: Count (upval), Status (upval), Delay (upval), attempt (upval), List2 (upval), Transport (upval), Id (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), Callback4 (upval), Callback (upval), isDisabledResponse (upval)
					local Disabled = nil
					if p4.ok and p4.result ~= nil then
						if p4.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p4.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsDisabledResponse: boolean = isDisabledResponse(p4)
						Disabled = if IsDisabledResponse then "disabled" else "transport_error"
					end
					if Disabled == "transport_error" and Count < 3 and Status == "active" then
						Delay(1, attempt)
						
						return
					end
					if Disabled == "transport_error" or Disabled == "contended" then
						if Status == "active" then
							table.insert(List2, function(Callback)
								-- upvalues: Transport (upval), Id (upval), Flag1 (upval), Version (upval), applySnapshotData (upval)
								Transport.apply({ { op = "release", claimId = Id } }, function(p5)
									-- upvalues: Flag1 (upval), Version (upval), applySnapshotData (upval), Callback (copy)
									if p5.ok and p5.result ~= nil and p5.result.status == "ok" then
										local Snapshot = p5.result.snapshot
										
										if not (Snapshot == nil or typeof(Snapshot.version) ~= "number" or Flag1 and Snapshot.version <= Version) then
											local _ = applySnapshotData(Snapshot)
										end
									end
									Callback()
								end)
							end)
							Callback4()
						end
						Callback({ ok = false, outcome = Disabled, claimId = Id })
					else
						local Result = if p4.result == nil then nil else p4.result
						
						if Disabled == "ok" and Result ~= nil and Result.claim ~= nil then
							Callback({ ok = true, claim = Result.claim, claimId = Id })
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
				
				table.insert(List2, function(Callback)
					-- upvalues: Transport (upval), List (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v189 (copy), Log (upval)
					Transport.apply(List, function(p4)
						-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v189 (upval), Log (upval), isDisabledResponse (upval)
						if Flag then
							Callback()
							
							return
						end
						if p4.ok and p4.result ~= nil and p4.result.status ~= "contended" then
							local Snapshot = p4.result.snapshot
							
							if not (Snapshot == nil or typeof(Snapshot.version) ~= "number" or Flag1 and Snapshot.version <= Version) then
								local _ = applySnapshotData(Snapshot)
							end
						elseif isDisabledResponse(p4) then
							setStatus("disabled", `apply_{p4.errorCode}`)
						end
						local v9, v10 = callProtected(v189, p4)
						Callback()
						
						if not v9 then
							Log("[ServerQueue] direct_callback_threw")
							error(v10, 0)
						end
					end)
				end)
				Callback4()
			end
			
			attempt()
		else
			Callback({ ok = false, outcome = "disabled", claimId = Id })
		end
	end
	
	local function release(ClaimId, Callback: (any) -> ())
		-- upvalues: Status (ref), List2 (copy), Transport (copy), Flag (ref), Flag1 (ref), Version (ref), applySnapshotData (copy), setStatus (copy), callProtected (upval), Log (copy), Callback4 (ref), isDisabledResponse (copy)
		if Status == "active" then
			local List = { { op = "release", claimId = ClaimId } }
			
			local function v198(p3)
				-- upvalues: Callback (copy), isDisabledResponse (upval)
				if Callback ~= nil then
					local Disabled = nil
					if p3.ok and p3.result ~= nil then
						if p3.result.status == "contended" then
							Disabled = "contended"
						else
							local Result = p3.result.results[1]
							Disabled = if Result == nil then "ok" else Result.outcome
						end
					else
						local IsDisabledResponse: boolean = isDisabledResponse(p3)
						Disabled = if IsDisabledResponse then "disabled" else "transport_error"
					end
					Callback(Disabled)
				end
			end
			
			table.insert(List2, function(Callback)
				-- upvalues: Transport (upval), List (copy), Flag (upval), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v198 (copy), Log (upval)
				Transport.apply(List, function(p3)
					-- upvalues: Flag (upval), Callback (copy), Flag1 (upval), Version (upval), applySnapshotData (upval), setStatus (upval), callProtected (upval), v198 (upval), Log (upval), isDisabledResponse (upval)
					if Flag then
						Callback()
						
						return
					end
					if p3.ok and p3.result ~= nil and p3.result.status ~= "contended" then
						local Snapshot = p3.result.snapshot
						
						if not (Snapshot == nil or typeof(Snapshot.version) ~= "number" or Flag1 and Snapshot.version <= Version) then
							local _ = applySnapshotData(Snapshot)
						end
					elseif isDisabledResponse(p3) then
						setStatus("disabled", `apply_{p3.errorCode}`)
					end
					local v9, v10 = callProtected(v198, p3)
					Callback()
					
					if not v9 then
						Log("[ServerQueue] direct_callback_threw")
						error(v10, 0)
					end
				end)
			end)
			Callback4()
		elseif Callback ~= nil then
			Callback("disabled")
		end
	end
	
	local function retryNow(Reason)
		-- upvalues: Flag (ref), Status (ref), Count2 (ref), Callback3 (ref), Flag3 (ref), Flag4 (ref), v2 (ref), Flag1 (ref), Version (ref), Transport (copy), Count (ref), v1 (ref), Now (copy), applySnapshotData (copy), snapshotFromGet (copy), Log (copy), Callback2 (ref), Delay (copy), refresh (copy), Count3 (ref), Signal2 (copy), v3 (ref), Callback (ref), emit (copy), setStatus (copy), Callback4 (ref), clearRetry (copy)
		if Flag or Status == "disabled" then return end
		if Status == "unavailable" then
			Status = "active"
		end
		Count2 = 0
		clearRetry()
		if not Flag and Status == "active" then
			if Flag3 then
				Flag4 = true
				v2 = Reason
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
							local v9 = Now()
							
							if v1 == nil then
								v1 = v9
							end
							if (v9 - v1) / 1000 >= 6 then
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
							local v10 = snapshotFromGet(Result)
							Changed = applySnapshot(v10)
						end
						if Changed then
							Count3 = 0
						else
							Count3 += 1
						end
						notify()
						emit({ kind = "synced", reason = Reason, changed = Changed })
					elseif isDisabledResponse(p3) then
						v1 = nil
						setStatus("disabled", `get_{p3.errorCode}`)
						notify()
					elseif p3.errorCode == -32002 or p3.errorCode == -32005 then
						v1 = nil
						local Text: string = `get_{p3.errorCode}`
						
						if Status ~= "unavailable" then
							Status = "unavailable"
							Log(`[ServerQueue] status=unavailable reason={Text}`)
							emit({ kind = "unavailable", reason = Text })
						end
						notify()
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
		Callback4()
	end
	
	if Persistence ~= nil then
		local Success, Result = pcall(Persistence.load)
		
		if Success and typeof(Result) == "table" then
			local ScaledItemTtlSeconds = Config.itemTtlSeconds * 1000
			local NowResult = Now()
			
			for _, Value in Result do
				if NowResult - Value.addedAtMs <= ScaledItemTtlSeconds then
					table.insert(List1, Value)
				end
			end
			if #List1 ~= #Result and Persistence ~= nil and not pcall(Persistence.save, List1) then
				Log("[ServerQueue] outbox_save_failed")
			end
		end
	end
	Signal2(v3())
	
	return {
		getState = Signal,
		subscribeEvents = function(p3)
			-- upvalues: Count1 (ref), T2 (ref)
			Count1 += 1
			local Count: number = Count1
			T2[Count] = p3
			
			return function()
				-- upvalues: T2 (upval), Count (copy)
				T2[Count] = nil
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
			-- upvalues: Flags (ref), Callback (ref), Callback4 (ref)
			Flags = Value
			Callback()
			Callback4()
		end,
		getServerNow = function()
			-- upvalues: Now (copy), ServerTimeDelta (ref)
			return Now() + ServerTimeDelta
		end,
		wasEnqueuedHere = function(p3): boolean
			-- upvalues: T1 (copy)
			return T1[p3] == true
		end,
		getClientCopy = function(p3)
			-- upvalues: ClientCopies (copy)
			return ClientCopies[p3]
		end,
		destroy = function()
			-- upvalues: Flag (ref), Callback3 (ref), Callback2 (ref), Callback1 (ref), T2 (ref), clearRetry (copy)
			Flag = true
			clearRetry()
			if Callback2 ~= nil then
				Callback2()
				Callback2 = nil
			end
			if Callback1 ~= nil then
				Callback1()
				Callback1 = nil
			end
			T2 = {}
		end
	}
end