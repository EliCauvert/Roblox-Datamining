-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local LuaAppSduiGameDwellSendSettleMs = game:DefineFastInt("LuaAppSduiGameDwellSendSettleMs", 250)

return function()
	-- upvalues: LuaAppSduiGameDwellSendSettleMs (copy)
	local T = {}
	local Index = 1
	local Index1 = 0
	local DelayedThread = nil
	local ClockTime = nil
	local LargestRatio = math.max(0, LuaAppSduiGameDwellSendSettleMs) / 1000
	
	local function hasQueuedBatches(): boolean
		-- upvalues: Index (ref), Index1 (ref)
		return Index <= Index1
	end
	
	local function dequeueNextBatch() --[[ Line: 25 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T (copy), Index (ref), Index1 (ref)
		local Entry = T[Index]
		T[Index] = nil
		Index += 1
		
		if not (Index <= Index1) then
			Index = 1
			Index1 = 0
		end
		return Entry
	end
	
	local function getRemainingSettleSeconds(): number --[[ Line: 36 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: ClockTime (ref), LargestRatio (copy)
		return if ClockTime == nil or LargestRatio <= 0 then 0 else math.max(0, LargestRatio - (os.clock() - ClockTime))
	end
	
	local v1 = nil
	
	local function scheduleNextDrain()
		-- upvalues: DelayedThread (ref), Index (ref), Index1 (ref), ClockTime (ref), LargestRatio (copy), v1 (ref), getRemainingSettleSeconds (copy)
		if DelayedThread == nil and Index <= Index1 then
			DelayedThread = task.delay(math.max(1 / 60, getRemainingSettleSeconds()), v1)
		end
	end
	
	v1 = function()
		-- upvalues: DelayedThread (ref), Index (ref), Index1 (ref), ClockTime (ref), LargestRatio (copy), v1 (ref), T (copy), dequeueNextBatch (copy), getRemainingSettleSeconds (copy)
		DelayedThread = nil
		
		if Index <= Index1 then
			local RemainingSettleSeconds: number = getRemainingSettleSeconds()
			
			if RemainingSettleSeconds > 0 then
				DelayedThread = task.delay(RemainingSettleSeconds, v1)
				
				return
			end
			dequeueNextBatch()()
			
			if DelayedThread == nil then
				if Index <= Index1 then
					DelayedThread = task.delay(math.max(1 / 60, getRemainingSettleSeconds()), v1)
				else
					return
				end
			end
		end
	end
	
	return {
		enqueue = function(p1)
			-- upvalues: Index1 (ref), T (copy), DelayedThread (ref), Index (ref), ClockTime (ref), LargestRatio (copy), v1 (ref), getRemainingSettleSeconds (copy)
			Index1 += 1
			T[Index1] = p1
			
			if DelayedThread == nil then
				if Index <= Index1 then
					DelayedThread = task.delay(math.max(1 / 60, getRemainingSettleSeconds()), v1)
				else
					return
				end
			end
		end,
		recordScrollActivity = function()
			-- upvalues: ClockTime (ref)
			ClockTime = os.clock()
		end,
		flushAll = function()
			-- upvalues: DelayedThread (ref), Index (ref), Index1 (ref), T (copy), dequeueNextBatch (copy)
			if DelayedThread ~= nil then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
			while Index <= Index1 do
				dequeueNextBatch()()
			end
		end
	}
end