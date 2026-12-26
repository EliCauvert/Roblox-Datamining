-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local TelemetryService = game:GetService("TelemetryService")
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddPlaySessionId
}
local Data = {
	eventName = "PlayerSupportPromptAction",
	description = "Funnel events for the player support ticket prompt.",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("PlayerSupportPromptTelemetryThrottleHundredthsPercent", 10000),
	lastUpdated = { 2026, 9, 23 }
}
local Action = {
	Opened = "opened",
	Submitted = "submitted",
	Dismissed = "dismissed",
	ReportAbuseClicked = "report_abuse_clicked",
	EligibilityBlocked = "eligibility_blocked",
	ErrorShown = "error_shown",
	RejectionRetry = "rejection_retry",
	TicketResult = "ticket_result"
}
local TicketResult = {
	Submitted = "submitted",
	Failed = "failed",
	Rejected = "rejected"
}
local TicketCreationInfo = {
	TICKET_CREATION_SUBMITTED = TicketResult.Submitted,
	TICKET_CREATION_FAILED = TicketResult.Failed,
	TICKET_CREATION_TEXT_FILTER_ERROR = TicketResult.Rejected,
	TICKET_CREATION_GIBBERISH_ERROR = TicketResult.Rejected
}

local function fieldString(DescriptionLength): string --[[ Line: 75 | Recovered 3 calls inlined by the compiler ]]
	return if DescriptionLength == nil then "" else tostring(DescriptionLength)
end

local Module = {
	Action = Action,
	DismissMethod = { Escape = "escape", DialogClose = "dialog_close" },
	TicketResult = TicketResult,
	log = function(p1)
		-- upvalues: TelemetryService (ref), Data (copy), StandardizedFields (copy), fieldString (copy)
		pcall(function()
			-- upvalues: p1 (copy), TelemetryService (upval), Data (upval), StandardizedFields (upval), fieldString (upval)
			local ShareUserId = p1.shareUserId
			local FieldStringResult: string = fieldString(ShareUserId)
			local ShareUserIdRequired = p1.shareUserIdRequired
			local FieldStringResult1: string = fieldString(ShareUserIdRequired)
			local DescriptionLength = p1.descriptionLength
			local CustomFields = {
				action = p1.action,
				category = p1.category or "",
				share_user_id = FieldStringResult,
				share_user_id_required = FieldStringResult1,
				description_length = fieldString(DescriptionLength),
				dismiss_method = p1.dismissMethod or "",
				reason = p1.reason or "",
				result = p1.result or ""
			}
			
			if p1.repliesDisabled ~= nil then
				CustomFields.replies_disabled = tostring(p1.repliesDisabled)
			end
			TelemetryService:LogEvent(Data, {
				eventContext = "PlayerSupportPrompt",
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
	end
}

function Module.logTicketResult(Reason, p1)
	-- upvalues: TicketCreationInfo (copy), Module (copy), Action (copy)
	local TicketCreation = TicketCreationInfo[Reason]
	
	if TicketCreation then
		local p2 = p1 or {}
		Module.log({
			action = Action.TicketResult,
			result = TicketCreation,
			reason = Reason,
			category = p2.category,
			shareUserId = p2.shareUserId,
			descriptionLength = p2.descriptionLength
		})
	end
end

function Module.logUnavailableShown(Text: string)
	-- upvalues: TicketCreationInfo (copy), Action (copy), Module (copy)
	if not TicketCreationInfo[Text] then
		Module.log({
			action = if string.sub(Text, 1, 43) == "TICKET_CREATION_ELIGIBILITY_FAILURE_REASON_" then Action.EligibilityBlocked else Action.ErrorShown,
			reason = Text
		})
	end
end

function Module._setServicesForTesting(p1)
	-- upvalues: TelemetryService (ref)
	TelemetryService = p1
end

return Module