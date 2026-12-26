-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local LoggingProtocolModule = require(MomentsCommon.Parent.LoggingProtocol)
local FFlagMomentsCreationMusicSearchCountTelemetryModule = require(MomentsCommon.Flags.FFlagMomentsCreationMusicSearchCountTelemetry)
local Config = {
	eventName = "MomentsCreationMusicSearchRawCount",
	links = "",
	description = "Music-search result count BEFORE the creation-flow ISRC/RecordingCode filter (post creator-filter). Aggregated to p50/p95/p99; compare against MomentsCreationMusicSearchFilteredCount to see the filter drop. Dimensioned by queryPresent.",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2026, 8, 27 }
}
local Config1 = {
	eventName = "MomentsCreationMusicSearchFilteredCount",
	links = "",
	description = "Music-search result count AFTER the creation-flow ISRC/RecordingCode filter (tracks shown to the user). Aggregated to p50/p95/p99; compare against MomentsCreationMusicSearchRawCount to see the filter drop. Dimensioned by queryPresent.",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2026, 8, 27 }
}

local function defaultEmit(p1, p2, p3)
	-- upvalues: LoggingProtocolModule (copy)
	LoggingProtocolModule.default:logRobloxTelemetryStat(p1, p2, p3)
end

return function(p1, p2, p3, p4)
	-- upvalues: FFlagMomentsCreationMusicSearchCountTelemetryModule (copy), defaultEmit (copy), Config (copy), Config1 (copy)
	if FFlagMomentsCreationMusicSearchCountTelemetryModule then
		local Data = { queryPresent = tostring(p3.queryPresent) }
		local p5 = p4 or defaultEmit
		pcall(p5, Config, p1, Data)
		pcall(p5, Config1, p2, Data)
	end
end