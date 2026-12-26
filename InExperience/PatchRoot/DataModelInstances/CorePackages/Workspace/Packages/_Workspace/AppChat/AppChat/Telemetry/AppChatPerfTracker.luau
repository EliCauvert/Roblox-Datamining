-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.Parent.TimeToInteractiveTracker)
local AppChatPerfEventInfoModule = require(AppChat.Telemetry.AppChatPerfEventInfo)
local AppChatTTITrackerModule = require(AppChat.Telemetry.AppChatTTITracker)
local AppChatIntervalTrackerModule = require(AppChat.Telemetry.AppChatIntervalTracker)

return {
	Events = AppChatPerfEventInfoModule.Events,
	Milestone = AppChatTTITrackerModule.Milestone,
	Hooks = AppChatTTITrackerModule.Hooks,
	setSharedContext = function(p1)
		-- upvalues: AppChatTTITrackerModule (copy)
		AppChatTTITrackerModule.setSharedContext(p1)
	end,
	isActive = function(p1, p2)
		-- upvalues: AppChatPerfEventInfoModule (copy), AppChatTTITrackerModule (copy), AppChatIntervalTrackerModule (copy)
		local p3 = p2 or {}
		
		if AppChatPerfEventInfoModule.isTTIEvent(p1) then
			return AppChatTTITrackerModule.isActive(p1, p3)
		else
			return AppChatIntervalTrackerModule.isActive(p1)
		end
	end,
	start = function(p1, p2, p3)
		-- upvalues: AppChatPerfEventInfoModule (copy), AppChatTTITrackerModule (copy), AppChatIntervalTrackerModule (copy)
		local p4 = p2 or {}
		
		if AppChatPerfEventInfoModule.isTTIEvent(p1) then
			return AppChatTTITrackerModule.start(p1, p4)
		else
			return AppChatIntervalTrackerModule.start(p1, p4, p3)
		end
	end,
	finish = function(p1, p2)
		-- upvalues: AppChatPerfEventInfoModule (copy), AppChatTTITrackerModule (copy), AppChatIntervalTrackerModule (copy)
		local p3 = p2 or {}
		
		if AppChatPerfEventInfoModule.isTTIEvent(p1) then
			return AppChatTTITrackerModule.finish(p1, p3)
		else
			return AppChatIntervalTrackerModule.finish(p1)
		end
	end,
	getEventName = function(p1)
		-- upvalues: AppChatPerfEventInfoModule (copy), AppChatTTITrackerModule (copy)
		if AppChatPerfEventInfoModule.isTTIEvent(p1) then
			return AppChatTTITrackerModule.getEventName(p1)
		else
			return nil
		end
	end,
	trackMilestone = function(p1, p2, p3)
		-- upvalues: AppChatPerfEventInfoModule (copy), AppChatTTITrackerModule (copy)
		local p4 = p3 or {}
		
		if AppChatPerfEventInfoModule.isTTIEvent(p1) then
			return AppChatTTITrackerModule.trackMilestone(p1, p2, p4)
		else
			return false
		end
	end,
	trackSubphase = function(p1, p2, p3, p4)
		-- upvalues: AppChatPerfEventInfoModule (copy), AppChatTTITrackerModule (copy)
		local p5 = p4 or {}
		
		if AppChatPerfEventInfoModule.isTTIEvent(p1) then
			return AppChatTTITrackerModule.trackSubphase(p1, p2, p3, p5)
		else
			return false
		end
	end,
	trackRequest = function(p1, p2, p3, p4)
		-- upvalues: AppChatPerfEventInfoModule (copy), AppChatTTITrackerModule (copy)
		local p5 = p4 or {}
		
		if AppChatPerfEventInfoModule.isTTIEvent(p1) then
			return AppChatTTITrackerModule.trackRequest(p1, p2, p3, p5)
		else
			return false
		end
	end,
	cancel = function(p1, p2)
		-- upvalues: AppChatPerfEventInfoModule (copy), AppChatTTITrackerModule (copy), AppChatIntervalTrackerModule (copy)
		local p3 = p2 or {}
		
		if AppChatPerfEventInfoModule.isTTIEvent(p1) then
			return AppChatTTITrackerModule.cancel(p1, p3)
		else
			return AppChatIntervalTrackerModule.cancel(p1)
		end
	end
}