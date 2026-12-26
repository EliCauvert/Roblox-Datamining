-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)
local _ = require(AppChat.Telemetry.AppChatPerfEvent)
local ScrollIntervalTracker = require(AppChat.Logger):new("ScrollIntervalTracker")
local CryoModule = require(Parent.Cryo)
local ScrollIntervalTrackerModule = require(Parent.ScrollIntervalTracker)
local RunService = game:GetService("RunService")
local Data = {
	minDistancePx = game:DefineFastInt("AppChatScrollPerfMinDistancePx", 50),
	stableFramesRequired = game:DefineFastInt("AppChatScrollPerfMinStableFrames", 5)
}

return if game:DefineFastFlag("AppChatMigrateScrollIntervalTracker2", false) then function(DebugName, p1, p2, p3)
	-- upvalues: AppChatPerfTrackerModule (copy), CryoModule (copy), Data (copy), ScrollIntervalTrackerModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, { debugName = DebugName }, p3 or {})
	
	return ScrollIntervalTrackerModule.createScrollIntervalTracker(function(p4)
		-- upvalues: AppChatPerfTrackerModule (upval), DebugName (copy), p1 (copy)
		return AppChatPerfTrackerModule.start(DebugName, p4, p1)
	end, function(p4)
		-- upvalues: AppChatPerfTrackerModule (upval), DebugName (copy)
		AppChatPerfTrackerModule.finish(DebugName, p4)
	end, p1, p2, JoinResult)
end else function(p1, ScrollFrame, p2, p3)
	-- upvalues: CryoModule (copy), Data (copy), ScrollIntervalTracker (copy), AppChatPerfTrackerModule (copy), RunService (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p3 or {})
	local Flag = false
	local v1 = nil
	local NewMagnitude = 0
	local Count = 0
	local v2 = nil
	
	local function resetStopDetection()
		-- upvalues: Count (ref), v2 (ref)
		Count = 0
		v2 = nil
	end
	
	local function resetStartDetection()
		-- upvalues: v1 (ref), NewMagnitude (ref)
		v1 = nil
		NewMagnitude = 0
	end
	
	local function stopInterval(p4)
		-- upvalues: ScrollIntervalTracker (upval), p1 (copy), AppChatPerfTrackerModule (upval), p2 (copy), Flag (ref), Count (ref), v2 (ref), v1 (ref), NewMagnitude (ref)
		ScrollIntervalTracker:debug("Scroll: {} stopping (reason={})", p1, p4)
		AppChatPerfTrackerModule.finish(p1, p2)
		Flag = false
		Count = 0
		v2 = nil
		v1 = nil
		NewMagnitude = 0
	end
	
	local function recordCanvasPositionChanged(p4)
		-- upvalues: Count (ref), v2 (ref)
		Count = 0
		v2 = p4
	end
	
	local function isPastMinScrollDistance(Y): boolean --[[ Line: 113 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: v1 (ref), NewMagnitude (ref), JoinResult (copy)
		if v1 ~= nil then
			NewMagnitude += math.abs(Y - v1)
		end
		v1 = Y
		
		return JoinResult.minDistancePx <= NewMagnitude
	end
	
	local function tryStartInterval(p4)
		-- upvalues: ScrollIntervalTracker (upval), p1 (copy), AppChatPerfTrackerModule (upval), p2 (copy), ScrollFrame (copy), Flag (ref), v1 (ref), NewMagnitude (ref), Count (ref), v2 (ref)
		ScrollIntervalTracker:debug("Scroll: {} starting", p1)
		
		if AppChatPerfTrackerModule.start(p1, p2, ScrollFrame) then
			Flag = true
			v1 = nil
			NewMagnitude = 0
			Count = 0
			v2 = p4
		end
	end
	
	local RenderSteppedConnection = RunService.RenderStepped:Connect(function()
		-- upvalues: Flag (ref), ScrollFrame (copy), v2 (ref), Count (ref), JoinResult (copy), ScrollIntervalTracker (upval), p1 (copy), AppChatPerfTrackerModule (upval), p2 (copy), v1 (ref), NewMagnitude (ref)
		if not Flag then return end
		local Y = ScrollFrame.CanvasPosition.Y
		
		if v2 == nil then
			v2 = Y
			Count = 0
			
			return
		end
		if math.abs(Y - v2) <= 0.5 then
			Count += 1
		else
			Count = 0
		end
		v2 = Y
		
		if JoinResult.stableFramesRequired <= Count then
			ScrollIntervalTracker:debug("Scroll: {} stopping (reason={})", p1, "stableFrames")
			AppChatPerfTrackerModule.finish(p1, p2)
			Flag = false
			Count = 0
			v2 = nil
			v1 = nil
			NewMagnitude = 0
		end
	end)
	
	return {
		onScrollTick = function()
			-- upvalues: ScrollFrame (copy), Flag (ref), v1 (ref), NewMagnitude (ref), JoinResult (copy), ScrollIntervalTracker (upval), p1 (copy), AppChatPerfTrackerModule (upval), p2 (copy), Count (ref), v2 (ref), isPastMinScrollDistance (copy)
			local Y = ScrollFrame.CanvasPosition.Y
			
			if Flag then
				Count = 0
				v2 = Y
				
				return
			end
			if isPastMinScrollDistance(Y) then
				ScrollIntervalTracker:debug("Scroll: {} starting", p1)
				
				if AppChatPerfTrackerModule.start(p1, p2, ScrollFrame) then
					Flag = true
					v1 = nil
					NewMagnitude = 0
					Count = 0
					v2 = Y
					
					return
				end
			end
		end,
		cleanup = function()
			-- upvalues: RenderSteppedConnection (copy), Flag (ref), ScrollIntervalTracker (upval), p1 (copy), AppChatPerfTrackerModule (upval), p2 (copy), Count (ref), v2 (ref), v1 (ref), NewMagnitude (ref)
			if RenderSteppedConnection then
				RenderSteppedConnection:Disconnect()
			end
			if Flag then
				ScrollIntervalTracker:debug("Scroll: {} cleanup/unmount", p1)
				ScrollIntervalTracker:debug("Scroll: {} stopping (reason={})", p1, "cleanup")
				AppChatPerfTrackerModule.finish(p1, p2)
				Flag = false
				Count = 0
				v2 = nil
				v1 = nil
				NewMagnitude = 0
			end
		end
	}
end