local HttpService = game:GetService("HttpService")
local BuildUI = script:FindFirstAncestor("BuildUI")
local SafeFlagsModule = require(BuildUI.Parent.SafeFlags)
local CASDataHydrationModule = require(BuildUI.CASDataHydration)
local _ = require(script.Parent.types)
local ChatOpenTelemetry = CASDataHydrationModule.chatOpenTelemetry
local BuildExperienceEventThrottleHundredthsPercent = SafeFlagsModule.createGetFInt("BuildExperienceEventThrottleHundredthsPercent", 0)
local BuildExperiencePromptFirstResponseMsThrottleHundredthsPercent = SafeFlagsModule.createGetFInt("BuildExperiencePromptFirstResponseMsThrottleHundredthsPercent", 10000)
local BuildExperienceTurnActivityGapMsThrottleHundredthsPercent = SafeFlagsModule.createGetFInt("BuildExperienceTurnActivityGapMsThrottleHundredthsPercent", 0)
local BuildChatMarkdownErrorThrottleHundredthsPercent = SafeFlagsModule.createGetFInt("BuildChatMarkdownErrorThrottleHundredthsPercent", 0)
local AgentTurnFeedbackEventThrottleHundredthsPercent = SafeFlagsModule.createGetFInt("AgentTurnFeedbackEventThrottleHundredthsPercent", 0)

local function _()
	local Success, Result = pcall(function()
		return game:GetService("TelemetryService")
	end)
	
	return if Success then Result else nil
end

local _ = function(p1: number, Callback): boolean
	return p1 > 0 and (p1 >= 10000 or Callback(1, 10000) <= p1)
end

local _ = function(p1, p2)
	if p2 == nil then return end
	p1.elapsedMs = p2.elapsedMs
	p1.receivedResponse = p2.receivedResponse
	p1.stalled = p2.stalled
	
	if p2.firstResponseMs ~= nil then
		p1.firstResponseMs = p2.firstResponseMs
	end
end

