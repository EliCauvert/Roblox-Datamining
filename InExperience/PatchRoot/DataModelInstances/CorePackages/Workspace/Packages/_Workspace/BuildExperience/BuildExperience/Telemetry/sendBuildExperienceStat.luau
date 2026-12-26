-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local TelemetryService = game:GetService("TelemetryService")
local ShouldSampleHundredthsPercentModule = require(script:FindFirstAncestor("BuildExperience").Telemetry.shouldSampleHundredthsPercent)

return function(p1)
	-- upvalues: ShouldSampleHundredthsPercentModule (copy), TelemetryService (copy)
	local SampleHundredthsPercent = p1.sampleHundredthsPercent
	
	if not SampleHundredthsPercent or ShouldSampleHundredthsPercentModule(SampleHundredthsPercent) then
		TelemetryService:LogStat(p1.config, { customFields = p1.customFields }, p1.value)
	end
end