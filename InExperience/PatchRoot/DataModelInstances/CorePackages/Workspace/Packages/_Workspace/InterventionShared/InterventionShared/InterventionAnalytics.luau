-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("InterventionShared").Parent
local CryoModule = require(Parent.Cryo)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local Default = LoggingProtocolModule.default
local EventConfig = {
	EventContext = "InExperienceInterventionEvent",
	EventName = "InExperienceInterventionEvent",
	InterventionTypes = {
		Nudge = "INTERVENTION_CHAT_NUDGE",
		Timeout = "INTERVENTION_CHAT_TIMEOUT",
		PartyChatNudge = "INTERVENTION_PARTY_CHAT_NUDGE",
		PartyChatTimeout = "INTERVENTION_PARTY_CHAT_TIMEOUT",
		UFRNudge = "INTERVENTION_UFR_NUDGE",
		UFRTimeout = "INTERVENTION_UFR_TIMEOUT"
	},
	CounterNamespaceTypes = { PartyChat = "PartyChat" },
	EventTypes = {
		AppealClicked = "EVENT_APPEAL_CLICKED",
		CtaClicked = "EVENT_CTA_CLICKED",
		ModalAppeared = "EVENT_MODAL_APPEARED",
		ModalMessageReceived = "EVENT_MODAL_MESSAGE_RECEIVED",
		ToastMessageReceived = "EVENT_TOAST_MESSAGE_RECEIVED",
		NudgeToastAppeared = "EVENT_NUDGE_TOAST_APPEARED",
		NudgeToastDismissed = "EVENT_NUDGE_TOAST_DISMISSED",
		ChatAttemptToastAppeared = "EVENT_CHAT_ATTEMPT_TOAST_APPEARED",
		ChatAttemptToastDismissed = "EVENT_CHAT_ATTEMPT_TOAST_DISMISSED",
		DialogInterventionDismissSuccess = "EVENT_DIALOG_INTERVENTION_DISMISS_SUCCESS",
		DialogInterventionDismissFailed = "EVENT_DIALOG_INTERVENTION_DISMISS_FAILED",
		GetModerationDetailFailed = "EVENT_GET_MODERATION_DETAIL_FAILED"
	}
}
local Event = {
	eventName = EventConfig.EventName,
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	formatCustomFields = function(p1)
		-- upvalues: Players (copy), CryoModule (copy), EventConfig (copy)
		local EventType = p1.eventType
		local InterventionType = p1.interventionType
		local RenderedTimestamp = p1.renderedTimestamp
		local EventId = p1.eventId
		local Evidence = p1.evidence
		local Duration = p1.duration
		local Acknowledgeable = p1.acknowledgeable
		local UserId = Players and Players.LocalPlayer and Players.LocalPlayer.UserId or 0
		local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
		local JoinResult = {
			user_id = tostring(UserId),
			timestamp_milliseconds = tostring(UnixTimestampMillis),
			event_type = EventType,
			intervention_type = InterventionType,
			event_id = EventId,
			evidence = Evidence,
			timeout_duration_seconds = if Duration == nil then nil else tostring(Duration),
			placement = p1.placement
		}
		
		if Acknowledgeable ~= nil then
			JoinResult = CryoModule.Dictionary.join({ acknowledgeable = tostring(Acknowledgeable) }, JoinResult)
		end
		if p1.abuseVector ~= nil then
			JoinResult = CryoModule.Dictionary.join({ abuse_vector = p1.abuseVector }, JoinResult)
		end
		if EventType == EventConfig.EventTypes.CtaClicked or EventType == EventConfig.EventTypes.AppealClicked or EventType == EventConfig.EventTypes.NudgeToastDismissed or EventType == EventConfig.EventTypes.ChatAttemptToastDismissed then
			JoinResult = CryoModule.Dictionary.join({
				time_to_interact_seconds = tostring((UnixTimestampMillis - RenderedTimestamp) / 1000)
			}, JoinResult)
		end
		if EventType == EventConfig.EventTypes.DialogInterventionDismissFailed or EventType == EventConfig.EventTypes.GetModerationDetailFailed then
			JoinResult = CryoModule.Dictionary.join({ error = p1.error }, JoinResult)
		end
		return JoinResult
	end
}

local function v7(CounterSuffix)
	-- upvalues: LoggingProtocolModule (copy)
	return {
		counterSuffix = CounterSuffix,
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		formatCustomFields = function(p1)
			return {
				eventType = p1.eventType,
				interventionType = p1.interventionType,
				placement = p1.placement
			}
		end
	}
end

return {
	sendAnalyticsEvent = function(p1, p2)
		-- upvalues: Default (copy)
		local LoggingTypes = p1.loggingTypes
		
		if LoggingTypes.Event then
			local Event = LoggingTypes.Event
			local FormatCustomFieldsResult = Event.formatCustomFields(p2)
			Default:logRobloxTelemetryEvent({
				eventName = Event.eventName,
				backends = Event.backends,
				throttlingPercentage = p1.throttlingPercentage,
				lastUpdated = p1.lastUpdated,
				description = p1.description,
				links = p1.links
			}, Event.standardizedFields or {}, FormatCustomFieldsResult)
		end
		if LoggingTypes.Counter then
			local Counter = LoggingTypes.Counter
			Default:logRobloxTelemetryCounter({
				eventName = `Intervention.{p2.counterNamespace or "Unknown"}.{Counter.counterSuffix}`,
				backends = Counter.backends,
				throttlingPercentage = p1.throttlingPercentage,
				lastUpdated = p1.lastUpdated,
				description = p1.description,
				links = p1.links
			}, 1, (Counter.formatCustomFields(p2)))
		end
	end,
	Constants = EventConfig,
	TelemetryConfigs = {
		MessageReceived = {
			throttlingPercentage = 10000,
			description = "Intervention RTN message Received",
			loggingTypes = { Event = Event, Counter = v7("Message.Received") },
			lastUpdated = { 2025, 3, 25 }
		},
		DialogRendered = {
			throttlingPercentage = 10000,
			description = "Intervention Dialog Rendered",
			loggingTypes = { Event = Event, Counter = v7("Dialog.Rendered") },
			lastUpdated = { 2025, 3, 25 }
		},
		DialogCtaClicked = {
			throttlingPercentage = 10000,
			description = "Intervention Dialog CTA Clicked",
			loggingTypes = { Event = Event, Counter = v7("Dialog.Button.Cta") },
			lastUpdated = { 2025, 3, 25 }
		},
		DialogAppealClicked = {
			throttlingPercentage = 10000,
			description = "Intervention Dialog Appeal Clicked",
			loggingTypes = { Event = Event, Counter = v7("Dialog.Button.Appeal") },
			lastUpdated = { 2025, 3, 25 }
		},
		DialogInterventionDismissSuccess = {
			throttlingPercentage = 10000,
			description = "Intervention Dialog Intervention Dismiss Success",
			loggingTypes = { Event = Event },
			lastUpdated = { 2025, 10, 20 }
		},
		DialogInterventionDismissFailed = {
			throttlingPercentage = 10000,
			description = "Intervention Dialog Intervention Dismiss Failed",
			loggingTypes = { Event = Event },
			lastUpdated = { 2025, 10, 20 }
		},
		GetModerationDetailFailed = {
			throttlingPercentage = 10000,
			description = "Intervention Get Moderation Detail Failed",
			loggingTypes = { Event = Event },
			lastUpdated = { 2026, 3, 27 }
		}
	}
}