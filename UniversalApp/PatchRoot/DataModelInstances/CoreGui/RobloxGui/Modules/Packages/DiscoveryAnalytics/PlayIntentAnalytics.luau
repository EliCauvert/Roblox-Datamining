local DiscoveryEventErrorAnalyticsModule = require(script:FindFirstAncestor("DiscoveryAnalytics").Telemetry.DiscoveryEventErrorAnalytics)
local PlayIntentTelemetryModule = require(script.Parent.Generated.PlayIntentTelemetry)
local SendGamePlayIntentFunction = PlayIntentTelemetryModule.sendGamePlayIntent
local SendInvalidPlayIntentFunction = PlayIntentTelemetryModule.sendInvalidPlayIntent
local SendPlayButtonLoadingDurationFunction = PlayIntentTelemetryModule.sendPlayButtonLoadingDuration
local GamePlayIntentValidators = PlayIntentTelemetryModule.gamePlayIntentValidators
local InvalidPlayIntentValidators = PlayIntentTelemetryModule.invalidPlayIntentValidators
local PlayButtonLoadingDurationValidators = PlayIntentTelemetryModule.playButtonLoadingDurationValidators

return table.freeze({
	logGamePlayIntent = function(EventContext, p1)
		-- upvalues: GamePlayIntentValidators (copy), DiscoveryEventErrorAnalyticsModule (copy), SendGamePlayIntentFunction (copy)
		local GamePlayIntentValidator = GamePlayIntentValidators[EventContext]
		
		if GamePlayIntentValidator then
			local GamePlayIntentValidatorResult, GamePlayIntentValidatorResult2 = GamePlayIntentValidator(p1)
			
			if not GamePlayIntentValidatorResult then
				DiscoveryEventErrorAnalyticsModule.reportError("GamePlayIntentInvalidInterface", GamePlayIntentValidatorResult2)
			end
		else
			DiscoveryEventErrorAnalyticsModule.reportError("GamePlayIntentMissingInterface", `Missing interface for eventContext {EventContext} to type check gamePlayIntent event parameters`, { eventContext = EventContext })
		end
		local HttpService = game:GetService("HttpService")
		SendGamePlayIntentFunction(EventContext, p1, p1.interactionUuid or HttpService:GenerateGUID(false), p1.analyticsData)
	end,
	logInvalidPlayIntent = function(p2, p3)
		-- upvalues: InvalidPlayIntentValidators (copy), DiscoveryEventErrorAnalyticsModule (copy), SendInvalidPlayIntentFunction (copy)
		local DefaultResult, DefaultResult2 = InvalidPlayIntentValidators.Default(p3)
		
		if not DefaultResult then
			DiscoveryEventErrorAnalyticsModule.reportError("InvalidPlayIntentInvalidInterface", DefaultResult2)
		end
		SendInvalidPlayIntentFunction(p2, p3)
	end,
	logPlayButtonLoadingDuration = function(p2, p3)
		-- upvalues: PlayButtonLoadingDurationValidators (copy), DiscoveryEventErrorAnalyticsModule (copy), SendPlayButtonLoadingDurationFunction (copy)
		local DefaultResult, DefaultResult2 = PlayButtonLoadingDurationValidators.Default(p2)
		
		if not DefaultResult then
			DiscoveryEventErrorAnalyticsModule.reportError("PlayButtonLoadingDurationInvalidInterface", DefaultResult2)
		end
		SendPlayButtonLoadingDurationFunction(p3, p2)
	end
})