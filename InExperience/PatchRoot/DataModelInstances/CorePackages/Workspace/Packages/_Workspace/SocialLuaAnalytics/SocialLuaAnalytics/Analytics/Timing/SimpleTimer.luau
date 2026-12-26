-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local LoggerModule = require(script.Parent.Parent.Logger)

local function v1(p1, p2) --[[ Line: 3 | Recovered 1 call inlined by the compiler ]]
	return (p1.UnixTimestampMillis - p2.UnixTimestampMillis) / 1000
end

return function(p1)
	-- upvalues: LoggerModule (copy), v1 (copy)
	local ClockTime = nil
	local ClockTime1 = nil
	local v1 = nil
	local DelayedThread = nil
	local TimeoutThreshold = p1 and p1.timeoutThreshold or nil
	local OnReachingThreshold = p1 and p1.onReachingThreshold or nil
	
	local function v8() --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: ClockTime (ref), ClockTime1 (ref)
		return if ClockTime and ClockTime1 then ClockTime1 - ClockTime else -1
	end
	
	local function v9() --[[ Line: 54 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DelayedThread (ref)
		if DelayedThread then
			task.cancel(DelayedThread)
		end
	end
	
	local function _()
		-- upvalues: TimeoutThreshold (copy), OnReachingThreshold (copy), DelayedThread (ref)
		if TimeoutThreshold and OnReachingThreshold then
			DelayedThread = task.delay(TimeoutThreshold, function()
				-- upvalues: DelayedThread (upval), OnReachingThreshold (copy)
				DelayedThread = nil
				OnReachingThreshold()
			end)
		end
	end
	
	return {
		start = function(p2)
			-- upvalues: ClockTime (ref), v1 (ref), TimeoutThreshold (copy), OnReachingThreshold (copy), DelayedThread (ref), LoggerModule (upval), v1 (upval)
			if ClockTime then
				LoggerModule:warning("Timer has been already started")
			else
				ClockTime = os.clock()
				v1 = p2 or DateTime.now()
				
				if p2 then
					ClockTime = v1(v1, DateTime.now())
				end
				if TimeoutThreshold then
					if OnReachingThreshold then
						DelayedThread = task.delay(TimeoutThreshold, function()
							-- upvalues: DelayedThread (upval), OnReachingThreshold (copy)
							DelayedThread = nil
							OnReachingThreshold()
						end)
						
						return
					end
				end
			end
		end,
		getStartTimestamp = function()
			-- upvalues: v1 (ref), LoggerModule (upval)
			if v1 then
				return v1
			else
				LoggerModule:warning("Timer has not been started yet")
				
				return nil
			end
		end,
		stop = function(): number
			-- upvalues: DelayedThread (ref), ClockTime (ref), ClockTime1 (ref), LoggerModule (upval), v9 (copy), v8 (copy)
			v9()
			if ClockTime and not ClockTime1 then
				ClockTime1 = os.clock()
			elseif ClockTime then
				LoggerModule:warning("Timer has been already stopped")
			else
				LoggerModule:warning("Timer has not been started yet")
			end
			return v8()
		end,
		clear = function()
			-- upvalues: ClockTime (ref), ClockTime1 (ref), DelayedThread (ref), v9 (copy)
			ClockTime = nil
			ClockTime1 = nil
			v9()
		end,
		getTime = function(): number
			-- upvalues: ClockTime (ref), ClockTime1 (ref), LoggerModule (upval)
			local ClockTime2: number? = nil
			
			if ClockTime and not ClockTime1 then
				ClockTime2 = os.clock()
			elseif ClockTime then
				LoggerModule:warning("Timer has been already stopped")
			else
				LoggerModule:warning("Timer has not been started yet")
			end
			return if ClockTime and ClockTime2 then ClockTime2 - ClockTime else -1
		end
	}
end