return function(p1)
	-- upvalues: BuildExperienceEventThrottleHundredthsPercent (copy), BuildChatMarkdownErrorThrottleHundredthsPercent (copy), AgentTurnFeedbackEventThrottleHundredthsPercent (copy), BuildExperiencePromptFirstResponseMsThrottleHundredthsPercent (copy), BuildExperienceTurnActivityGapMsThrottleHundredthsPercent (copy), ChatOpenTelemetry (copy), HttpService (copy)
	local P3 = p1 or {}
	local TelemetryService = P3.telemetryService
	
	if not TelemetryService then
		local Success, Result = pcall(function()
			return game:GetService("TelemetryService")
		end)
		TelemetryService = if Success then Result else nil
	end
	local RandomRoll = P3.randomRoll or math.random
	local ExtraParameters = P3.extraParameters
	local config = {
		description = "Client events for Build chat open/session linking, prompt send lifecycle (start, received, stalled, stopped, failure, dropped messages), and turn work activity.",
		eventName = P3.eventName or "buildExperienceEvent",
		backends = { "Points", "EventIngest" },
		throttlingPercentage = if P3.eventThrottleHundredthsPercent == nil then BuildExperienceEventThrottleHundredthsPercent() else P3.eventThrottleHundredthsPercent,
		lastUpdated = { 2026, 12, 2 }
	}
	local config1 = {
		description = "Milliseconds from sending a Build chat prompt to its first visible response (agent text or tool activity), including backend retries.",
		eventName = P3.firstResponseStatName or "buildExperiencePromptFirstResponseMs",
		backends = { "RobloxTelemetryStat" },
		lastUpdated = { 2026, 10, 8 }
	}
	local config2 = {
		description = "Milliseconds between visible chat-turn UI updates during a live CAS turn.",
		eventName = P3.turnActivityGapStatName or "buildExperienceTurnActivityGapMs",
		backends = { "RobloxTelemetryStat" },
		lastUpdated = { 2026, 6, 30 }
	}
	local config3 = {
		eventName = "buildChatMarkdownError",
		description = "Markdown rendering error reported by BuildUI MarkdownMessageView.",
		backends = { "EventIngest" },
		throttlingPercentage = BuildChatMarkdownErrorThrottleHundredthsPercent(),
		lastUpdated = { 2026, 12, 2 }
	}
	local config4 = {
		eventName = "agentTurnFeedback",
		description = "Fires when a user interacts with an agent turn (thumbs up, thumbs down, copy, or revert).",
		backends = { "Points", "EventIngest" },
		throttlingPercentage = AgentTurnFeedbackEventThrottleHundredthsPercent(),
		lastUpdated = { 2026, 12, 18 }
	}
	local FirstResponseSampleHundredthsPercent = P3.firstResponseSampleHundredthsPercent or BuildExperiencePromptFirstResponseMsThrottleHundredthsPercent
	local TurnActivityGapSampleHundredthsPercent = P3.turnActivityGapSampleHundredthsPercent or BuildExperienceTurnActivityGapMsThrottleHundredthsPercent
	
	local function logEvent(EventType, p2, Input)
		-- upvalues: TelemetryService (copy), ExtraParameters (copy), ChatOpenTelemetry (upval), config (copy), HttpService (upval)
		if TelemetryService == nil then return end
		local Input1 = Input
		
		if ExtraParameters ~= nil or p2.application ~= nil then
			local T = if ExtraParameters == nil then {} else table.clone(ExtraParameters)
			
			if p2.application ~= nil then
				T.application = p2.application
			end
			if Input ~= nil then
				for i, value in Input do
					T[i] = value
				end
			end
			Input1 = T
		end
		local ResolveEventIdsResult, ResolveEventIdsResult2 = ChatOpenTelemetry.resolveEventIds(p2.chatOpenId, p2.sessionId, p2.universeId)
		TelemetryService:LogEvent(config, {
			standardizedFields = { "addUserId", "addSessionId" },
			customFields = {
				eventType = EventType,
				universeId = p2.universeId,
				placeId = p2.placeId,
				conversationId = p2.sessionId or ResolveEventIdsResult2,
				messageId = p2.messageId,
				turnId = p2.turnId,
				chatOpenId = ResolveEventIdsResult,
				parameters = if Input1 == nil then nil else HttpService:JSONEncode(Input1)
			}
		})
	end
	
	local function logStat(Config, p3: number, Value: number, CustomFields)
		-- upvalues: TelemetryService (copy), RandomRoll (copy)
		if TelemetryService == nil then return end
		if p3 > 0 and (p3 >= 10000 or p3 >= RandomRoll(1, 10000)) then
			TelemetryService:LogStat(Config, { customFields = CustomFields }, (math.max(0, (math.round(Value)))))
			
			return
		end
	end
	
	return {
		onChatOpen = function(p3, p4)
			-- upvalues: logEvent (copy)
			logEvent("CHAT_OPEN", p3, p4)
		end,
		onChatSessionLinked = function(p3)
			-- upvalues: logEvent (copy)
			logEvent("CHAT_SESSION_LINKED", p3, nil)
		end,
		onPromptStart = function(p3)
			-- upvalues: logEvent (copy)
			logEvent("SEND_PROMPT_START", p3, nil)
		end,
		onPromptReceived = function(p3, p4)
			-- upvalues: logEvent (copy)
			logEvent("SEND_PROMPT_RECIEVED", {
				application = p3.application,
				universeId = p3.universeId,
				placeId = p3.placeId,
				sessionId = p3.sessionId,
				turnId = if p4 == nil then p3.turnId else p4,
				messageId = p3.messageId,
				chatOpenId = p3.chatOpenId
			}, nil)
		end,
		onPromptAccepted = function(p3)
			-- upvalues: logEvent (copy)
			logEvent("SEND_PROMPT_RECIEVED", p3, nil)
		end,
		onPromptStalled = function(p3, p4)
			-- upvalues: logEvent (copy)
			local config = {
				stage = p4.stage,
				idleMs = tostring(p4.idleMs),
				thresholdSeconds = tostring(p4.thresholdSeconds)
			}
			local Lifecycle = p4.lifecycle
			
			if Lifecycle ~= nil then
				config.elapsedMs = Lifecycle.elapsedMs
				config.receivedResponse = Lifecycle.receivedResponse
				config.stalled = Lifecycle.stalled
				
				if Lifecycle.firstResponseMs ~= nil then
					config.firstResponseMs = Lifecycle.firstResponseMs
				end
			end
			logEvent("SEND_PROMPT_STALLED", p3, config)
		end,
		onPromptFirstResponseLatency = function(p3, Stalled)
			-- upvalues: logStat (copy), config1 (copy), FirstResponseSampleHundredthsPercent (copy)
			logStat(config1, FirstResponseSampleHundredthsPercent(), p3, { stalled = Stalled })
		end,
		onPromptFailed = function(p3, p4, p5)
			-- upvalues: logEvent (copy)
			local config = { isContentPolicy = tostring(p4.isContentPolicy) }
			
			if p4.errorCode ~= nil then
				config.errorCode = tostring(p4.errorCode)
			end
			if p4.outOfCreditsReason ~= nil then
				config.outOfCreditsReason = p4.outOfCreditsReason
			end
			if p4.setupStage ~= nil then
				config.setupStage = p4.setupStage
			end
			if p4.requestFailure ~= nil then
				config.failureKind = p4.requestFailure.kind
				
				if p4.requestFailure.httpStatusCode ~= nil then
					config.httpStatusCode = tostring(p4.requestFailure.httpStatusCode)
				end
			end
			if p4.errorCopyKey ~= nil then
				config.errorCopyKey = p4.errorCopyKey
			end
			if p5 ~= nil then
				config.elapsedMs = p5.elapsedMs
				config.receivedResponse = p5.receivedResponse
				config.stalled = p5.stalled
				
				if p5.firstResponseMs ~= nil then
					config.firstResponseMs = p5.firstResponseMs
				end
			end
			logEvent("SEND_PROMPT_FAILED", p3, config)
		end,
		onAgentTurnFailed = function(p3, p4, p5, p6)
			-- upvalues: logEvent (copy)
			local config = { status = p4.status }
			
			if p4.stopReason ~= nil then
				config.stopReason = p4.stopReason
			end
			if p4.errorCode ~= nil then
				config.errorCode = tostring(p4.errorCode)
			end
			if p5 then
				config.isResumedTurn = "true"
			end
			if p6 ~= nil then
				config.elapsedMs = p6.elapsedMs
				config.receivedResponse = p6.receivedResponse
				config.stalled = p6.stalled
				
				if p6.firstResponseMs ~= nil then
					config.firstResponseMs = p6.firstResponseMs
				end
			end
			logEvent("AGENT_TURN_FAILED", p3, config)
		end,
		onPromptStopped = function(p3, p4, p5)
			-- upvalues: logEvent (copy)
			local t = {}
			
			if p4 then
				t.isResumedTurn = "true"
			end
			if p5 ~= nil then
				t.elapsedMs = p5.elapsedMs
				t.receivedResponse = p5.receivedResponse
				t.stalled = p5.stalled
				
				if p5.firstResponseMs ~= nil then
					t.firstResponseMs = p5.firstResponseMs
				end
			end
			logEvent("SEND_PROMPT_STOPPED", p3, t)
		end,
		onDroppedChatMessage = function(p3, MessageId, p4)
			-- upvalues: logEvent (copy)
			local config = {
				application = p3.application,
				universeId = p3.universeId,
				placeId = p3.placeId,
				sessionId = p3.sessionId,
				turnId = p3.turnId,
				messageId = MessageId,
				chatOpenId = p3.chatOpenId
			}
			local v1 = nil
			
			if p4 ~= nil then
				local config1 = {
					pollTrigger = p4.pollTrigger,
					appliedFromThisPoll = tostring(p4.appliedFromThisPoll)
				}
				
				if p4.priorSequenceId ~= nil then
					config1.priorSequenceId = tostring(p4.priorSequenceId)
				end
				v1 = config1
			end
			logEvent("DROPPED_CHAT_MESSAGE", config, v1)
		end,
		onTurnActivityGap = function(p3, IsFirstActivity, UniverseId)
			-- upvalues: logStat (copy), config2 (copy), TurnActivityGapSampleHundredthsPercent (copy)
			logStat(config2, TurnActivityGapSampleHundredthsPercent(), p3, {
				universeId = UniverseId,
				isFirstActivity = IsFirstActivity
			})
		end,
		onTurnWorkToggle = function(p3, p4)
			-- upvalues: logEvent (copy)
			local config = {
				target = p4.target,
				expanded = tostring(p4.expanded),
				whileRunning = tostring(p4.whileRunning),
				stepCount = tostring(p4.stepCount)
			}
			
			if p4.stepIndex ~= nil then
				config.stepIndex = tostring(p4.stepIndex)
			end
			logEvent("TURN_WORK_TOGGLE", p3, config)
		end,
		onTurnWorkOpenTime = function(p3, p4)
			-- upvalues: logEvent (copy)
			local config = {
				target = p4.target,
				openMs = tostring(p4.openMs),
				whileRunning = tostring(p4.whileRunning)
			}
			
			if p4.stepIndex ~= nil then
				config.stepIndex = tostring(p4.stepIndex)
			end
			logEvent("TURN_WORK_OPEN_TIME", p3, config)
		end,
		onTurnWorkFinished = function(p3, p4)
			-- upvalues: logEvent (copy)
			local config = {
				completed = tostring(p4.completed),
				outcome = tostring(p4.outcome),
				turnMs = tostring(p4.turnMs),
				foregroundMs = tostring(p4.foregroundMs),
				backgroundMs = tostring(p4.backgroundMs),
				backgroundCount = tostring(p4.backgroundCount),
				stepCount = tostring(p4.stepCount),
				headerExpanded = tostring(p4.headerExpanded),
				headerToggleCount = tostring(p4.headerToggleCount),
				stepToggleCount = tostring(p4.stepToggleCount)
			}
			
			if p4.titleHeading ~= nil then
				config.titleHeading = tostring(p4.titleHeading)
			end
			if p4.titleSummary ~= nil then
				config.titleSummary = tostring(p4.titleSummary)
			end
			if p4.titleFallback ~= nil then
				config.titleFallback = tostring(p4.titleFallback)
			end
			if p4.titleFailed ~= nil then
				config.titleFailed = tostring(p4.titleFailed)
			end
			if p4.titleAskedUser ~= nil then
				config.titleAskedUser = tostring(p4.titleAskedUser)
			end
			if p4.fallbackTools ~= nil then
				config.fallbackTools = p4.fallbackTools
			end
			logEvent("TURN_WORK_FINISHED", p3, config)
		end,
		onMarkdownError = P3.onMarkdownError or function(p3, p4, p5)
			-- upvalues: TelemetryService (copy), config3 (copy)
			if TelemetryService ~= nil then
				TelemetryService:LogEvent(config3, {
					standardizedFields = { "addUserId", "addSessionId" },
					customFields = {
						application = p3.application,
						universeId = p3.universeId,
						placeId = p3.placeId,
						conversationId = p3.sessionId,
						turnId = p3.turnId,
						markdownLength = #p4,
						errorMessage = tostring(p5)
					}
				})
				
				return
			end
		end,
		onAgentTurnFeedback = function(p3, Action, p4)
			-- upvalues: TelemetryService (copy), config4 (copy)
			if TelemetryService ~= nil then
				TelemetryService:LogEvent(config4, {
					customFields = {
						action = Action,
						application = p3.application,
						universeid = p4.universeId or p3.universeId,
						placeid = p4.placeId or p3.placeId,
						sessionid = p4.sessionId or p3.sessionId,
						sequenceId = p4.sequenceId,
						turnId = p4.turnId or p3.turnId
					}
				})
				
				return
			end
		end
	}
end