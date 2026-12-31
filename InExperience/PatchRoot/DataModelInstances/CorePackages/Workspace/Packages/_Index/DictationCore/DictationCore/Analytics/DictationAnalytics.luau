local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local DictationCore = script:FindFirstAncestor("DictationCore")
local DictationModeModule = require(DictationCore.Dictation.DictationMode)
local DictationTriggerTypesModule = require(DictationCore.Dictation.DictationTriggerTypes)
local RequestMicPermissionModule = require(DictationCore.Dictation.requestMicPermission)
local RbxAnalyticsServiceExposePlaySessionIdEngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local Properties = {
	Surface = "surface",
	SttMode = "stt_mode",
	SttOutcome = "stt_outcome",
	EntryPoint = "entry_point",
	TriggerType = "trigger_type",
	Status = "status",
	Timestamp = "client_timestamp",
	PlaySessionId = "play_session_id",
	Success = "success",
	ErrorReason = "error_reason",
	LatencyMs = "latency_ms",
	CharCount = "char_count",
	FinalCharCount = "final_char_count",
	DurationSeconds = "duration_seconds",
	EditType = "edit_type",
	WasEdited = "was_edited",
	EditDistance = "edit_distance",
	TextStt = "text_stt",
	TextSent = "text_sent",
	TextSttTruncated = "text_stt_truncated",
	TextSentTruncated = "text_sent_truncated",
	DismissReason = "dismiss_reason",
	CanDeepLink = "can_deep_link"
}
local Counters = {
	Started = {
		eventName = "ExpChatDictationStarted",
		description = "A user initiated a dictation session from a dictation mic. customFields: surface, mode (standard/continuous), entry_point (tap/long_press).",
		links = "",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 12, 7 }
	},
	Ended = {
		eventName = "ExpChatDictationEnded",
		description = "A dictation recording session ended. Session-level only; continuous auto-chunk stops are excluded. customFields: surface, mode, reason (user_manual/time_up/auto_pause/safety_intervention/rate_limited/mic_stolen).",
		links = "",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 12, 7 }
	},
	VadStop = {
		eventName = "ExpChatDictationVadStop",
		description = "A standard-mode dictation recording ended early because the engine VAD finalized the utterance (end-of-speech detected) rather than the user tapping stop or the timer running out. customFields: surface, mode.",
		links = "",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 12, 7 }
	},
	Permission = {
		eventName = "ExpChatDictationPermission",
		description = "Microphone permission resolved for a dictation attempt. customFields: surface, mode, result (granted/denied/already_allowed).",
		links = "",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 12, 7 }
	},
	Transcription = {
		eventName = "ExpChatDictationTranscription",
		description = "A speech-to-text transcription completed for a dictation utterance. customFields: surface, mode, result (success/failure).",
		links = "",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 12, 7 }
	},
	SafetyReminder = {
		eventName = "ExpChatDictationSafetyReminder",
		description = "A continuous-dictation message came back fully text-filtered and the once-per-session \"use kind words\" reminder was requested. customFields: surface.",
		links = "",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 12, 7 }
	},
	MessageSent = {
		eventName = "ExpChatDictationMessageSent",
		description = "A message produced via dictation was sent. customFields: surface, mode.",
		links = "",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 12, 7 }
	}
}

local function _()
	-- upvalues: RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), RbxAnalyticsService (copy)
	return if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then RbxAnalyticsService:GetPlaySessionId() else ""
end

return {
	Events = {
		MicClick = "dictation_mic_click",
		PermissionPrompt = "dictation_permission_prompt",
		RecordingStart = "dictation_recording_start",
		RecordingStop = "dictation_recording_stop",
		VadStop = "dictation_vad_stop",
		TranscriptionDone = "transcription_done",
		TextEdit = "text_edit",
		MessageSent = "dictation_message_sent",
		FtuxShown = "dictation_ftux_shown",
		FtuxDismiss = "dictation_ftux_dismiss",
		MicToastShown = "dictation_mic_toast_shown",
		MicToastActivated = "dictation_mic_toast_activated",
		MicToastDismiss = "dictation_mic_toast_dismiss",
		SafetyReminderTriggered = "dictation_safety_reminder_triggered"
	},
	Properties = Properties,
	Modes = DictationModeModule,
	EntryPoints = { Tap = "tap", LongPress = "long_press" },
	TriggerTypes = DictationTriggerTypesModule,
	PermissionStatuses = RequestMicPermissionModule.PermissionStatus,
	EditTypes = {
		Addition = "addition",
		Deletion = "deletion",
		FullClear = "full_clear",
		Mixed = "mixed"
	},
	Outcomes = { Full = "stt_full", Partial = "stt_partial" },
	DismissReasons = {
		Visibility = "visibility",
		UserInteraction = "user_interaction"
	},
	Counters = Counters,
	createDictationAnalytics = function(p1)
		-- upvalues: Properties (copy), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), RbxAnalyticsService (copy), Counters (copy)
		local Sink = p1.sink
		local Surface = p1.surface
		
		local function _(p2, p3)
			-- upvalues: Surface (copy), Sink (copy)
			p3.surface = Surface
			Sink.logCounter(p2, p3)
		end
		
		return {
			surface = Surface,
			fire = function(p2, Tbl)
				-- upvalues: Properties (upval), Surface (copy), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (upval), RbxAnalyticsService (upval), Sink (copy)
				local Copy = if Tbl then table.clone(Tbl) else {}
				Copy[Properties.Surface] = Surface
				Copy[Properties.PlaySessionId] = if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then RbxAnalyticsService:GetPlaySessionId() else ""
				
				if Copy[Properties.Timestamp] == nil then
					Copy[Properties.Timestamp] = os.clock()
				end
				Sink.fire(p2, Copy)
			end,
			reportStartedCounter = function(Mode, Entry_point)
				-- upvalues: Counters (upval), Surface (copy), Sink (copy)
				Sink.logCounter(Counters.Started, {
					mode = Mode,
					entry_point = Entry_point,
					surface = Surface
				})
			end,
			reportEndedCounter = function(Mode, Reason)
				-- upvalues: Counters (upval), Surface (copy), Sink (copy)
				Sink.logCounter(Counters.Ended, { mode = Mode, reason = Reason, surface = Surface })
			end,
			reportVadStopCounter = function(Mode)
				-- upvalues: Counters (upval), Surface (copy), Sink (copy)
				Sink.logCounter(Counters.VadStop, { mode = Mode, surface = Surface })
			end,
			reportPermissionCounter = function(Mode, Result)
				-- upvalues: Counters (upval), Surface (copy), Sink (copy)
				Sink.logCounter(Counters.Permission, { mode = Mode, result = Result, surface = Surface })
			end,
			reportTranscriptionCounter = function(p2, p3)
				-- upvalues: Counters (upval), Surface (copy), Sink (copy)
				Sink.logCounter(Counters.Transcription, {
					mode = p2 or "unknown",
					result = if p3 then "success" else "failure",
					surface = Surface
				})
			end,
			reportMessageSentCounter = function(Mode)
				-- upvalues: Counters (upval), Surface (copy), Sink (copy)
				Sink.logCounter(Counters.MessageSent, { mode = Mode, surface = Surface })
			end,
			reportSafetyReminderCounter = function()
				-- upvalues: Counters (upval), Surface (copy), Sink (copy)
				Sink.logCounter(Counters.SafetyReminder, { surface = Surface })
			end
		}
	end
}