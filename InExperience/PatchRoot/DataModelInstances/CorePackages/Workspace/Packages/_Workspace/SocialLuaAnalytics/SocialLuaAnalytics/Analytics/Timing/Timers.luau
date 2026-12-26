-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local HttpService = game:GetService("HttpService")
local SimpleTimerModule = require(script.Parent.SimpleTimer)
local LoggerModule = require(script.Parent.Parent.Logger)

return function(p1)
	-- upvalues: LoggerModule (copy), HttpService (copy), SimpleTimerModule (copy)
	local T = {}
	
	local function v4(Key) --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T (copy), LoggerModule (upval)
		if T[Key] then
			T[Key].clear()
			T[Key] = nil
		else
			LoggerModule:warning("(Clear) Timer with this key doesn't exist: " .. tostring(Key))
		end
	end
	
	local function _(p2, p3)
		-- upvalues: T (copy), LoggerModule (upval), v4 (copy)
		return if p3 then function()
			-- upvalues: p2 (copy), T (upval), LoggerModule (upval), p3 (copy), v4 (upval)
			v4(p2)
			p3()
		end else nil
	end
	
	local function v6(p2)
		-- upvalues: HttpService (upval), T (copy), SimpleTimerModule (upval), p1 (copy), LoggerModule (upval)
		local p3 = p2 or HttpService:GenerateGUID(false)
		
		if T[p3] then
			LoggerModule:warning("(Start) Timer with this key already exists: " .. tostring(p3))
			
			return p3
		end
		local Data = { timeoutThreshold = p1 and p1.timeoutThreshold or nil }
		local OnReachingThreshold = nil
		
		if p1 then
			local OnReachingThresholdFunction = p1.onReachingThreshold
			OnReachingThreshold = (if OnReachingThresholdFunction then function()
				-- upvalues: p3 (copy), T (upval), LoggerModule (upval), OnReachingThresholdFunction (copy)
				v4(p3)
				OnReachingThresholdFunction()
			end else nil) or nil
		else
			OnReachingThreshold = nil
		end
		Data.onReachingThreshold = OnReachingThreshold
		T[p3] = SimpleTimerModule(Data)
		
		return p3
	end
	
	return {
		start = function(p2, p3)
			-- upvalues: v6 (copy), T (copy)
			local v1 = v6(p2)
			T[v1].start(p3)
			
			return v1
		end,
		stop = function(Key)
			-- upvalues: T (copy), LoggerModule (upval)
			if not T[Key] then
				LoggerModule:warning("(Stop) Timer with this key doesn't exist: " .. tostring(Key))
				
				return -1
			end
			local StopResult = T[Key].stop()
			
			if T[Key] then
				T[Key].clear()
				T[Key] = nil
				
				return StopResult
			else
				LoggerModule:warning("(Clear) Timer with this key doesn't exist: " .. tostring(Key))
				
				return StopResult
			end
		end,
		getTime = function(p2)
			-- upvalues: T (copy), LoggerModule (upval)
			if T[p2] then
				return T[p2].getTime()
			else
				LoggerModule:warning("(getTime) Timer with this key doesn't exist: " .. tostring(p2))
				
				return -1
			end
		end,
		getStartTimestamp = function(p2)
			-- upvalues: T (copy), LoggerModule (upval)
			if T[p2] then
				return T[p2].getStartTimestamp()
			else
				LoggerModule:warning("(startTimeStamp) Timer with this key doesn't exist: " .. tostring(p2))
				
				return nil
			end
		end
	}
end