-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local AssignModule = require(script.Parent.assign)

return function(Callback, p1: number, p2)
	-- upvalues: AssignModule (copy)
	local AssignModuleResult = AssignModule({ leading = true, trailing = true }, p2)
	local Largest = math.max(0, p1)
	local Leading = AssignModuleResult.leading
	local Trailing = AssignModuleResult.trailing
	local ClockTime = -math.huge
	local DelayedThread = nil
	local T = {}
	
	local function clearScheduled() --[[ Line: 59 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: DelayedThread (ref)
		if DelayedThread then
			task.cancel(DelayedThread)
			DelayedThread = nil
		end
	end
	
	local function invoke()
		-- upvalues: ClockTime (ref), DelayedThread (ref), Callback (copy), T (ref)
		ClockTime = os.clock()
		DelayedThread = nil
		Callback(table.unpack(T))
	end
	
	return function(...)
		-- upvalues: T (ref), ClockTime (ref), Leading (copy), Largest (copy), DelayedThread (ref), Callback (copy), Trailing (copy), invoke (copy), clearScheduled (copy)
		local ClockTime1 = os.clock()
		T = { ... }
		
		if Leading and Largest <= ClockTime1 - ClockTime then
			clearScheduled()
			ClockTime = os.clock()
			DelayedThread = nil
			Callback(table.unpack(T))
		else
			if Trailing and not DelayedThread then
				local LargestDelta = Largest - (ClockTime1 - (ClockTime == -math.huge and ClockTime1 or ClockTime))
				
				if LargestDelta < 0 then
					LargestDelta = 0
				end
				DelayedThread = task.delay(LargestDelta, invoke)
			end
		end
	end
end