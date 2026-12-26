-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

return function(p1, p2)
	local Str = "hidden"
	local ScheduleResult: (() -> ())? = nil
	
	local function clearTimer() --[[ Line: 71 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: ScheduleResult (ref)
		if ScheduleResult ~= nil then
			ScheduleResult()
			ScheduleResult = nil
		end
	end
	
	local function onExitElapsed()
		-- upvalues: ScheduleResult (ref), Str (ref), p2 (copy)
		ScheduleResult = nil
		Str = "hidden"
		p2.setMounted(false)
	end
	
	local function beginExit()
		-- upvalues: ScheduleResult (ref), Str (ref), p2 (copy), p1 (copy), onExitElapsed (copy)
		ScheduleResult = nil
		Str = "exiting"
		p2.animate("exit")
		ScheduleResult = p2.schedule(p1.exitDurationMs, onExitElapsed)
	end
	
	local function armDwell() --[[ Line: 93 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: ScheduleResult (ref), p2 (copy), p1 (copy), beginExit (copy), clearTimer (copy)
		clearTimer()
		ScheduleResult = p2.schedule(p1.dwellMs, beginExit)
	end
	
	return {
		notifyUserToggle = function()
			-- upvalues: Str (ref), p2 (copy), ScheduleResult (ref), p1 (copy), beginExit (copy), clearTimer (copy), armDwell (copy)
			if Str == "hidden" then
				Str = "shown"
				p2.setMounted(true)
				p2.animate("enter")
			elseif Str == "exiting" then
				Str = "shown"
				p2.animate("enter")
			end
			armDwell()
		end,
		getPhase = function()
			-- upvalues: Str (ref)
			return Str
		end,
		dispose = function()
			-- upvalues: ScheduleResult (ref), clearTimer (copy)
			clearTimer()
		end
	}
end