-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local CloudPlayTelemetryModule = require(InExperienceCloudPlay.CloudPlayTelemetry)
local GetCloudClientServiceModule = require(InExperienceCloudPlay.getCloudClientService)

local function getSecondsLeft() --[[ Line: 16 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: GetCloudClientServiceModule (copy)
	local CloudClientServiceModule = GetCloudClientServiceModule()
	
	return if CloudClientServiceModule and not (CloudClientServiceModule.SessionTimeLimit <= 0) then CloudClientServiceModule.SessionTimeLimit - CloudClientServiceModule:GetSessionElapsedTime() else nil
end

local function hasTimeRunOut(): boolean
	-- upvalues: GetCloudClientServiceModule (copy), getSecondsLeft (copy)
	local SecondsLeft = getSecondsLeft()
	
	return SecondsLeft ~= nil and SecondsLeft <= 0
end

return function()
	-- upvalues: CloudPlayTelemetryModule (copy), GetCloudClientServiceModule (copy), getSecondsLeft (copy)
	local Count = 0
	local Flag = false
	local Flag1 = false
	local ToggleCount = 0
	local PopoverOpenCount = 0
	local ClockTime = nil
	local Enabled = nil
	local ClockTime1 = nil
	local NewClockTime = 0
	local DelayedThread = nil
	
	local function sendSummary(EndReason)
		-- upvalues: Flag1 (ref), Flag (ref), CloudPlayTelemetryModule (upval), Enabled (ref), NewClockTime (ref), ClockTime1 (ref), ToggleCount (ref), PopoverOpenCount (ref)
		if not Flag1 and Flag then
			Flag1 = true
			CloudPlayTelemetryModule.logRestyleSessionSummary({
				endReason = EndReason,
				filterEnabledAtEnd = Enabled == true,
				secondsWithFilterOff = NewClockTime + (if ClockTime1 then os.clock() - ClockTime1 else 0),
				toggleCount = ToggleCount,
				popoverOpenCount = PopoverOpenCount
			})
		end
	end
	
	local T = {}
	
	local function scheduleExpiry()
		-- upvalues: DelayedThread (ref), GetCloudClientServiceModule (upval), Flag1 (ref), T (copy), scheduleExpiry (copy), getSecondsLeft (upval)
		if DelayedThread then
			task.cancel(DelayedThread)
			DelayedThread = nil
		end
		local SecondsLeft = getSecondsLeft()
		
		if SecondsLeft and not Flag1 then
			DelayedThread = task.delay(math.max(0, SecondsLeft), function()
				-- upvalues: DelayedThread (upval), GetCloudClientServiceModule (upval), T (upval), scheduleExpiry (upval), getSecondsLeft (upval)
				DelayedThread = nil
				local SecondsLeft = getSecondsLeft()
				
				if SecondsLeft ~= nil and SecondsLeft <= 0 then
					T.timerExpired()
				else
					scheduleExpiry()
				end
			end)
		end
	end
	
	function T.mount()
		-- upvalues: Count (ref), T (copy), sendSummary (copy), GetCloudClientServiceModule (upval), getSecondsLeft (upval)
		Count += 1
		
		return function()
			-- upvalues: Count (upval), T (upval), sendSummary (upval), GetCloudClientServiceModule (upval), getSecondsLeft (upval)
			Count -= 1
			T.popoverClosed("hidden")
			task.defer(function()
				-- upvalues: Count (upval), sendSummary (upval), GetCloudClientServiceModule (upval), getSecondsLeft (upval)
				if Count == 0 then
					local SecondsLeft = getSecondsLeft()
					local IsSecondsLeftBelow: boolean = SecondsLeft ~= nil and SecondsLeft <= 0
					sendSummary(if IsSecondsLeftBelow then "timer_expired" else "left_early")
				end
			end)
		end
	end
	
	function T.chipShown()
		-- upvalues: Flag (ref), CloudPlayTelemetryModule (upval), GetCloudClientServiceModule (upval), scheduleExpiry (copy)
		if Flag then return end
		Flag = true
		CloudPlayTelemetryModule.logRestyleChipShown()
		local CloudClientServiceModule = GetCloudClientServiceModule()
		
		if CloudClientServiceModule then
			CloudClientServiceModule:GetPropertyChangedSignal("SessionTimeLimit"):Connect(scheduleExpiry)
		end
		scheduleExpiry()
	end
	
	function T.popoverOpened()
		-- upvalues: ClockTime (ref), PopoverOpenCount (ref), CloudPlayTelemetryModule (upval)
		if not ClockTime then
			ClockTime = os.clock()
			PopoverOpenCount += 1
			CloudPlayTelemetryModule.logRestylePopoverOpened()
		end
	end
	
	function T.popoverClosed(p1)
		-- upvalues: ClockTime (ref), CloudPlayTelemetryModule (upval)
		local ClockTime1 = ClockTime
		
		if ClockTime1 then
			ClockTime = nil
			CloudPlayTelemetryModule.logRestylePopoverClosed(p1, (os.clock() - ClockTime1) * 1000)
		end
	end
	
	function T.toggled(p1)
		-- upvalues: ToggleCount (ref), CloudPlayTelemetryModule (upval)
		ToggleCount += 1
		CloudPlayTelemetryModule.logRestyleToggled(p1, ToggleCount)
	end
	
	function T.filterChanged(p1)
		-- upvalues: Enabled (ref), ClockTime1 (ref), NewClockTime (ref)
		if Enabled == p1 then return end
		Enabled = p1
		
		if not p1 then
			ClockTime1 = os.clock()
		elseif ClockTime1 then
			NewClockTime += os.clock() - ClockTime1
			ClockTime1 = nil
		end
	end
	
	function T.timerExpired()
		-- upvalues: sendSummary (copy)
		sendSummary("timer_expired")
	end
	
	return T
end