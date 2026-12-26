-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("MomentsCommon").Parent.LoggingProtocol)
local Config = {
	eventName = "MomentsAnalyticsSkip",
	throttlingPercentage = 10000,
	description = "Counts schema-targeted moment-scoped analytics events skipped because the raw feedItemId was absent. Dimensioned by surface/reason/entry.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 9, 2 }
}

local function defaultEmit(p1, p2, p3)
	-- upvalues: LoggingProtocolModule (copy)
	LoggingProtocolModule.default:logRobloxTelemetryCounter(p1, p2, p3)
end

return function(Surface, Reason, p1, p2)
	-- upvalues: defaultEmit (copy), Config (copy)
	local Data = { surface = Surface, reason = Reason }
	
	if p1 then
		if p1.entry ~= nil then
			Data.entry = p1.entry
		end
		if p1.action ~= nil then
			Data.action = p1.action
		end
		if p1.parentEntity ~= nil then
			Data.parentEntity = p1.parentEntity
		end
	end;
	(p2 or defaultEmit)(Config, 1, Data)
end