local _ = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)
local _ = require(script.Parent.PromptQueueSenderTypes)
local ServerQueueItemsModule = require(script.Parent.serverQueueItems)
local config = {
	not_idle = 2,
	turn_starting = 1.5,
	state_unknown = 3,
	busy = 3,
	claim_submitting = 3,
	cohort_unavailable = 3
}
local config1 = { disabled = true, product = true }
local config2 = {
	busy = true,
	paused = true,
	already_sent = true,
	not_found = true,
	claim_not_found = true
}
local config3 = { busy = true }

local function defaultDelay(Delay, p1)
	local DelayedThread = task.delay(Delay, p1)
	
	return function()
		-- upvalues: DelayedThread (copy)
		pcall(task.cancel, DelayedThread)
	end
end

return function(p1)
	-- upvalues: defaultDelay (copy), ServerQueueItemsModule (copy), config1 (copy), config (copy), config2 (copy), config3 (copy)
	local Store = p1.store
	local Log = p1.log or function(_) end
	local Delay = p1.delay or defaultDelay
	
	local function _(p2, p3)
		-- upvalues: p1 (copy)
		if p1.emit ~= nil then
			p1.emit(p2, p3)
		end
	end
	
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	local Callback1 = nil
	local t = {}
	local Callback = nil
	
	local _ = function()
		-- upvalues: Flag1 (ref), Flag2 (ref)
		Flag1 = false
		Flag2 = false
	end
	
	local function retryLater(p2, p3: number, p4)
		-- upvalues: Flag (ref), Flag1 (ref), Flag2 (ref), Log (copy), p1 (copy), Store (copy), Callback1 (ref), Delay (copy), Callback (ref)
		if Flag then
			Flag1 = false
			Flag2 = false
			
			return
		end
		if p3 < 5 then
			Callback1 = Delay(p4, function()
				-- upvalues: Callback1 (upval), Flag (upval), Flag1 (upval), Flag2 (upval), Callback (upval), p2 (copy), p3 (copy)
				Callback1 = nil
				
				if Flag then
					Flag1 = false
					Flag2 = false
					
					return
				else
					Callback(p2, p3 + 1)
				end
			end)
			
			return
		end
		Log(`[ServerQueue] send_now_gave_up attempts={p3}`)
		local config = { attempts = tostring(p3) }
		
		if p1.emit ~= nil then
			p1.emit("QUEUE_SEND_NOW_GAVE_UP", config)
		end
		Store.refresh("send_now_gave_up")
		Flag1 = false
		Flag2 = false
	end
	
	local function sendClaim(p2, p3, p4)
		-- upvalues: t (copy), Log (copy), Flag1 (ref), Flag2 (ref), Store (copy), ServerQueueItemsModule (upval), Flag (ref), p1 (copy), config1 (upval), retryLater (copy), config (upval)
		local Claim = p2.claim
		local ClaimId = Claim.claimId
		
		if t[ClaimId] then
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
		local config2 = {
			text = QueueItem.text,
			images = if QueueItem.images == nil or #QueueItem.images <= 0 then nil else QueueItem.images,
			resourceAttachments = if QueueItem.resourceAttachments == nil or #QueueItem.resourceAttachments <= 0 then nil else QueueItem.resourceAttachments,
			queueClaim = { claimId = ClaimId },
			onReceived = function(p5)
				-- upvalues: Flag3 (ref), Flag (upval), Log (upval), ClaimId (copy), Store (upval), QueueItem (copy), p1 (upval), Flag2 (upval), Flag1 (upval)
				if Flag3 or Flag then return end
				Flag3 = true
				Log(`[ServerQueue] sent claim={ClaimId} turn={p5 or "unknown"}`)
				local config = {
					mode = "send_now",
					queuedHere = tostring(Store.wasEnqueuedHere(QueueItem.id))
				}
				
				if QueueItem.createdAtMs > 0 then
					config.dwellMs = tostring((math.max(0, Store.getServerNow() - QueueItem.createdAtMs)))
				end
				if p1.emit ~= nil then
					p1.emit("QUEUE_SENT", config)
				end
				if Flag2 then
					Store.resume()
				end
				Store.refresh("own_send")
				Flag1 = false
				Flag2 = false
			end,
			onFinished = function(p5, Text: string)
				-- upvalues: Flag4 (ref), Flag (upval), Flag1 (upval), Flag2 (upval), Flag3 (ref), Log (upval), ClaimId (copy), Store (upval), p1 (upval), config1 (upval), retryLater (upval), p3 (copy), p4 (copy), config (upval)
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
					local config2 = { reason = Segment }
					
					if p1.emit ~= nil then
						p1.emit("QUEUE_CLAIM_CONFLICT", config2)
					end
					Store.refresh("conflict")
					
					if config1[Segment] == true then
						if p1.onQueueOff ~= nil then
							p1.onQueueOff(Segment)
						end
						Flag1 = false
						Flag2 = false
						
						return
					elseif Segment == "claim_not_found" or Segment == "queue_nonempty" then
						Flag1 = false
						Flag2 = false
						
						return
					else
						retryLater(p3, p4, config[Segment] or 3)
						
						return
					end
				elseif string.sub(Text, 1, 4) == "rpc_" then
					Store.refresh("rejected")
					Flag1 = false
					Flag2 = false
					
					return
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
						
						return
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
		t[ClaimId] = true
		local Success, Result, Result3 = pcall(Sender.send, config2)
		
		if not Success or not Result then
			Log(`[ServerQueue] send_refused claim={ClaimId} reason={if Success then Result3 or "refused" else "send_error"}`)
			t[ClaimId] = nil
			Store.release(ClaimId)
			retryLater(p3, p4, 1)
		end
	end
	
	local function handleClaim(p5, p6, p7)
		-- upvalues: Flag (ref), Store (copy), Flag1 (ref), Flag2 (ref), Log (copy), config2 (upval), p1 (copy), config3 (upval), retryLater (copy), sendClaim (copy)
		if Flag then
			if p5.ok then
				Store.release(p5.claimId)
			end
			Flag1 = false
			Flag2 = false
			
			return
		else
			if p5.ok then
				sendClaim(p5, p6, p7)
				
				return
			end
			local Outcome = p5.outcome or "unknown"
			Log(`[ServerQueue] claim_refused outcome={Outcome}`)
			
			if config2[Outcome] then
				local config = { reason = Outcome }
				
				if p1.emit ~= nil then
					p1.emit("QUEUE_CLAIM_CONFLICT", config)
				end
				Store.refresh("claim_" .. Outcome)
			end
			if config3[Outcome] then
				retryLater(p6, p7, 3)
				
				return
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
			
			return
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
			
			for _, item in State.items do
				if item.id == Id and not item.isPending then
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