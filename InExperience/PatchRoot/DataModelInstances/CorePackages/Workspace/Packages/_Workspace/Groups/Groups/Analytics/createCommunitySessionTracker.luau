local Parent = script:FindFirstAncestor("Groups").Parent
local AppAttentionModule = require(Parent.AppAttention)
local _ = require(Parent.Signals)
local EventNamesModule = require(script.Parent.EventNames)
local config = {
	delay = function(Delay, p1)
		return task.delay(Delay, p1)
	end,
	cancel = function(DelayResult)
		task.cancel(DelayResult)
	end
}

local function defaultClock()
	return DateTime.now().UnixTimestampMillis
end

local function defaultNewId()
	return game:GetService("HttpService"):GenerateGUID(false)
end

return function(p1)
	-- upvalues: defaultClock (copy), defaultNewId (copy), config (copy), EventNamesModule (copy), AppAttentionModule (copy)
	local FireEventFunction = p1.fireEvent
	local GetIsActiveFunction = p1.getIsActive
	local InputActivity = p1.inputActivity
	local Clock = p1.clock or defaultClock
	local NewId = p1.newId or defaultNewId
	local Scheduler = p1.scheduler or config
	local OnSessionChangeFunction = p1.onSessionChange
	
	return {
		start = function(p2)
			-- upvalues: FireEventFunction (copy), EventNamesModule (upval), InputActivity (copy), Scheduler (copy), NewId (copy), OnSessionChangeFunction (copy), Clock (copy), GetIsActiveFunction (copy), AppAttentionModule (upval)
			local SessionId = ""
			local v1 = 0
			local SequenceNumber = 0
			local Flag = false
			local DelayResult = nil
			
			local function _(List)
				-- upvalues: p2 (copy), SessionId (ref)
				local config = {
					pageRoute = p2.pageRoute,
					groupId = p2.groupId,
					locationTab = p2.locationTab,
					sessionId = SessionId
				}
				
				for i, value in List do
					config[i] = value
				end
				return config
			end
			
			local _ = function()
				-- upvalues: SequenceNumber (ref), FireEventFunction (upval), EventNamesModule (upval), InputActivity (upval), p2 (copy), SessionId (ref)
				SequenceNumber += 1
				local CommunityActivityTimeSlice = EventNamesModule.CommunityActivityTimeSlice
				local config = {
					pageRoute = p2.pageRoute,
					groupId = p2.groupId,
					locationTab = p2.locationTab,
					sessionId = SessionId
				}
				
				for i, value in {
					sequenceNumber = SequenceNumber,
					timeSinceLastAction = InputActivity.getTimeSinceLastAction()
				} do
					config[i] = value
				end
				FireEventFunction(CommunityActivityTimeSlice, config)
			end
			
			local function scheduleHeartbeat()
				-- upvalues: DelayResult (ref), Scheduler (upval), SequenceNumber (ref), FireEventFunction (upval), EventNamesModule (upval), InputActivity (upval), p2 (copy), SessionId (ref), scheduleHeartbeat (copy)
				DelayResult = Scheduler.delay(5, function()
					-- upvalues: DelayResult (upval), SequenceNumber (upval), FireEventFunction (upval), EventNamesModule (upval), InputActivity (upval), p2 (upval), SessionId (upval), scheduleHeartbeat (upval)
					DelayResult = nil
					SequenceNumber += 1
					local CommunityActivityTimeSlice = EventNamesModule.CommunityActivityTimeSlice
					local config = {
						pageRoute = p2.pageRoute,
						groupId = p2.groupId,
						locationTab = p2.locationTab,
						sessionId = SessionId
					}
					
					for i, value in {
						sequenceNumber = SequenceNumber,
						timeSinceLastAction = InputActivity.getTimeSinceLastAction()
					} do
						config[i] = value
					end
					FireEventFunction(CommunityActivityTimeSlice, config)
					scheduleHeartbeat()
				end)
			end
			
			local function beginSession()
				-- upvalues: Flag (ref), SessionId (ref), NewId (upval), OnSessionChangeFunction (upval), v1 (ref), Clock (upval), SequenceNumber (ref), InputActivity (upval), FireEventFunction (upval), EventNamesModule (upval), p2 (copy), DelayResult (ref), Scheduler (upval), scheduleHeartbeat (copy)
				Flag = true
				SessionId = NewId()
				
				if OnSessionChangeFunction then
					OnSessionChangeFunction(SessionId)
				end
				v1 = Clock()
				SequenceNumber = 0
				InputActivity.reset()
				local CommunitySessionStart = EventNamesModule.CommunitySessionStart
				local config = {
					pageRoute = p2.pageRoute,
					groupId = p2.groupId,
					locationTab = p2.locationTab,
					sessionId = SessionId
				}
				
				for i, value in { enterFrom = p2.enterFrom } do
					config[i] = value
				end
				FireEventFunction(CommunitySessionStart, config)
				SequenceNumber += 1
				local CommunityActivityTimeSlice = EventNamesModule.CommunityActivityTimeSlice
				local config1 = {
					pageRoute = p2.pageRoute,
					groupId = p2.groupId,
					locationTab = p2.locationTab,
					sessionId = SessionId
				}
				
				for i1, value1 in {
					sequenceNumber = SequenceNumber,
					timeSinceLastAction = InputActivity.getTimeSinceLastAction()
				} do
					config1[i1] = value1
				end
				FireEventFunction(CommunityActivityTimeSlice, config1)
				DelayResult = Scheduler.delay(5, function()
					-- upvalues: DelayResult (upval), SequenceNumber (upval), FireEventFunction (upval), EventNamesModule (upval), InputActivity (upval), p2 (upval), SessionId (upval), scheduleHeartbeat (upval)
					DelayResult = nil
					SequenceNumber += 1
					local CommunityActivityTimeSlice = EventNamesModule.CommunityActivityTimeSlice
					local config = {
						pageRoute = p2.pageRoute,
						groupId = p2.groupId,
						locationTab = p2.locationTab,
						sessionId = SessionId
					}
					
					for i, value in {
						sequenceNumber = SequenceNumber,
						timeSinceLastAction = InputActivity.getTimeSinceLastAction()
					} do
						config[i] = value
					end
					FireEventFunction(CommunityActivityTimeSlice, config)
					scheduleHeartbeat()
				end)
			end
			
			local function endSession()
				-- upvalues: Flag (ref), DelayResult (ref), Scheduler (upval), FireEventFunction (upval), EventNamesModule (upval), Clock (upval), v1 (ref), p2 (copy), SessionId (ref)
				Flag = false
				
				if DelayResult ~= nil then
					Scheduler.cancel(DelayResult)
					DelayResult = nil
				end
				local CommunitySessionEnd = EventNamesModule.CommunitySessionEnd
				local config = {
					pageRoute = p2.pageRoute,
					groupId = p2.groupId,
					locationTab = p2.locationTab,
					sessionId = SessionId
				}
				
				for i, value in { sessionDuration = math.max(0, Clock() - v1) } do
					config[i] = value
				end
				FireEventFunction(CommunitySessionEnd, config)
			end
			
			local function getIsInactive(p3): boolean
				-- upvalues: GetIsActiveFunction (upval)
				return not GetIsActiveFunction(p3)
			end
			
			if GetIsActiveFunction(false) then
				beginSession()
			end
			local ObserveAwayResult = AppAttentionModule.observeAway(getIsInactive, {
				onLeave = function()
					-- upvalues: Flag (ref), endSession (copy)
					if Flag then
						endSession()
					end
				end,
				onReturn = function()
					-- upvalues: Flag (ref), beginSession (copy)
					if not Flag then
						beginSession()
					end
				end
			})
			
			return function()
				-- upvalues: ObserveAwayResult (copy), Flag (ref), endSession (copy)
				ObserveAwayResult()
				
				if Flag then
					endSession()
				end
			end
		end
	}
end