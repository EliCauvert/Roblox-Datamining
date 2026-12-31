local BuildExperience = script:FindFirstAncestor("BuildExperience")
local NumberLocalization = require(BuildExperience.Parent.Localization).NumberLocalization
local AnalyticsKeysModule = require(BuildExperience.Analytics.AnalyticsKeys)
local RoundToDecimalsModule = require(BuildExperience.Analytics.roundToDecimals)

local function _(Value: number)
	-- upvalues: RoundToDecimalsModule (copy)
	return RoundToDecimalsModule(math.abs(Value) * 60, 2)
end

return {
	getTemplate = function(Value: number, p1)
		-- upvalues: RoundToDecimalsModule (copy), AnalyticsKeysModule (copy), NumberLocalization (copy)
		local RoundToDecimalsModuleResult: number = RoundToDecimalsModule(math.abs(Value) * 60, 2)
		local v1: number = if Value < 0 then -1 else 1
		
		if RoundToDecimalsModuleResult < 60 then
			return AnalyticsKeysModule.ANALYTICS_COMPACT_DURATION_SECONDS_TEMPLATE, {
				seconds = NumberLocalization.localizeDecimal(v1 * RoundToDecimalsModuleResult, p1, 2)
			}
		end
		local Rounded = math.round(math.abs(Value) * 60)
		local RoundedRemainder = Rounded % 60
		local LocalizeDecimalResult = NumberLocalization.localizeDecimal(v1 * math.floor(Rounded / 60), p1, 0)
		
		if RoundedRemainder == 0 then
			return AnalyticsKeysModule.ANALYTICS_COMPACT_DURATION_MINUTES_TEMPLATE, { minutes = LocalizeDecimalResult }
		else
			return AnalyticsKeysModule.ANALYTICS_COMPACT_DURATION_MINUTES_SECONDS_TEMPLATE, {
				minutes = LocalizeDecimalResult,
				seconds = NumberLocalization.localizeDecimal(RoundedRemainder, p1, 0)
			}
		end
	end,
	roundsToZero = function(Value: number): boolean
		-- upvalues: RoundToDecimalsModule (copy)
		return RoundToDecimalsModule(math.abs(Value) * 60, 2) == 0
	end
}