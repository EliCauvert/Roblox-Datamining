local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.GameProtocolTypes)
local config = {
	ClaimCounter = {
		eventName = "GameJoinRatingClaim",
		description = "Experience launches that claimed showedMaturityRating, by launch source",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 11, 16 }
	},
	ClaimEvent = {
		eventName = "gameJoinRatingClaim",
		throttlingPercentage = 10000,
		description = "Experience launch that claimed showedMaturityRating, keyed by joinAttemptId",
		backends = { "EventIngest" },
		lastUpdated = { 2026, 11, 16 }
	}
}
local RatingClaimTelemetryModule = { TelemetryService = game:GetService("TelemetryService") }

function RatingClaimTelemetryModule.report(Tbl, p1)
	-- upvalues: HttpService (copy), RatingClaimTelemetryModule (copy), config (copy)
	if Tbl.showedMaturityRating ~= true then
		return Tbl
	end
	local JoinAttemptId = Tbl.joinAttemptId
	
	if JoinAttemptId == nil then
		JoinAttemptId = string.lower(HttpService:GenerateGUID(false))
		Tbl = table.clone(Tbl)
		Tbl.joinAttemptId = JoinAttemptId
	end
	local TelemetryService = RatingClaimTelemetryModule.TelemetryService
	TelemetryService:LogCounter(config.ClaimCounter, { customFields = { source = p1 or "none" } }, 1)
	TelemetryService:LogEvent(config.ClaimEvent, {
		customFields = {
			joinAttemptId = JoinAttemptId,
			source = p1 or "none",
			placeId = tostring(Tbl.placeId or "")
		}
	})
	
	return Tbl
end

return RatingClaimTelemetryModule