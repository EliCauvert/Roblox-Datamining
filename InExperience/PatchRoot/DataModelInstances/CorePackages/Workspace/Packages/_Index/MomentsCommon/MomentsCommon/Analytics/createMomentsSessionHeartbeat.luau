-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ReportMomentsRealtimeEventModule = require(script.Parent.reportMomentsRealtimeEvent)
local Methods = {
	schedule = function(Delay, Tick)
		return task.delay(Delay, Tick)
	end,
	cancel = function(ScheduleResult)
		task.cancel(ScheduleResult)
	end
}

return function(p1, p2, p3)
	-- upvalues: ReportMomentsRealtimeEventModule (copy), Methods (copy)
	local p4 = p1 or 60
	local Callback = p2 or ReportMomentsRealtimeEventModule.reportMomentsSessionHeartbeat
	local p5 = p3 or Methods
	local ScheduleResult = nil
	local v1 = nil
	
	local function tick()
		-- upvalues: v1 (ref), Callback (copy), ScheduleResult (ref), p5 (copy), p4 (copy), tick (copy)
		if v1 ~= nil then
			Callback(v1)
			ScheduleResult = p5.schedule(p4, tick)
		end
	end
	
	return {
		start = function(p6)
			-- upvalues: ScheduleResult (ref), p5 (copy), v1 (ref), p4 (copy), tick (copy)
			if ScheduleResult ~= nil then
				p5.cancel(ScheduleResult)
				ScheduleResult = nil
			end
			v1 = nil
			v1 = p6
			ScheduleResult = p5.schedule(p4, tick)
		end,
		stop = function()
			-- upvalues: ScheduleResult (ref), p5 (copy), v1 (ref)
			if ScheduleResult ~= nil then
				p5.cancel(ScheduleResult)
				ScheduleResult = nil
			end
			v1 = nil
		end
	}
end