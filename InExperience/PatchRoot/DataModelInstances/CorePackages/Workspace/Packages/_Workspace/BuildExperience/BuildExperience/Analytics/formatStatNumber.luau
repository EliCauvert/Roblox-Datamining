-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local NumberLocalization = require(BuildExperience.Parent.Localization).NumberLocalization
local AnalyticsUnitModule = require(BuildExperience.Analytics.AnalyticsUnit)
local RoundToDecimalsModule = require(BuildExperience.Analytics.roundToDecimals)
local FFlagBuildAnalyticsTwoDecimalPlacesModule = require(BuildExperience.Flags.FFlagBuildAnalyticsTwoDecimalPlaces)

local function formatNumber(p1, p2, p3)
	-- upvalues: NumberLocalization (copy), FFlagBuildAnalyticsTwoDecimalPlacesModule (copy)
	if p2 == "Regular" then
		return NumberLocalization.localizeDecimal(p1, p3, 2)
	elseif FFlagBuildAnalyticsTwoDecimalPlacesModule then
		return NumberLocalization.abbreviateDecimal(p1, p3, 2)
	else
		return NumberLocalization.abbreviate(p1, p3)
	end
end

return function(p1: number, Minutes, p2, p3)
	-- upvalues: AnalyticsUnitModule (copy), NumberLocalization (copy), formatNumber (copy), RoundToDecimalsModule (copy), FFlagBuildAnalyticsTwoDecimalPlacesModule (copy)
	if Minutes == AnalyticsUnitModule.Minutes then
		return NumberLocalization.localizeDecimal(p1, p3, 2)
	elseif Minutes == AnalyticsUnitModule.Percent then
		return formatNumber(p1 * 100, p2, p3)
	elseif Minutes ~= AnalyticsUnitModule.Temporal then
		return formatNumber(p1, p2, p3)
	else
		local Value = p1 / 60
		
		if math.abs(Value) < 1 then
			return NumberLocalization.localizeDecimal(RoundToDecimalsModule(Value, 2), p3, 2)
		else
			return formatNumber(RoundToDecimalsModule(Value, if FFlagBuildAnalyticsTwoDecimalPlacesModule then 2 else 1), p2, p3)
		end
	end
end