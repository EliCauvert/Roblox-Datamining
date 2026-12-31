local _ = require(script:FindFirstAncestor("BuildUI").ChatHost)
local ChatConstantsModule = require(script.Parent.chatConstants)

return function(p1, Callback, p2)
	-- upvalues: ChatConstantsModule (copy)
	local P1 = p2 or {}
	local StallSeconds = P1.stallSeconds or ChatConstantsModule.PROMPT_STALL_SECONDS
	local Now = P1.now or os.clock
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local Flag = false
	local IsWaitingOnUser = false
	local Flag1 = false
	local DelayedThread = nil
	
	local function _()
		-- upvalues: DelayedThread (ref)
		if DelayedThread ~= nil then
			task.cancel(DelayedThread)
			DelayedThread = nil
		end
	end
	
	local _ = function(p3): number
		-- upvalues: Now (copy)
		return if p3 == nil then 0 else math.max(0, (math.round((Now() - p3) * 1000)))
	end
	
	local function getLifecycleParameters()
		-- upvalues: v1 (ref), Now (copy), v3 (ref), Flag (ref)
		local v4 = v1
		local config = {
			elapsedMs = tostring(if v4 == nil then 0 else math.max(0, (math.round((Now() - v4) * 1000)))),
			receivedResponse = tostring(v3 ~= nil),
			stalled = tostring(Flag)
		}
		
		if v3 ~= nil then
			config.firstResponseMs = tostring(v3)
		end
		return config
	end
	
	local function reportStall()
		-- upvalues: Flag (ref), p1 (copy), v3 (ref), Callback (copy), v2 (ref), Now (copy), StallSeconds (copy), getLifecycleParameters (copy)
		Flag = true
		
		if p1 ~= nil and p1.onPromptStalled ~= nil then
			local v4 = v2
			p1.onPromptStalled(Callback(), {
				stage = if v3 == nil then "first_response" else "mid_turn",
				idleMs = if v4 == nil then 0 else math.max(0, (math.round((Now() - v4) * 1000))),
				thresholdSeconds = StallSeconds,
				lifecycle = getLifecycleParameters()
			})
		end
	end
	
	local function scheduleStallCheck(Delay)
		-- upvalues: DelayedThread (ref), Flag1 (ref), IsWaitingOnUser (ref), v2 (ref), StallSeconds (copy), Now (copy), scheduleStallCheck (copy), reportStall (copy)
		DelayedThread = task.delay(Delay, function()
			-- upvalues: DelayedThread (upval), Flag1 (upval), IsWaitingOnUser (upval), v2 (upval), StallSeconds (upval), Now (upval), scheduleStallCheck (upval), reportStall (upval)
			DelayedThread = nil
			
			if Flag1 or IsWaitingOnUser or v2 == nil then return end
			local v4 = StallSeconds - (Now() - v2)
			
			if v4 > 0 then
				scheduleStallCheck(v4)
				
				return
			else
				reportStall()
			end
		end)
	end
	
	return {
		start = function()
			-- upvalues: v1 (ref), Flag1 (ref), Now (copy), v2 (ref), p1 (copy), Callback (copy), StallSeconds (copy), DelayedThread (ref), IsWaitingOnUser (ref), scheduleStallCheck (copy), reportStall (copy)
			if v1 ~= nil or Flag1 then return end
			v1 = Now()
			v2 = v1
			
			if p1 ~= nil and p1.onPromptStart ~= nil then
				p1.onPromptStart(Callback())
			end
			DelayedThread = task.delay(StallSeconds, function()
				-- upvalues: DelayedThread (upval), Flag1 (upval), IsWaitingOnUser (upval), v2 (upval), StallSeconds (upval), Now (upval), scheduleStallCheck (upval), reportStall (upval)
				DelayedThread = nil
				
				if Flag1 or IsWaitingOnUser or v2 == nil then return end
				local v4 = StallSeconds - (Now() - v2)
				
				if v4 > 0 then
					scheduleStallCheck(v4)
					
					return
				else
					reportStall()
				end
			end)
		end,
		markActivity = function(p3)
			-- upvalues: v1 (ref), Flag1 (ref), v2 (ref), Now (copy), IsWaitingOnUser (ref), v3 (ref), p1 (copy), Flag (ref), DelayedThread (ref), StallSeconds (copy), scheduleStallCheck (copy), reportStall (copy)
			if v1 == nil or Flag1 then return end
			v2 = Now()
			IsWaitingOnUser = p3.isWaitingOnUser
			
			if p3.hasResponse and v3 == nil then
				local v4 = v1
				local Largest: number = if v4 == nil then 0 else math.max(0, (math.round((Now() - v4) * 1000)))
				v3 = Largest
				
				if p1 ~= nil and p1.onPromptFirstResponseLatency ~= nil then
					p1.onPromptFirstResponseLatency(Largest, Flag)
				end
			end
			if IsWaitingOnUser then
				if DelayedThread ~= nil then
					task.cancel(DelayedThread)
					DelayedThread = nil
					
					return
				end
			elseif DelayedThread == nil then
				DelayedThread = task.delay(StallSeconds, function()
					-- upvalues: DelayedThread (upval), Flag1 (upval), IsWaitingOnUser (upval), v2 (upval), StallSeconds (upval), Now (upval), scheduleStallCheck (upval), reportStall (upval)
					DelayedThread = nil
					
					if Flag1 or IsWaitingOnUser or v2 == nil then return end
					local v5 = StallSeconds - (Now() - v2)
					
					if v5 > 0 then
						scheduleStallCheck(v5)
						
						return
					else
						reportStall()
					end
				end)
			end
		end,
		reportUserStop = function()
			-- upvalues: v1 (ref), Flag1 (ref), p1 (copy), Callback (copy), getLifecycleParameters (copy), DelayedThread (ref)
			if v1 == nil or Flag1 then return end
			if p1 ~= nil and p1.onPromptStopped ~= nil then
				p1.onPromptStopped(Callback(), false, (getLifecycleParameters()))
			end
			Flag1 = true
			
			if DelayedThread ~= nil then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
		end,
		finish = function()
			-- upvalues: Flag1 (ref), DelayedThread (ref)
			Flag1 = true
			
			if DelayedThread ~= nil then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
		end,
		getLifecycleParameters = getLifecycleParameters
	}
end