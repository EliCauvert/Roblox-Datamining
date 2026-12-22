local Parent = script:FindFirstAncestor("Squads").Parent
local config = {
	eventName = "squadExperienceInviteApiCall",
	throttlingPercentage = 10000,
	description = "The create experience invite request finished: success with the invite id, or failure with its error message and status, with the party's members.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 14 })
}
local config1 = {
	eventName = "squadExperienceInviteImpression",
	throttlingPercentage = 10000,
	description = "An experience invite toast was shown to the user.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 14 })
}
local config2 = {
	eventName = "squadExperienceInviteStateChange",
	throttlingPercentage = 10000,
	description = "The state of the party's experience invite changed (Active, Reserving, ReservationSuccessful and the end states), with the join attempt id when a lobby session starts.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 14 })
}
local config3 = {
	eventName = "squadPromptResponded",
	throttlingPercentage = 10000,
	description = "The user answered a squad prompt (the error or invited-to-experience dialog): confirm or cancel.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 14 })
}
local config4 = {
	eventName = "squadToastActions",
	throttlingPercentage = 10000,
	description = "The user acted on, or an experience invite toast reached, a toast state: accept, dismiss, decline, cancel, expired or slots full.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 14 })
}
local config5 = {
	eventName = "squadVoteApiCall",
	throttlingPercentage = 10000,
	description = "A vote on the experience invite finished: the vote type and success or the failure.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 14 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen3 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen4 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen5 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	sendSquadExperienceInviteApiCall = function(CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = "squads",
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendSquadExperienceInviteImpression = function(CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, {
			eventContext = "squads",
			standardizedFields = Frozen1,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendSquadExperienceInviteStateChange = function(CustomFields)
		-- upvalues: Parent (copy), config2 (copy), Frozen2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config2, {
			eventContext = "squads",
			standardizedFields = Frozen2,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendSquadPromptResponded = function(CustomFields)
		-- upvalues: Parent (copy), config3 (copy), Frozen3 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config3, {
			eventContext = "squads",
			standardizedFields = Frozen3,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendSquadToastActions = function(CustomFields)
		-- upvalues: Parent (copy), config4 (copy), Frozen4 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config4, {
			eventContext = "squads",
			standardizedFields = Frozen4,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendSquadVoteApiCall = function(CustomFields)
		-- upvalues: Parent (copy), config5 (copy), Frozen5 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config5, {
			eventContext = "squads",
			standardizedFields = Frozen5,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		squadExperienceInviteApiCall = "squadExperienceInviteApiCall",
		squadExperienceInviteImpression = "squadExperienceInviteImpression",
		squadExperienceInviteStateChange = "squadExperienceInviteStateChange",
		squadPromptResponded = "squadPromptResponded",
		squadToastActions = "squadToastActions",
		squadVoteApiCall = "squadVoteApiCall"
	})
})