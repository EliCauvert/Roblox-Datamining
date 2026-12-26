-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.5ms ]]

return function(p1)
	local Parent = script.Parent.Parent
	local ReactGlobalsModule = require(Parent.ReactGlobals)
	local SharedModule = require(Parent.Shared)
	local DescribeError = SharedModule.describeError
	local ReactFeatureFlags = SharedModule.ReactFeatureFlags
	local SchedulerFeatureFlagsModule = require(script.Parent.SchedulerFeatureFlags)
	local EnableSchedulerDebugging = SchedulerFeatureFlagsModule.enableSchedulerDebugging
	local EnableProfiling = SchedulerFeatureFlagsModule.enableProfiling
	local p2 = p1 or require(script.Parent.SchedulerHostConfig)
	local RequestHostCallbackFunction = p2.requestHostCallback
	local RequestHostTimeoutFunction = p2.requestHostTimeout
	local CancelHostTimeoutFunction = p2.cancelHostTimeout
	local ShouldYieldToHost = p2.shouldYieldToHost
	local GetCurrentTimeFunction = p2.getCurrentTime
	local ForceFrameRate = p2.forceFrameRate
	local RequestPaint = p2.requestPaint
	local SetSchedulerFlags = p2.setSchedulerFlags
	local GetSchedulerFlags = p2.getSchedulerFlags
	local NoYieldModule = require(script.Parent.NoYield)
	local Callback2 = nil
	local Callback = nil
	local Callback1 = nil
	
	local function v15(p3, p4) --[[ Line: 51 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Callback (ref)
		local A = #p3 + 1
		p3[A] = p4
		Callback(p3, p4, A)
	end
	
	local function _(Entry)
		return Entry[1]
	end
	
	local _ = function(Entry)
		-- upvalues: Callback1 (ref)
		local Entry1 = Entry[1]
		
		if Entry1 == nil then
			return nil
		end
		local Entry2 = Entry[#Entry]
		Entry[#Entry] = nil
		
		if Entry2 ~= Entry1 then
			Entry[1] = Entry2
			Callback1(Entry, Entry2, 1)
		end
		return Entry1
	end
	
	Callback = function(p3, p4, Floored: number)
		-- upvalues: Callback2 (ref)
		while true do
			local Floored1 = math.floor(Floored / 2)
			local v1 = p3[Floored1]
			if v1 == nil or not (Callback2(v1, p4) > 0) then return end
			p3[Floored1] = p4
			p3[Floored] = v1
			Floored = Floored1
		end
	end
	
	Callback1 = function(p5, p6, Key: number)
		-- upvalues: Callback2 (ref)
		local CountP6 = #p5
		while Key < CountP6 do
			local ScaledKey = Key * 2
			local v2 = p5[ScaledKey]
			local NewScaledKey = ScaledKey + 1
			local v3 = p5[NewScaledKey]
			
			if v2 == nil or not (Callback2(v2, p6) < 0) then
				if v3 == nil or not (Callback2(v3, p6) < 0) then break end
				p5[Key] = v3
				p5[NewScaledKey] = p6
				Key = NewScaledKey
			elseif v3 == nil or not (Callback2(v3, v2) < 0) then
				p5[Key] = v2
				p5[ScaledKey] = p6
				Key = ScaledKey
			else
				p5[Key] = v3
				p5[NewScaledKey] = p6
				Key = NewScaledKey
			end
		end
	end
	
	Callback2 = function(p7, p8)
		local SortIndexDelta = p7.sortIndex - p8.sortIndex
		
		return if SortIndexDelta == 0 then p7.id - p8.id else SortIndexDelta
	end
	
	local SchedulerPrioritiesModule = require(script.Parent.SchedulerPriorities)
	local ImmediatePriority = SchedulerPrioritiesModule.ImmediatePriority
	local UserBlockingPriority = SchedulerPrioritiesModule.UserBlockingPriority
	local NormalPriority = SchedulerPrioritiesModule.NormalPriority
	local LowPriority = SchedulerPrioritiesModule.LowPriority
	local IdlePriority = SchedulerPrioritiesModule.IdlePriority
	local SchedulerProfilingModule = require(script.Parent.SchedulerProfiling)
	local MarkTaskRunFunction = SchedulerProfilingModule.markTaskRun
	local MarkTaskYieldFunction = SchedulerProfilingModule.markTaskYield
	local MarkTaskCompletedFunction = SchedulerProfilingModule.markTaskCompleted
	local MarkTaskCanceledFunction = SchedulerProfilingModule.markTaskCanceled
	local MarkTaskErroredFunction = SchedulerProfilingModule.markTaskErrored
	local MarkSchedulerSuspendedFunction = SchedulerProfilingModule.markSchedulerSuspended
	local MarkSchedulerUnsuspendedFunction = SchedulerProfilingModule.markSchedulerUnsuspended
	local MarkTaskStartFunction = SchedulerProfilingModule.markTaskStart
	local StopLoggingProfilingEvents = SchedulerProfilingModule.stopLoggingProfilingEvents
	local StartLoggingProfilingEvents = SchedulerProfilingModule.startLoggingProfilingEvents
	local T = {}
	local T1 = {}
	local Id = 1
	local Flag = false
	local v4 = nil
	local PriorityLevel = NormalPriority
	local Flag1 = false
	local Flag2 = false
	local Flag3 = false
	local _ = nil
	local v5 = nil
	local Callback3 = nil
	
	local function advanceTimers(p7)
		-- upvalues: T1 (copy), Callback1 (ref), T (copy), Callback (ref), EnableProfiling (copy), MarkTaskStartFunction (copy), v15 (copy)
		local Entry = T1[1]
		while Entry ~= nil do
			if Entry.callback == nil then
				local Entry1 = T1[1]
				
				if Entry1 ~= nil then
					local Entry2 = T1[#T1]
					T1[#T1] = nil
					
					if Entry2 ~= Entry1 then
						T1[1] = Entry2
						Callback1(T1, Entry2, 1)
					end
				end
			else
				if not (Entry.startTime <= p7) then break end
				local Entry3 = T1[1]
				
				if Entry3 ~= nil then
					local Entry4 = T1[#T1]
					T1[#T1] = nil
					
					if Entry4 ~= Entry3 then
						T1[1] = Entry4
						Callback1(T1, Entry4, 1)
					end
				end
				Entry.sortIndex = Entry.expirationTime
				v15(T, Entry)
				
				if EnableProfiling then
					MarkTaskStartFunction(Entry, p7)
					Entry.isQueued = true
				end
			end
			Entry = T1[1]
		end
	end
	
	local function v39(p8)
		-- upvalues: Flag3 (ref), advanceTimers (copy), Flag2 (ref), T (copy), RequestHostCallbackFunction (copy), v5 (ref), T1 (copy), RequestHostTimeoutFunction (copy), v39 (ref)
		Flag3 = false
		advanceTimers(p8)
		
		if not Flag2 then
			if T[1] ~= nil then
				Flag2 = true
				RequestHostCallbackFunction(v5)
				
				return
			end
			local Entry = T1[1]
			
			if Entry ~= nil then
				RequestHostTimeoutFunction(v39, Entry.startTime - p8)
			end
		end
	end
	
	v5 = function(p8, p9)
		-- upvalues: EnableProfiling (copy), MarkSchedulerUnsuspendedFunction (copy), Flag2 (ref), Flag3 (ref), CancelHostTimeoutFunction (copy), Flag1 (ref), PriorityLevel (ref), ReactGlobalsModule (copy), Callback3 (ref), DescribeError (copy), v4 (ref), GetCurrentTimeFunction (copy), MarkTaskErroredFunction (copy), MarkSchedulerSuspendedFunction (copy)
		if EnableProfiling then
			MarkSchedulerUnsuspendedFunction(p9)
		end
		Flag2 = false
		
		if Flag3 then
			Flag3 = false
			CancelHostTimeoutFunction()
		end
		Flag1 = true
		local PriorityLevel1 = PriorityLevel
		local Flag = nil
		local CallbackResult = nil
		
		if ReactGlobalsModule.__YOLO__ then
			Flag = true
			CallbackResult = Callback3(p8, p9)
		elseif EnableProfiling then
			Flag, CallbackResult = xpcall(Callback3, DescribeError, p8, p9)
			
			if not Flag and v4 ~= nil then
				MarkTaskErroredFunction(v4, (GetCurrentTimeFunction()))
				v4.isQueued = false
			end
		else
			Flag = true
			CallbackResult = Callback3(p8, p9)
		end
		v4 = nil
		PriorityLevel = PriorityLevel1
		Flag1 = false
		
		if EnableProfiling then
			MarkSchedulerSuspendedFunction((GetCurrentTimeFunction()))
		end
		if not Flag then
			error(CallbackResult)
		end
		return CallbackResult
	end
	
	Callback3 = function(p8, p9): boolean
		-- upvalues: ReactGlobalsModule (copy), ReactFeatureFlags (copy), advanceTimers (copy), v4 (ref), T (copy), EnableSchedulerDebugging (copy), Flag (ref), ShouldYieldToHost (copy), PriorityLevel (ref), MarkTaskRunFunction (copy), NoYieldModule (copy), GetCurrentTimeFunction (copy), MarkTaskYieldFunction (copy), EnableProfiling (copy), MarkTaskCompletedFunction (copy), Callback1 (ref), T1 (copy), RequestHostTimeoutFunction (copy), v39 (ref)
		local CatchYieldingInDEV = ReactGlobalsModule.__DEV__ and ReactFeatureFlags.catchYieldingInDEV
		local v6 = p9
		advanceTimers(v6)
		v4 = T[1]
		while not (v4 == nil or EnableSchedulerDebugging and Flag or v6 < v4.expirationTime and (not p8 or ShouldYieldToHost())) do
			local CallbackFunction = v4.callback
			
			if typeof(CallbackFunction) == "function" then
				v4.callback = nil
				PriorityLevel = v4.priorityLevel
				local IsExpirationTimeBelow = v4.expirationTime <= v6
				MarkTaskRunFunction(v4, v6)
				local NoYieldModuleResult = if CatchYieldingInDEV then NoYieldModule(CallbackFunction, IsExpirationTimeBelow) else CallbackFunction(IsExpirationTimeBelow)
				v6 = GetCurrentTimeFunction()
				
				if typeof(NoYieldModuleResult) == "function" then
					v4.callback = NoYieldModuleResult
					MarkTaskYieldFunction(v4, v6)
				else
					if EnableProfiling then
						MarkTaskCompletedFunction(v4, v6)
						v4.isQueued = false
					end
					if v4 == T[1] then
						local Entry1 = T[1]
						
						if Entry1 ~= nil then
							local Entry2 = T[#T]
							T[#T] = nil
							
							if Entry2 ~= Entry1 then
								T[1] = Entry2
								Callback1(T, Entry2, 1)
							end
						end
					end
				end
				advanceTimers(v6)
			else
				local Entry = T[1]
				
				if Entry ~= nil then
					local Entry3 = T[#T]
					T[#T] = nil
					
					if Entry3 ~= Entry then
						T[1] = Entry3
						Callback1(T, Entry3, 1)
					end
				end
			end
			v4 = T[1]
		end
		if v4 ~= nil then
			return true
		end
		local Entry = T1[1]
		
		if Entry ~= nil then
			RequestHostTimeoutFunction(v39, Entry.startTime - v6)
		end
		return false
	end
	
	return {
		unstable_ImmediatePriority = ImmediatePriority,
		unstable_UserBlockingPriority = UserBlockingPriority,
		unstable_NormalPriority = NormalPriority,
		unstable_IdlePriority = IdlePriority,
		unstable_LowPriority = LowPriority,
		unstable_runWithPriority = function(NormalPriority1, Callback)
			-- upvalues: ImmediatePriority (copy), UserBlockingPriority (copy), NormalPriority (copy), LowPriority (copy), IdlePriority (copy), PriorityLevel (ref), ReactGlobalsModule (copy), DescribeError (copy)
			if NormalPriority1 ~= ImmediatePriority and NormalPriority1 ~= UserBlockingPriority and NormalPriority1 ~= NormalPriority and NormalPriority1 ~= LowPriority and NormalPriority1 ~= IdlePriority then
				NormalPriority1 = NormalPriority
			end
			local PriorityLevel1 = PriorityLevel
			PriorityLevel = NormalPriority1
			local Success = nil
			local Result = nil
			
			if ReactGlobalsModule.__YOLO__ then
				Success = true
				Result = Callback()
			else
				Success, Result = xpcall(Callback, DescribeError)
			end
			PriorityLevel = PriorityLevel1
			
			if not Success then
				error(Result)
			end
			return Result
		end,
		unstable_next = function(Callback)
			-- upvalues: PriorityLevel (ref), ImmediatePriority (copy), UserBlockingPriority (copy), NormalPriority (copy), ReactGlobalsModule (copy), DescribeError (copy)
			local PriorityLevel1 = PriorityLevel
			PriorityLevel = if PriorityLevel == ImmediatePriority or PriorityLevel == UserBlockingPriority or PriorityLevel == NormalPriority then NormalPriority else PriorityLevel
			local Success = nil
			local Result = nil
			
			if ReactGlobalsModule.__YOLO__ then
				Success = true
				Result = Callback()
			else
				Success, Result = xpcall(Callback, DescribeError)
			end
			PriorityLevel = PriorityLevel1
			
			if not Success then
				error(Result)
			end
			return Result
		end,
		unstable_scheduleCallback = function(PriorityLevel, Callback1, p10)
			-- upvalues: GetCurrentTimeFunction (copy), ImmediatePriority (copy), UserBlockingPriority (copy), IdlePriority (copy), LowPriority (copy), Id (ref), EnableProfiling (copy), T1 (copy), Callback (ref), T (copy), Flag3 (ref), CancelHostTimeoutFunction (copy), RequestHostTimeoutFunction (copy), v39 (ref), MarkTaskStartFunction (copy), Flag2 (ref), Flag1 (ref), RequestHostCallbackFunction (copy), v5 (ref), v15 (copy)
			local CurrentTime: number = GetCurrentTimeFunction()
			local NewCurrentTime = nil
			
			if typeof(p10) == "table" then
				local Delay: number = p10.delay
				NewCurrentTime = if typeof(Delay) == "number" and Delay > 0 then CurrentTime + Delay else CurrentTime
			else
				NewCurrentTime = CurrentTime
			end
			local NewNewCurrentTime = NewCurrentTime + (if PriorityLevel == ImmediatePriority then -1 elseif PriorityLevel == UserBlockingPriority then 250 elseif PriorityLevel == IdlePriority then 1073741823 elseif PriorityLevel == LowPriority then 10000 else 5000)
			local Data = {
				sortIndex = -1,
				id = Id,
				callback = Callback1,
				priorityLevel = PriorityLevel,
				startTime = NewCurrentTime,
				expirationTime = NewNewCurrentTime
			}
			Id += 1
			
			if EnableProfiling then
				Data.isQueued = false
			end
			if CurrentTime < NewCurrentTime then
				Data.sortIndex = NewCurrentTime
				v15(T1, Data)
				
				if #T == 0 and Data == T1[1] then
					if Flag3 then
						CancelHostTimeoutFunction()
					else
						Flag3 = true
					end
					RequestHostTimeoutFunction(v39, NewCurrentTime - CurrentTime)
					
					return Data
				end
			else
				Data.sortIndex = NewNewCurrentTime
				v15(T, Data)
				
				if EnableProfiling then
					MarkTaskStartFunction(Data, CurrentTime)
					Data.isQueued = true
				end
				if not Flag2 and not Flag1 then
					Flag2 = true
					RequestHostCallbackFunction(v5)
				end
			end
			return Data
		end,
		unstable_cancelCallback = function(p10)
			-- upvalues: EnableProfiling (copy), GetCurrentTimeFunction (copy), MarkTaskCanceledFunction (copy)
			if EnableProfiling and p10.isQueued then
				MarkTaskCanceledFunction(p10, (GetCurrentTimeFunction()))
				p10.isQueued = false
			end
			p10.callback = nil
		end,
		unstable_wrapCallback = function(Callback)
			-- upvalues: PriorityLevel (ref), ReactGlobalsModule (copy), DescribeError (copy)
			local PriorityLevel1 = PriorityLevel
			
			return function(...)
				-- upvalues: PriorityLevel (upval), PriorityLevel1 (copy), ReactGlobalsModule (upval), Callback (copy), DescribeError (upval)
				local PriorityLevel2 = PriorityLevel
				PriorityLevel = PriorityLevel1
				local Success = nil
				local Result = nil
				
				if ReactGlobalsModule.__YOLO__ then
					Success = true
					Result = Callback(...)
				else
					Success, Result = xpcall(Callback, DescribeError, ...)
				end
				PriorityLevel = PriorityLevel2
				
				if not Success then
					error(Result)
				end
				return Result
			end
		end,
		unstable_getCurrentPriorityLevel = function()
			-- upvalues: PriorityLevel (ref)
			return PriorityLevel
		end,
		unstable_shouldYield = ShouldYieldToHost,
		unstable_requestPaint = RequestPaint,
		unstable_continueExecution = function()
			-- upvalues: Flag (ref), Flag2 (ref), Flag1 (ref), RequestHostCallbackFunction (copy), v5 (ref)
			Flag = false
			
			if not Flag2 and not Flag1 then
				Flag2 = true
				RequestHostCallbackFunction(v5)
			end
		end,
		unstable_pauseExecution = function()
			-- upvalues: Flag (ref)
			Flag = true
		end,
		unstable_getFirstCallbackNode = function()
			-- upvalues: T (copy)
			return T[1]
		end,
		unstable_now = GetCurrentTimeFunction,
		unstable_forceFrameRate = ForceFrameRate,
		unstable_setSchedulerFlags = SetSchedulerFlags,
		unstable_getSchedulerFlags = GetSchedulerFlags,
		unstable_Profiling = if EnableProfiling then {
			startLoggingProfilingEvents = StartLoggingProfilingEvents,
			stopLoggingProfilingEvents = StopLoggingProfilingEvents
		} else nil
	}
end