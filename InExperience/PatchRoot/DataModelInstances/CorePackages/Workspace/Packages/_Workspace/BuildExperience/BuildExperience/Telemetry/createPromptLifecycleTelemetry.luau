-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildExperiencePromptIsInExperienceTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local FFlagBuildChatPromptAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatPromptAttachmentTelemetry)
local AttachmentTelemetryModule = require(BuildExperience.Telemetry.attachmentTelemetry)
local _ = require(BuildExperience.Telemetry.getAttachmentEventParameters)
local GetPromptStartParametersModule = require(BuildExperience.Telemetry.getPromptStartParameters)
local ChatConstantsModule = require(BuildExperience.Chat.chatConstants)
local ReportPromptFirstResponseLatencyModule = require(BuildExperience.Telemetry.reportPromptFirstResponseLatency)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(Callback, p1)
	-- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), SendBuildExperienceEventModule (copy), ChatConstantsModule (copy), FFlagBuildChatPromptAttachmentTelemetryModule (copy), GetPromptStartParametersModule (copy), AttachmentTelemetryModule (copy), ReportPromptFirstResponseLatencyModule (copy)
	local ClockTime = nil
	local ClockTime1 = nil
	local v1 = nil
	local Flag = false
	local IsWaitingOnUser = false
	local Flag1 = false
	local DelayedThread = nil
	
	local function cancelStallTimer() --[[ Line: 47 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DelayedThread (ref)
		if DelayedThread ~= nil then
			task.cancel(DelayedThread)
			DelayedThread = nil
		end
	end
	
	local function getMsSince(ClockTime): number --[[ Line: 54 | Recovered 3 calls inlined by the compiler ]]
		return if ClockTime == nil then 0 else math.max(0, (math.round((os.clock() - ClockTime) * 1000)))
	end
	
	local function getLifecycleParameters()
		-- upvalues: ClockTime (ref), v1 (ref), Flag (ref), getMsSince (copy)
		local ClockTime1 = ClockTime
		local Data = {
			elapsedMs = tostring(getMsSince(ClockTime1)),
			receivedResponse = tostring(v1 ~= nil),
			stalled = tostring(Flag)
		}
		
		if v1 ~= nil then
			Data.firstResponseMs = tostring(v1)
		end
		return Data
	end
	
	local function reportStall(PromptStallSeconds)
		-- upvalues: Flag (ref), getLifecycleParameters (copy), v1 (ref), ClockTime1 (ref), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), Callback (copy), getMsSince (copy)
		Flag = true
		local LifecycleParameters = getLifecycleParameters()
		LifecycleParameters.stage = if v1 == nil then "first_response" else "mid_turn"
		local ClockTime = ClockTime1
		LifecycleParameters.idleMs = tostring(getMsSince(ClockTime))
		LifecycleParameters.thresholdSeconds = tostring(PromptStallSeconds)
		
		if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
			LifecycleParameters.isInExperience = if game.GameId == 0 then "false" else "true"
		end
		SendBuildExperienceEventModule("SEND_PROMPT_STALLED", Callback(), LifecycleParameters)
	end
	
	local function scheduleStallCheck(Delay)
		-- upvalues: DelayedThread (ref), Flag1 (ref), IsWaitingOnUser (ref), ClockTime1 (ref), ChatConstantsModule (upval), scheduleStallCheck (copy), reportStall (copy)
		DelayedThread = task.delay(Delay, function()
			-- upvalues: DelayedThread (upval), Flag1 (upval), IsWaitingOnUser (upval), ClockTime1 (upval), ChatConstantsModule (upval), scheduleStallCheck (upval), reportStall (upval)
			DelayedThread = nil
			
			if Flag1 or IsWaitingOnUser or ClockTime1 == nil then return end
			local PromptStallSeconds = ChatConstantsModule.PROMPT_STALL_SECONDS
			local PromptStallSecondsDelta = PromptStallSeconds - (os.clock() - ClockTime1)
			
			if PromptStallSecondsDelta > 0 then
				scheduleStallCheck(PromptStallSecondsDelta)
			else
				reportStall(PromptStallSeconds)
			end
		end)
	end
	
	return {
		start = function()
			-- upvalues: ClockTime (ref), Flag1 (ref), ClockTime1 (ref), FFlagBuildChatPromptAttachmentTelemetryModule (upval), Callback (copy), p1 (copy), SendBuildExperienceEventModule (upval), GetPromptStartParametersModule (upval), AttachmentTelemetryModule (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), ChatConstantsModule (upval), DelayedThread (ref), IsWaitingOnUser (ref), scheduleStallCheck (copy), reportStall (copy)
			if ClockTime ~= nil or Flag1 then return end
			ClockTime = os.clock()
			ClockTime1 = ClockTime
			
			if FFlagBuildChatPromptAttachmentTelemetryModule then
				local CallbackResult = Callback()
				local p2 = p1 or {}
				SendBuildExperienceEventModule("SEND_PROMPT_START", CallbackResult, GetPromptStartParametersModule(p2, true))
				AttachmentTelemetryModule.get().logSent(CallbackResult, p2)
			else
				SendBuildExperienceEventModule("SEND_PROMPT_START", Callback(), if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
					isInExperience = if game.GameId == 0 then "false" else "true"
				} else nil)
			end
			DelayedThread = task.delay(ChatConstantsModule.PROMPT_STALL_SECONDS, function()
				-- upvalues: DelayedThread (upval), Flag1 (upval), IsWaitingOnUser (upval), ClockTime1 (upval), ChatConstantsModule (upval), scheduleStallCheck (upval), reportStall (upval)
				DelayedThread = nil
				
				if Flag1 or IsWaitingOnUser or ClockTime1 == nil then return end
				local PromptStallSeconds = ChatConstantsModule.PROMPT_STALL_SECONDS
				local PromptStallSecondsDelta = PromptStallSeconds - (os.clock() - ClockTime1)
				
				if PromptStallSecondsDelta > 0 then
					scheduleStallCheck(PromptStallSecondsDelta)
				else
					reportStall(PromptStallSeconds)
				end
			end)
		end,
		markActivity = function(p2)
			-- upvalues: ClockTime (ref), Flag1 (ref), ClockTime1 (ref), IsWaitingOnUser (ref), v1 (ref), ReportPromptFirstResponseLatencyModule (upval), Flag (ref), DelayedThread (ref), ChatConstantsModule (upval), scheduleStallCheck (copy), reportStall (copy), getMsSince (copy)
			if ClockTime == nil or Flag1 then return end
			ClockTime1 = os.clock()
			IsWaitingOnUser = p2.isWaitingOnUser
			
			if p2.hasResponse and v1 == nil then
				local ClockTime2 = ClockTime
				local MsSince: number = getMsSince(ClockTime2)
				v1 = MsSince
				ReportPromptFirstResponseLatencyModule(MsSince, Flag)
			end
			if IsWaitingOnUser then
				if DelayedThread ~= nil then
					task.cancel(DelayedThread)
					DelayedThread = nil
				end
			elseif DelayedThread == nil then
				DelayedThread = task.delay(ChatConstantsModule.PROMPT_STALL_SECONDS, function()
					-- upvalues: DelayedThread (upval), Flag1 (upval), IsWaitingOnUser (upval), ClockTime1 (upval), ChatConstantsModule (upval), scheduleStallCheck (upval), reportStall (upval)
					DelayedThread = nil
					
					if Flag1 or IsWaitingOnUser or ClockTime1 == nil then return end
					local PromptStallSeconds = ChatConstantsModule.PROMPT_STALL_SECONDS
					local PromptStallSecondsDelta = PromptStallSeconds - (os.clock() - ClockTime1)
					
					if PromptStallSecondsDelta > 0 then
						scheduleStallCheck(PromptStallSecondsDelta)
					else
						reportStall(PromptStallSeconds)
					end
				end)
			end
		end,
		reportUserStop = function()
			-- upvalues: ClockTime (ref), Flag1 (ref), getLifecycleParameters (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), Callback (copy), DelayedThread (ref), cancelStallTimer (copy)
			if ClockTime == nil or Flag1 then return end
			local LifecycleParameters = getLifecycleParameters()
			
			if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
				LifecycleParameters.isInExperience = if game.GameId == 0 then "false" else "true"
			end
			SendBuildExperienceEventModule("SEND_PROMPT_STOPPED", Callback(), LifecycleParameters)
			Flag1 = true
			cancelStallTimer()
		end,
		finish = function()
			-- upvalues: Flag1 (ref), DelayedThread (ref), cancelStallTimer (copy)
			Flag1 = true
			cancelStallTimer()
		end,
		getLifecycleParameters = getLifecycleParameters
	}
end