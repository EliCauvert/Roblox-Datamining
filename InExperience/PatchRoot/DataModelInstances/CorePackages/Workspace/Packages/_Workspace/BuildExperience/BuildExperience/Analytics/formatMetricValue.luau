-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local NumberLocalization = require(BuildExperience.Parent.Localization).NumberLocalization
local AnalyticsUnitModule = require(BuildExperience.Analytics.AnalyticsUnit)
local FormatStatNumberModule = require(BuildExperience.Analytics.formatStatNumber)
local FillTemplateFunction = require(BuildExperience.Analytics.metricUnitTemplate).fillTemplate

local function formatNumber(Value: number, Minutes, p1, p2)
	-- upvalues: FormatStatNumberModule (copy), AnalyticsUnitModule (copy), NumberLocalization (copy)
	if p2 ~= "Full" then
		return FormatStatNumberModule(Value, Minutes, "Abbreviated", p1)
	elseif Minutes == AnalyticsUnitModule.Percent then
		return NumberLocalization.localizeDecimal(Value * 100, p1, 2)
	elseif Minutes == AnalyticsUnitModule.Temporal then
		return NumberLocalization.localizeDecimal(Value / 60, p1, 2)
	else
		return NumberLocalization.localizeDecimal(Value, p1, if Value == math.floor(Value) then 0 else 2)
	end
end

return function(p1, Minutes, p2, p3, p4)
	-- upvalues: formatNumber (copy), AnalyticsUnitModule (copy), FillTemplateFunction (copy)
	local FormatNumberResult = formatNumber(p1, Minutes, p2, p4)
	
	if Minutes == AnalyticsUnitModule.Percent then
		return FillTemplateFunction(p3.percent, FormatNumberResult)
	elseif Minutes == AnalyticsUnitModule.Temporal or Minutes == AnalyticsUnitModule.Minutes then
		return FillTemplateFunction(p3.duration, FormatNumberResult)
	else
		return FormatNumberResult
	end
end