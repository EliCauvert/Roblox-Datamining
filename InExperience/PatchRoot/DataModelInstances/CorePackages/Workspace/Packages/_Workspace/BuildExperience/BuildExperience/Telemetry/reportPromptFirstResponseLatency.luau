-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildExperiencePromptFirstResponseMsThrottleHundredthsPercentModule = require(BuildExperience.Flags.FIntBuildExperiencePromptFirstResponseMsThrottleHundredthsPercent)
local SendBuildExperienceStatModule = require(BuildExperience.Telemetry.sendBuildExperienceStat)
local Config = {
	eventName = "buildExperiencePromptFirstResponseMs",
	description = "Milliseconds from sending a Build chat prompt to its first visible response (agent text or tool activity), including backend retries.",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2026, 10, 8 }
}

return function(Value: number, Stalled)
	-- upvalues: SendBuildExperienceStatModule (copy), Config (copy), FIntBuildExperiencePromptFirstResponseMsThrottleHundredthsPercentModule (copy)
	SendBuildExperienceStatModule({
		config = Config,
		sampleHundredthsPercent = FIntBuildExperiencePromptFirstResponseMsThrottleHundredthsPercentModule,
		value = math.max(0, (math.round(Value))),
		customFields = { stalled = Stalled }
	})
end