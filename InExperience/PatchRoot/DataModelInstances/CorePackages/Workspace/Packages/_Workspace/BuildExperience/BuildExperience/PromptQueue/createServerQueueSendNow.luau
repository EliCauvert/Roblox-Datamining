-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

local _ = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)
local _ = require(script.Parent.PromptQueueSenderTypes)
local ServerQueueItemsModule = require(script.Parent.serverQueueItems)
local Config = {
	not_idle = 2,
	turn_starting = 1.5,
	state_unknown = 3,
	busy = 3,
	claim_submitting = 3,
	cohort_unavailable = 3
}
local Set = { disabled = true, product = true }
local Set1 = {
	busy = true,
	paused = true,
	already_sent = true,
	not_found = true,
	claim_not_found = true
}
local Flags = { busy = true }

local function defaultDelay(Delay, p1)
	local DelayedThread = task.delay(Delay, p1)
	
	return function()
		-- upvalues: DelayedThread (copy)
		pcall(task.cancel, DelayedThread)
	end
end

return function(p1)
	-- upvalues: defaultDelay (copy), ServerQueueItemsModule (copy), Set (copy), Config (copy), Set1 (copy), Flags (copy)
	local Store = p1.store
	local Log = p1.log or function(_) end
	local Delay = p1.delay or defaultDelay
	
	local function emit(p2, p3) --[[ Line: 88 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: p1 (copy)
		if p1.emit ~= nil then
			p1.emit(p2, p3)
		end
	end
	
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	local Callback1 = nil
	local T = {}
	local Callback = nil
	
	local function settle()
		-- upvalues: Flag1 (ref), Flag2 (ref)
		Flag1 = false
		Flag2 = false
	end
	
	local function retryLater(p2, p3: number, p4)
		-- upvalues: Flag (ref), Flag1 (ref), Flag2 (ref), Log (copy), p1 (copy), Store (copy), Callback1 (ref), Delay (copy), Callback (ref), emit (copy)
		if Flag then
			Flag1 = false
			Flag2 = false
			
			return
		end
		if p3 >= 5 then
			Log(`[ServerQueue] send_now_gave_up attempts={p3}`)
			local Data = { attempts = tostring(p3) }
			emit("QUEUE_SEND_NOW_GAVE_UP", Data)
			Store.refresh("send_now_gave_up")
			Flag1 = false
			Flag2 = false
		else
			Callback1 = Delay(p4, function()
				-- upvalues: Callback1 (upval), Flag (upval), Flag1 (upval), Flag2 (upval), Callback (upval), p2 (copy), p3 (copy)
				Callback1 = nil
				
				if Flag then
					Flag1 = false
					Flag2 = false
				else
					Callback(p2, p3 + 1)
				end
			end)
		end
	end
	
	local function sendClaim(p2, p3, p4)
		-- upvalues: T (copy), Log (copy), Flag1 (ref), Flag2 (ref), Store (copy), ServerQueueItemsModule (upval), Flag (ref), p1 (copy), Set (upval), retryLater (copy), Config (upval), emit (copy)
		local Claim = p2.claim
		local ClaimId = Claim.claimId
		
		if T[ClaimId] then
			Log(`[ServerQueue] claim_already_sent claim={ClaimId}`)
			Flag1 = false
			Flag2 = false
			
			return
		end
		if #Claim.items ~= 1 then
			Log(`[ServerQueue] claim_released claim={ClaimId} reason=unexpected_items count={#Claim.items}`)
			Store.release(ClaimId)
			Flag1 = false
			Flag2 = false
			
			return
		end
		local QueueItem = ServerQueueItemsModule.toQueueItem(Claim.items[1], Claim.items[1].addedAt)
		local Flag3 = false
		local Flag4 = false
		local Data = {
			text = QueueItem.text,
			images = if QueueItem.images == nil or #QueueItem.images <= 0 then nil else QueueItem.images,
			resourceAttachments = if QueueItem.resourceAttachments == nil or #QueueItem.resourceAttachments <= 0 then nil else QueueItem.resourceAttachments,
			queueClaim = { claimId = ClaimId },
			onReceived = function(p5)
				-- upvalues: Flag3 (ref), Flag (upval), Log (upval), ClaimId (copy), Store (upval), QueueItem (copy), p1 (upval), Flag2 (upval), Flag1 (upval), emit (upval)
				if Flag3 or Flag then return end
				Flag3 = true
				Log(`[ServerQueue] sent claim={ClaimId} turn={p5 or "unknown"}`)
				local Data = {
					mode = "send_now",
					queuedHere = tostring(Store.wasEnqueuedHere(QueueItem.id))
				}
				
				if QueueItem.createdAtMs > 0 then
					Data.dwellMs = tostring((math.max(0, Store.getServerNow() - QueueItem.createdAtMs)))
				end
				emit("QUEUE_SENT", Data)
				if Flag2 then
					Store.resume()
				end
				Store.refresh("own_send")
				Flag1 = false
				Flag2 = false
			end,
			onFinished = function(p5, Text: string)
				-- upvalues: Flag4 (ref), Flag (upval), Flag1 (upval), Flag2 (upval), Flag3 (ref), Log (upval), ClaimId (copy), Store (upval), p1 (upval), Set (upval), retryLater (upval), p3 (copy), p4 (copy), Config (upval), emit (upval)
				if Flag4 then return end
				Flag4 = true
				
				if Flag then
					Flag1 = false
					Flag2 = false
					
					return
				end
				if Text == nil and p5 == nil and not Flag3 then
					Text = "not_started"
				end
				Log(`[ServerQueue] finished claim={ClaimId} reason={Text or "none"}`)
				
				if Text == nil then
					Store.refresh("own_turn_end")
					Flag1 = false
					Flag2 = false
					
					return
				end
				if string.sub(Text, 1, 9) == "conflict_" then
					local Segment = string.sub(Text, 10)
					local Data = { reason = Segment }
					emit("QUEUE_CLAIM_CONFLICT", Data)
					Store.refresh("conflict")
					
					if Set[Segment] == true then
						if p1.onQueueOff ~= nil then
							p1.onQueueOff(Segment)
						end
						Flag1 = false
						Flag2 = false
					elseif Segment == "claim_not_found" or Segment == "queue_nonempty" then
						Flag1 = false
						Flag2 = false
					else
						retryLater(p3, p4, Config[Segment] or 3)
					end
				elseif string.sub(Text, 1, 4) == "rpc_" then
					Store.refresh("rejected")
					Flag1 = false
					Flag2 = false
				else
					if Text == "ambiguous" then
						Store.refresh("ambiguous")
						Flag1 = false
						Flag2 = false
						
						return
					end
					if Text == "denied" then
						Store.release(ClaimId)
						Store.refresh("denied")
						Flag1 = false
						Flag2 = false
					else
						Store.release(ClaimId)
						Store.refresh("not_started")
						Flag1 = false
						Flag2 = false
					end
				end
			end
		}
		local Sender = p1.getSender()
		
		if Sender == nil then
			Log(`[ServerQueue] claim_released claim={ClaimId} reason=unmounted`)
			Store.release(ClaimId)
			Flag1 = false
			Flag2 = false
			
			return
		end
		T[ClaimId] = true
		local Success, Result, Result3 = pcall(Sender.send, Data)
		
		if not Success or not Result then
			Log(`[ServerQueue] send_refused claim={ClaimId} reason={if Success then Result3 or "refused" else "send_error"}`)
			T[ClaimId] = nil
			Store.release(ClaimId)
			retryLater(p3, p4, 1)
		end
	end
	
	local function handleClaim(p5, p6, p7)
		-- upvalues: Flag (ref), Store (copy), Flag1 (ref), Flag2 (ref), Log (copy), Set1 (upval), p1 (copy), Flags (upval), retryLater (copy), sendClaim (copy), emit (copy)
		if Flag then
			if p5.ok then
				Store.release(p5.claimId)
			end
			Flag1 = false
			Flag2 = false
		else
			if p5.ok then
				sendClaim(p5, p6, p7)
				
				return
			end
			local Outcome = p5.outcome or "unknown"
			Log(`[ServerQueue] claim_refused outcome={Outcome}`)
			
			if Set1[Outcome] then
				local Data = { reason = Outcome }
				emit("QUEUE_CLAIM_CONFLICT", Data)
				Store.refresh("claim_" .. Outcome)
			end
			if Flags[Outcome] then
				retryLater(p6, p7, 3)
			else
				Flag1 = false
				Flag2 = false
			end
		end
	end
	
	Callback = function(Id, p5)
		-- upvalues: Store (copy), Flag1 (ref), Flag2 (ref), handleClaim (copy)
		if Store.getState(false).status == "active" then
			Store.claim({ Id }, true, function(p6)
				-- upvalues: handleClaim (upval), Id (copy), p5 (copy)
				handleClaim(p6, Id, p5)
			end)
		else
			Flag1 = false
			Flag2 = false
		end
	end
	
	return {
		send = function(Id, Enabled): boolean
			-- upvalues: Flag (ref), Flag1 (ref), Store (copy), Flag2 (ref), Callback (ref)
			if Flag or Flag1 then
				return false
			end
			local State = Store.getState(false)
			
			if State.status ~= "active" then
				return false
			end
			local Flag3 = false
			
			for _, Item in State.items do
				if Item.id == Id and not Item.isPending then
					Flag3 = true
				end
			end
			if Flag3 then
				Flag1 = true
				Flag2 = Enabled == true
				Callback(Id, 1)
				
				return true
			else
				return false
			end
		end,
		isInFlight = function()
			-- upvalues: Flag1 (ref)
			return Flag1
		end,
		destroy = function()
			-- upvalues: Flag (ref), Callback1 (ref)
			Flag = true
			
			if Callback1 ~= nil then
				Callback1()
				Callback1 = nil
			end
		end
	}
end