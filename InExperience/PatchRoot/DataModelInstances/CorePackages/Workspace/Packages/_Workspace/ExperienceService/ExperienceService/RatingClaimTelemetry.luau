-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.GameProtocolTypes)
local Config = {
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
local Module = { TelemetryService = game:GetService("TelemetryService") }

function Module.report(Tbl, p1)
	-- upvalues: HttpService (copy), Module (copy), Config (copy)
	if Tbl.showedMaturityRating ~= true then
		return Tbl
	end
	local JoinAttemptId = Tbl.joinAttemptId
	
	if JoinAttemptId == nil then
		JoinAttemptId = string.lower(HttpService:GenerateGUID(false))
		Tbl = table.clone(Tbl)
		Tbl.joinAttemptId = JoinAttemptId
	end
	local TelemetryService = Module.TelemetryService
	TelemetryService:LogCounter(Config.ClaimCounter, { customFields = { source = p1 or "none" } }, 1)
	TelemetryService:LogEvent(Config.ClaimEvent, {
		customFields = {
			joinAttemptId = JoinAttemptId,
			source = p1 or "none",
			placeId = tostring(Tbl.placeId or "")
		}
	})
	
	return Tbl
end

return Module