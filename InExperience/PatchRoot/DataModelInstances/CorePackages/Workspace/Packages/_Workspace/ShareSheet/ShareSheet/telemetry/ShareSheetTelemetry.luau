-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local TelemetryService = game:GetService("TelemetryService")
local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local _ = require(Parent.AppChat.GetExternalChatMessageSenderStore)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local _ = require(ShareSheet.Recipients.RecipientSource)
local GetElapsedTimeMsModule = require(ShareSheet.getElapsedTimeMs)
local EventIngest = LoggingProtocolModule.TelemetryBackends.EventIngest
local ShareSheetTelemetryThrottleHundredthsPercent = game:DefineFastInt("ShareSheetTelemetryThrottleHundredthsPercent", 10000)
local Data = {
	shareSheetOpened = {
		eventName = "shareSheetOpened",
		description = "Share sheet was opened",
		backends = { EventIngest },
		throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
		lastUpdated = { 2025, 7, 22 }
	},
	shareSheetLinkCopied = {
		eventName = "shareSheetLinkCopied",
		description = "Link was copied from share sheet",
		backends = { EventIngest },
		throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
		lastUpdated = { 2025, 7, 22 }
	},
	shareSheetMessageSent = {
		eventName = "shareSheetMessageSent",
		description = "Message was sent from share sheet",
		backends = { EventIngest },
		throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
		lastUpdated = { 2025, 7, 22 }
	},
	Lifecycle = {
		eventName = "shareSheetLifecycle",
		description = "Share sheet request lifecycle transitions",
		backends = { EventIngest },
		throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
		lastUpdated = { 2026, 8, 3 }
	},
	Interaction = {
		eventName = "shareSheetInteraction",
		description = "User interactions within the share sheet",
		backends = { EventIngest },
		throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
		lastUpdated = { 2026, 8, 3 }
	},
	MessageSendResult = {
		eventName = "shareSheetMessageSendResult",
		description = "Per-recipient share sheet message send results",
		backends = { EventIngest },
		throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
		lastUpdated = { 2026, 9, 8 }
	}
}
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddPlaySessionId,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local Data1 = {
	eventName = "shareSheetOpened",
	description = "Count of share sheet requests opened",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 8, 3 }
}
local Data2 = {
	eventName = "shareSheetClosed",
	description = "Count of share sheet requests closed",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 8, 3 }
}
local Data3 = {
	eventName = "shareSheetInteraction",
	description = "Count of share sheet interactions",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 8, 3 }
}
local Data4 = {
	eventName = "shareSheetMessageSendResult",
	description = "Count of per-recipient share sheet message send results",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 9, 8 }
}
local Data5 = {
	eventName = "shareSheetMessageSendResultDurationMs",
	description = "Duration in milliseconds from recipient send invocation to result",
	backends = { LoggingProtocolModule.TelemetryBackends.Stats },
	throttlingPercentage = ShareSheetTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 9, 8 }
}
local Module = {
	LifecycleType = { Open = "open", Close = "close" },
	CloseReason = {
		UserDismissed = "userDismissed",
		SendSuccess = "sendSuccess",
		Programmatic = "programmatic",
		Replaced = "replaced"
	},
	InteractionType = {
		CopyLink = "copyLink",
		NativeShare = "nativeShare",
		ConversationSelected = "conversationSelected",
		ConversationDeselected = "conversationDeselected",
		CustomMessageComposerFocused = "customMessageComposerFocused",
		CustomMessageSubmitted = "customMessageSubmitted",
		ViewMessage = "viewMessage"
	},
	ViewDestination = {
		Conversation = "conversation",
		ChatLanding = "chatLanding"
	},
	logShareSheetOpened = function(CustomFields)
		-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy)
		TelemetryService:LogEvent(Data.shareSheetOpened, {
			standardizedFields = StandardizedFields,
			customFields = CustomFields
		})
	end,
	logShareSheetLinkCopied = function(CustomFields)
		-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy)
		TelemetryService:LogEvent(Data.shareSheetLinkCopied, {
			standardizedFields = StandardizedFields,
			customFields = CustomFields
		})
	end,
	logShareSheetMessageSent = function(CustomFields)
		-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy)
		TelemetryService:LogEvent(Data.shareSheetMessageSent, {
			standardizedFields = StandardizedFields,
			customFields = CustomFields
		})
	end
}

function Module.logLifecycle(CustomFields)
	-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy), Module (copy), Data1 (copy), Data2 (copy)
	TelemetryService:LogEvent(Data.Lifecycle, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
	TelemetryService:LogCounter(if CustomFields.lifecycleType == Module.LifecycleType.Open then Data1 else Data2, {
		customFields = {
			context = CustomFields.context,
			closeReason = CustomFields.closeReason
		}
	}, 1)
end

function Module.logInteraction(CustomFields)
	-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy), Data3 (copy)
	TelemetryService:LogEvent(Data.Interaction, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
	TelemetryService:LogCounter(Data3, {
		customFields = {
			context = CustomFields.context,
			interactionType = CustomFields.interactionType
		}
	}, 1)
end

function Module.logMessageSendResult(CustomFields)
	-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy), Data5 (copy), Data4 (copy)
	TelemetryService:LogEvent(Data.MessageSendResult, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
	TelemetryService:LogStat(Data5, {
		customFields = {
			context = CustomFields.context,
			sendStatus = CustomFields.sendStatus,
			hasCustomMessage = CustomFields.hasCustomMessage
		}
	}, CustomFields.durationMs)
	TelemetryService:LogCounter(Data4, {
		customFields = {
			context = CustomFields.context,
			sendStatus = CustomFields.sendStatus,
			hasCustomMessage = CustomFields.hasCustomMessage
		}
	}, 1)
end

function Module.startMessageSendResult(p1)
	-- upvalues: Module (copy), GetElapsedTimeMsModule (copy)
	local ClockTime = os.clock()
	
	return function(p2)
		-- upvalues: Module (upval), p1 (copy), GetElapsedTimeMsModule (upval), ClockTime (copy)
		Module.logMessageSendResult({
			context = p1.context,
			recipientSource = p1.recipientSource,
			telemetryId = p1.telemetryId,
			requestedConversationId = p1.requestedConversationId,
			resolvedConversationId = p2.conversationId,
			sendStatus = p2.status,
			hasCustomMessage = p1.hasCustomMessage,
			durationMs = GetElapsedTimeMsModule(ClockTime)
		})
	end
end

return Module