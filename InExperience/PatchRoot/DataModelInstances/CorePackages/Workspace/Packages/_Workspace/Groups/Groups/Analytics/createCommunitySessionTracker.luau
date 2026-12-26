-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local AppAttentionModule = require(Parent.AppAttention)
local _ = require(Parent.Signals)
local EventNamesModule = require(script.Parent.EventNames)
local Methods = {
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
	-- upvalues: defaultClock (copy), defaultNewId (copy), Methods (copy), EventNamesModule (copy), AppAttentionModule (copy)
	local FireEventFunction = p1.fireEvent
	local GetIsActiveFunction = p1.getIsActive
	local InputActivity = p1.inputActivity
	local Clock = p1.clock or defaultClock
	local NewId = p1.newId or defaultNewId
	local Scheduler = p1.scheduler or Methods
	local OnSessionChangeFunction = p1.onSessionChange
	
	return {
		start = function(p2)
			-- upvalues: FireEventFunction (copy), EventNamesModule (upval), InputActivity (copy), Scheduler (copy), NewId (copy), OnSessionChangeFunction (copy), Clock (copy), GetIsActiveFunction (copy), AppAttentionModule (upval)
			local SessionId = ""
			local v1 = 0
			local SequenceNumber = 0
			local Flag = false
			local DelayResult = nil
			
			local function withSession(List) --[[ Line: 89 | Recovered 5 calls inlined by the compiler ]]
				-- upvalues: p2 (copy), SessionId (ref)
				local Data = {
					pageRoute = p2.pageRoute,
					groupId = p2.groupId,
					locationTab = p2.locationTab,
					sessionId = SessionId
				}
				
				for i, Value in List do
					Data[i] = Value
				end
				return Data
			end
			
			local function sendHeartbeat() --[[ Line: 102 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: SequenceNumber (ref), FireEventFunction (upval), EventNamesModule (upval), InputActivity (upval), p2 (copy), SessionId (ref), withSession (copy)
				SequenceNumber += 1
				local CommunityActivityTimeSlice = EventNamesModule.CommunityActivityTimeSlice
				FireEventFunction(CommunityActivityTimeSlice, withSession({
					sequenceNumber = SequenceNumber,
					timeSinceLastAction = InputActivity.getTimeSinceLastAction()
				}))
			end
			
			local function scheduleHeartbeat()
				-- upvalues: DelayResult (ref), Scheduler (upval), SequenceNumber (ref), FireEventFunction (upval), EventNamesModule (upval), InputActivity (upval), p2 (copy), SessionId (ref), scheduleHeartbeat (copy), withSession (copy), sendHeartbeat (copy)
				DelayResult = Scheduler.delay(5, function()
					-- upvalues: DelayResult (upval), SequenceNumber (upval), FireEventFunction (upval), EventNamesModule (upval), InputActivity (upval), p2 (upval), SessionId (upval), scheduleHeartbeat (upval), withSession (upval), sendHeartbeat (upval)
					DelayResult = nil
					sendHeartbeat()
					scheduleHeartbeat()
				end)
			end
			
			local function beginSession()
				-- upvalues: Flag (ref), SessionId (ref), NewId (upval), OnSessionChangeFunction (upval), v1 (ref), Clock (upval), SequenceNumber (ref), InputActivity (upval), FireEventFunction (upval), EventNamesModule (upval), p2 (copy), DelayResult (ref), Scheduler (upval), scheduleHeartbeat (copy), withSession (copy), sendHeartbeat (copy)
				Flag = true
				SessionId = NewId()
				
				if OnSessionChangeFunction then
					OnSessionChangeFunction(SessionId)
				end
				v1 = Clock()
				SequenceNumber = 0
				InputActivity.reset()
				local CommunitySessionStart = EventNamesModule.CommunitySessionStart
				FireEventFunction(CommunitySessionStart, withSession({ enterFrom = p2.enterFrom }))
				sendHeartbeat()
				DelayResult = Scheduler.delay(5, function()
					-- upvalues: DelayResult (upval), SequenceNumber (upval), FireEventFunction (upval), EventNamesModule (upval), InputActivity (upval), p2 (upval), SessionId (upval), scheduleHeartbeat (upval)
					DelayResult = nil
					sendHeartbeat()
					scheduleHeartbeat()
				end)
			end
			
			local function endSession()
				-- upvalues: Flag (ref), DelayResult (ref), Scheduler (upval), FireEventFunction (upval), EventNamesModule (upval), Clock (upval), v1 (ref), p2 (copy), SessionId (ref), withSession (copy)
				Flag = false
				
				if DelayResult ~= nil then
					Scheduler.cancel(DelayResult)
					DelayResult = nil
				end
				local CommunitySessionEnd = EventNamesModule.CommunitySessionEnd
				FireEventFunction(CommunitySessionEnd, withSession({ sessionDuration = math.max(0, Clock() - v1) }))
			end
			
			local function getIsInactive(p3): boolean --[[ Line: 144 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: GetIsActiveFunction (upval)
				return not GetIsActiveFunction(p3)
			end
			
			if not getIsInactive(false) then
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