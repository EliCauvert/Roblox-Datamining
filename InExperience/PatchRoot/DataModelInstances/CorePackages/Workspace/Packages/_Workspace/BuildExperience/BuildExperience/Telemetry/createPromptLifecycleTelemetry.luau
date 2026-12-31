local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperiencePromptIsInExperienceTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local FFlagBuildChatPromptAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatPromptAttachmentTelemetry)
local AttachmentTelemetryModule = require(BuildExperience.Telemetry.attachmentTelemetry)
local _ = require(BuildExperience.Telemetry.getAttachmentEventParameters)
local GetPromptStartParametersModule = require(BuildExperience.Telemetry.getPromptStartParameters)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local CreatePromptLifecycleTelemetry = if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatCore.createPromptLifecycleTelemetry else nil
local ChatConstantsModule = require(BuildExperience.Chat.chatConstants)
local ReportPromptFirstResponseLatencyModule = require(BuildExperience.Telemetry.reportPromptFirstResponseLatency)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(Callback, p1)
	-- upvalues: FFlagBuildExperienceUseBuildUIModule (copy), CreatePromptLifecycleTelemetry (copy), FFlagBuildChatPromptAttachmentTelemetryModule (copy), SendBuildExperienceEventModule (copy), GetPromptStartParametersModule (copy), AttachmentTelemetryModule (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), ReportPromptFirstResponseLatencyModule (copy), ChatConstantsModule (copy)
	if FFlagBuildExperienceUseBuildUIModule and CreatePromptLifecycleTelemetry ~= nil then
		return CreatePromptLifecycleTelemetry({
			onPromptStart = function(_)
				-- upvalues: FFlagBuildChatPromptAttachmentTelemetryModule (upval), Callback (copy), p1 (copy), SendBuildExperienceEventModule (upval), GetPromptStartParametersModule (upval), AttachmentTelemetryModule (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval)
				if FFlagBuildChatPromptAttachmentTelemetryModule then
					local CallbackResult = Callback()
					local P0 = p1 or {}
					SendBuildExperienceEventModule("SEND_PROMPT_START", CallbackResult, GetPromptStartParametersModule(P0, true))
					AttachmentTelemetryModule.get().logSent(CallbackResult, P0)
					
					return
				else
					SendBuildExperienceEventModule("SEND_PROMPT_START", Callback(), if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
						isInExperience = if game.GameId == 0 then "false" else "true"
					} else nil)
				end
			end,
			onPromptFirstResponseLatency = function(p2, p3)
				-- upvalues: ReportPromptFirstResponseLatencyModule (upval)
				ReportPromptFirstResponseLatencyModule(p2, p3)
			end,
			onPromptStalled = function(_, p2)
				-- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), Callback (copy)
				local config = {
					elapsedMs = p2.lifecycle.elapsedMs,
					receivedResponse = p2.lifecycle.receivedResponse,
					stalled = p2.lifecycle.stalled,
					stage = p2.stage,
					idleMs = tostring(p2.idleMs),
					thresholdSeconds = tostring(p2.thresholdSeconds)
				}
				
				if p2.lifecycle.firstResponseMs ~= nil then
					config.firstResponseMs = p2.lifecycle.firstResponseMs
				end
				if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
					config.isInExperience = if game.GameId == 0 then "false" else "true"
				end
				SendBuildExperienceEventModule("SEND_PROMPT_STALLED", Callback(), config)
			end,
			onPromptStopped = function(_, _, p2)
				-- upvalues: FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), Callback (copy)
				if p2 == nil then return end
				local config = {
					elapsedMs = p2.elapsedMs,
					receivedResponse = p2.receivedResponse,
					stalled = p2.stalled
				}
				
				if p2.firstResponseMs ~= nil then
					config.firstResponseMs = p2.firstResponseMs
				end
				if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
					config.isInExperience = if game.GameId == 0 then "false" else "true"
				end
				SendBuildExperienceEventModule("SEND_PROMPT_STOPPED", Callback(), config)
			end
		}, function()
			return {}
		end, { stallSeconds = ChatConstantsModule.PROMPT_STALL_SECONDS })
	else
		local ClockTime = nil
		local ClockTime1 = nil
		local v1 = nil
		local Flag = false
		local IsWaitingOnUser = false
		local Flag1 = false
		local DelayedThread = nil
		
		local function _()
			-- upvalues: DelayedThread (ref)
			if DelayedThread ~= nil then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
		end
		
		local _ = function(p2): number
			return if p2 == nil then 0 else math.max(0, (math.round((os.clock() - p2) * 1000)))
		end
		
		local function getLifecycleParameters()
			-- upvalues: ClockTime (ref), v1 (ref), Flag (ref)
			local ClockTime1 = ClockTime
			local config = {
				elapsedMs = tostring(if ClockTime1 == nil then 0 else math.max(0, (math.round((os.clock() - ClockTime1) * 1000)))),
				receivedResponse = tostring(v1 ~= nil),
				stalled = tostring(Flag)
			}
			
			if v1 ~= nil then
				config.firstResponseMs = tostring(v1)
			end
			return config
		end
		
		local function reportStall(PROMPTSTALLSECONDS)
			-- upvalues: Flag (ref), getLifecycleParameters (copy), v1 (ref), ClockTime1 (ref), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), Callback (copy)
			Flag = true
			local LifecycleParameters = getLifecycleParameters()
			LifecycleParameters.stage = if v1 == nil then "first_response" else "mid_turn"
			local ClockTime = ClockTime1
			LifecycleParameters.idleMs = tostring(if ClockTime == nil then 0 else math.max(0, (math.round((os.clock() - ClockTime) * 1000))))
			LifecycleParameters.thresholdSeconds = tostring(PROMPTSTALLSECONDS)
			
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
				local PROMPTSTALLSECONDS = ChatConstantsModule.PROMPT_STALL_SECONDS
				local PROMPTSTALLSECONDSDelta = PROMPTSTALLSECONDS - (os.clock() - ClockTime1)
				
				if PROMPTSTALLSECONDSDelta > 0 then
					scheduleStallCheck(PROMPTSTALLSECONDSDelta)
					
					return
				else
					reportStall(PROMPTSTALLSECONDS)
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
					local P0 = p1 or {}
					SendBuildExperienceEventModule("SEND_PROMPT_START", CallbackResult, GetPromptStartParametersModule(P0, true))
					AttachmentTelemetryModule.get().logSent(CallbackResult, P0)
				else
					SendBuildExperienceEventModule("SEND_PROMPT_START", Callback(), if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
						isInExperience = if game.GameId == 0 then "false" else "true"
					} else nil)
				end
				DelayedThread = task.delay(ChatConstantsModule.PROMPT_STALL_SECONDS, function()
					-- upvalues: DelayedThread (upval), Flag1 (upval), IsWaitingOnUser (upval), ClockTime1 (upval), ChatConstantsModule (upval), scheduleStallCheck (upval), reportStall (upval)
					DelayedThread = nil
					
					if Flag1 or IsWaitingOnUser or ClockTime1 == nil then return end
					local PROMPTSTALLSECONDS = ChatConstantsModule.PROMPT_STALL_SECONDS
					local PROMPTSTALLSECONDSDelta = PROMPTSTALLSECONDS - (os.clock() - ClockTime1)
					
					if PROMPTSTALLSECONDSDelta > 0 then
						scheduleStallCheck(PROMPTSTALLSECONDSDelta)
						
						return
					else
						reportStall(PROMPTSTALLSECONDS)
					end
				end)
			end,
			markActivity = function(p2)
				-- upvalues: ClockTime (ref), Flag1 (ref), ClockTime1 (ref), IsWaitingOnUser (ref), v1 (ref), ReportPromptFirstResponseLatencyModule (upval), Flag (ref), DelayedThread (ref), ChatConstantsModule (upval), scheduleStallCheck (copy), reportStall (copy)
				if ClockTime == nil or Flag1 then return end
				ClockTime1 = os.clock()
				IsWaitingOnUser = p2.isWaitingOnUser
				
				if p2.hasResponse and v1 == nil then
					local ClockTime2 = ClockTime
					local Largest: number = if ClockTime2 == nil then 0 else math.max(0, (math.round((os.clock() - ClockTime2) * 1000)))
					v1 = Largest
					ReportPromptFirstResponseLatencyModule(Largest, Flag)
				end
				if IsWaitingOnUser then
					if DelayedThread ~= nil then
						task.cancel(DelayedThread)
						DelayedThread = nil
						
						return
					end
				elseif DelayedThread == nil then
					DelayedThread = task.delay(ChatConstantsModule.PROMPT_STALL_SECONDS, function()
						-- upvalues: DelayedThread (upval), Flag1 (upval), IsWaitingOnUser (upval), ClockTime1 (upval), ChatConstantsModule (upval), scheduleStallCheck (upval), reportStall (upval)
						DelayedThread = nil
						
						if Flag1 or IsWaitingOnUser or ClockTime1 == nil then return end
						local PROMPTSTALLSECONDS = ChatConstantsModule.PROMPT_STALL_SECONDS
						local PROMPTSTALLSECONDSDelta = PROMPTSTALLSECONDS - (os.clock() - ClockTime1)
						
						if PROMPTSTALLSECONDSDelta > 0 then
							scheduleStallCheck(PROMPTSTALLSECONDSDelta)
							
							return
						else
							reportStall(PROMPTSTALLSECONDS)
						end
					end)
				end
			end,
			reportUserStop = function()
				-- upvalues: ClockTime (ref), Flag1 (ref), getLifecycleParameters (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), Callback (copy), DelayedThread (ref)
				if ClockTime == nil or Flag1 then return end
				local LifecycleParameters = getLifecycleParameters()
				
				if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
					LifecycleParameters.isInExperience = if game.GameId == 0 then "false" else "true"
				end
				SendBuildExperienceEventModule("SEND_PROMPT_STOPPED", Callback(), LifecycleParameters)
				Flag1 = true
				
				if DelayedThread ~= nil then
					task.cancel(DelayedThread)
					DelayedThread = nil
				end
			end,
			finish = function()
				-- upvalues: Flag1 (ref), DelayedThread (ref)
				Flag1 = true
				
				if DelayedThread ~= nil then
					task.cancel(DelayedThread)
					DelayedThread = nil
				end
			end,
			getLifecycleParameters = getLifecycleParameters
		}
	end
end