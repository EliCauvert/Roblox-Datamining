-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local TelemetryService = game:GetService("TelemetryService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local SharedFlagsModule = require(BuildExperience.Parent.SharedFlags)
local SendBuildExperienceStatModule = require(BuildExperience.Telemetry.sendBuildExperienceStat)
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlagsModule.FFlagBuildExperiencePromptFailureTelemetry
game:DefineFastInt("BuildExperienceTurnActivityGapMsThrottleHundredthsPercent", 0)
local Config = {
	eventName = "buildExperienceTurnActivityGapMs",
	description = "Milliseconds between visible chat-turn UI updates during a live CAS turn.",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2026, 6, 30 }
}

local function shouldSample(BuildExperienceTurnActivityGapMsThrottleHundredthsPercentFastInt: number): boolean --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	return not (BuildExperienceTurnActivityGapMsThrottleHundredthsPercentFastInt <= 0) and (BuildExperienceTurnActivityGapMsThrottleHundredthsPercentFastInt >= 10000 or math.random(1, 10000) <= BuildExperienceTurnActivityGapMsThrottleHundredthsPercentFastInt)
end

return {
	log = function(Value: number, IsFirstActivity, UniverseId)
		-- upvalues: FFlagBuildExperiencePromptFailureTelemetry (copy), SendBuildExperienceStatModule (copy), Config (copy), TelemetryService (copy), shouldSample (copy)
		if FFlagBuildExperiencePromptFailureTelemetry then
			SendBuildExperienceStatModule({
				config = Config,
				sampleHundredthsPercent = game:GetFastInt("BuildExperienceTurnActivityGapMsThrottleHundredthsPercent"),
				value = math.max(0, (math.round(Value))),
				customFields = {
					universeId = UniverseId,
					isFirstActivity = IsFirstActivity
				}
			})
			
			return
		end
		local BuildExperienceTurnActivityGapMsThrottleHundredthsPercentFastInt: number = game:GetFastInt("BuildExperienceTurnActivityGapMsThrottleHundredthsPercent")
		
		if shouldSample(BuildExperienceTurnActivityGapMsThrottleHundredthsPercentFastInt) then
			TelemetryService:LogStat(Config, {
				customFields = {
					universeId = UniverseId,
					isFirstActivity = IsFirstActivity
				}
			}, (math.max(0, (math.floor(Value + 0.5)))))
		end
	end,
	TurnActivityGapStatConfig = Config
}