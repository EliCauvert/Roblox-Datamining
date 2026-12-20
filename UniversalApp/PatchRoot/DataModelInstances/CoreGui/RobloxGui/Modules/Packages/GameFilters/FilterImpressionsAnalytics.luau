local FilterImpressionsTelemetryModule = require(script.Parent.Generated.FilterImpressionsTelemetry)
local GameFiltersErrorsModule = require(script.Parent.Generated.GameFiltersErrors)
local SendFilterImpressionsFunction = FilterImpressionsTelemetryModule.sendFilterImpressions
local FilterImpressionsValidators = FilterImpressionsTelemetryModule.filterImpressionsValidators

local function _(p1)
	-- upvalues: GameFiltersErrorsModule (copy)
	GameFiltersErrorsModule.report("mutedError", p1 or "mutedError", { muted = true })
end

return {
	logFilterImpressions = function(p1, p2)
		-- upvalues: FilterImpressionsValidators (copy), GameFiltersErrorsModule (copy), SendFilterImpressionsFunction (copy)
		local FilterImpressionsValidator = FilterImpressionsValidators[p1]
		
		if FilterImpressionsValidator then
			local FilterImpressionsValidatorResult, FilterImpressionsValidatorResult2 = FilterImpressionsValidator(p2)
			
			if not FilterImpressionsValidatorResult then
				GameFiltersErrorsModule.report("mutedError", FilterImpressionsValidatorResult2 or "mutedError", { muted = true })
			end
		else
			GameFiltersErrorsModule.report("mutedError", string.format("Missing interface for eventContext %s to type check filterImpressions event parameters", p1) or "mutedError", { muted = true })
		end
		SendFilterImpressionsFunction(p1, p2)
	end
}