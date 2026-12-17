local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local DataStatus = require(Parent.DataHydration.CreatorAnalytics).DataStatus
local _ = require(BuildExperience.Analytics.AnalyticsWindow)
local _ = require(BuildExperience.Analytics.Goals.GoalTypes)
local UseGoalMetricSummaryModule = require(BuildExperience.Analytics.Goals.useGoalMetricSummary)
local AnalyticsUnitModule = require(BuildExperience.Analytics.AnalyticsUnit)
local AnalyticsKeysModule = require(BuildExperience.Analytics.AnalyticsKeys)
local CompactDurationModule = require(BuildExperience.Analytics.compactDuration)
local FFlagBuildAnalyticsFunnelTrackingCTAModule = require(BuildExperience.Flags.FFlagBuildAnalyticsFunnelTrackingCTA)
local FFlagBuildAnalyticsSubMinuteSecondsModule = require(BuildExperience.Flags.FFlagBuildAnalyticsSubMinuteSeconds)
local FormatStatNumberModule = require(BuildExperience.Analytics.formatStatNumber)
local FFlagBuildAnalyticsTwoDecimalPlacesModule = require(BuildExperience.Flags.FFlagBuildAnalyticsTwoDecimalPlaces)
local MetricValueRoundsToZeroModule = require(BuildExperience.Analytics.metricValueRoundsToZero)
local RoundToDecimalsModule = require(BuildExperience.Analytics.roundToDecimals)
local ScaleValueToUnitModule = require(BuildExperience.Analytics.scaleValueToUnit)
local MetricUnitTemplateModule = require(BuildExperience.Analytics.metricUnitTemplate)
local NoDataPlaceholderModule = require(BuildExperience.Components.Analytics.noDataPlaceholder)
local _ = require(script.Parent.GoalMetricRowView)

local function getNumberValueText(Summary, p1)
	-- upvalues: LocalizationService (copy), FFlagBuildAnalyticsSubMinuteSecondsModule (copy), AnalyticsUnitModule (copy), CompactDurationModule (copy), FormatStatNumberModule (copy), MetricUnitTemplateModule (copy)
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	
	if FFlagBuildAnalyticsSubMinuteSecondsModule and Summary.format.unit == AnalyticsUnitModule.Minutes then
		local Template, Template2 = CompactDurationModule.getTemplate(p1.value, RobloxLocaleId)
		
		return {
			type = "translationTemplate",
			template = Template,
			values = Template2
		}
	else
		local Regular = FormatStatNumberModule(p1.value, Summary.format.unit, "Regular", RobloxLocaleId)
		local TemplateForResult = MetricUnitTemplateModule.templateFor(Summary.format.unit)
		
		return if TemplateForResult == nil then { type = "raw", value = Regular } else {
			type = "translationTemplate",
			template = TemplateForResult,
			values = { number = Regular }
		}
	end
end

local function getBreakdownValueText(Summary, p1)
	local Format = Summary.format
	
	if Format.type == "custom" then
		return {
			type = "raw",
			value = Format.formatter(p1.metric, p1.breakdown)
		}
	else
		local TranslationKeyForResult = Format.translationKeyFor(p1.metric, p1.breakdown)
		
		return if TranslationKeyForResult == nil then { type = "empty" } else { type = "translationKey", key = TranslationKeyForResult }
	end
end

local function getNumberDelta(Summary, p1)
	-- upvalues: LocalizationService (copy), MetricValueRoundsToZeroModule (copy), ScaleValueToUnitModule (copy), AnalyticsUnitModule (copy), FFlagBuildAnalyticsTwoDecimalPlacesModule (copy), RoundToDecimalsModule (copy)
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	local PriorValue = p1.priorValue
	local TrendPct: number = p1.trendPct
	
	if PriorValue == nil or TrendPct == nil then
		return nil
	elseif MetricValueRoundsToZeroModule(ScaleValueToUnitModule(PriorValue, Summary.format.unit), Summary.format.unit, nil, RobloxLocaleId) or MetricValueRoundsToZeroModule(TrendPct, AnalyticsUnitModule.Percent, nil, RobloxLocaleId) then
		return nil
	else
		local RoundToDecimalsModuleResultRatio = RoundToDecimalsModule(math.abs(TrendPct) * 100, if FFlagBuildAnalyticsTwoDecimalPlacesModule then 2 else 1) / 100
		
		return if RoundToDecimalsModuleResultRatio == 0 then nil else {
			magnitude = RoundToDecimalsModuleResultRatio,
			isPositive = TrendPct > 0
		}
	end
end

local function getDeltaValueText(p1)
	-- upvalues: LocalizationService (copy), FormatStatNumberModule (copy), AnalyticsUnitModule (copy), MetricUnitTemplateModule (copy)
	local Regular = FormatStatNumberModule(p1.magnitude, AnalyticsUnitModule.Percent, "Regular", LocalizationService.RobloxLocaleId)
	local TemplateForResult = MetricUnitTemplateModule.templateFor(AnalyticsUnitModule.Percent)
	
	return if TemplateForResult == nil then { type = "raw", value = Regular } else {
		type = "translationTemplate",
		template = TemplateForResult,
		values = { number = Regular }
	}
end

local function buildLocalizationRequest(List)
	local Keys = {}
	
	for i, NumberValueText in List do
		if NumberValueText.type ~= "translationTemplate" then
			if NumberValueText.type == "translationKey" then
				Keys[i] = NumberValueText.key
				continue
			end
			continue
		end
		local list = { NumberValueText.template }
		
		for i1, value in NumberValueText.values do
			list[i1] = value
		end
		Keys[i] = list
	end
	return Keys
end

return function(p1)
	-- upvalues: UseGoalMetricSummaryModule (copy), DataStatus (copy), getNumberValueText (copy), getBreakdownValueText (copy), getNumberDelta (copy), getDeltaValueText (copy), buildLocalizationRequest (copy), FFlagBuildAnalyticsFunnelTrackingCTAModule (copy), AnalyticsKeysModule (copy), UseLocalizationFunction (copy), NoDataPlaceholderModule (copy)
	local Summary = p1.summary
	local UseGoalMetricSummaryModuleResult = UseGoalMetricSummaryModule(p1.universeId, Summary.source, p1.window, p1.latestAvailableTime)
	local Value = UseGoalMetricSummaryModuleResult.value
	local HasLatestAvailableTime = p1.latestAvailableTime ~= nil
	local IsMetadataStatusMatch: boolean = p1.metadataStatus == DataStatus.NotReady or p1.metadataStatus == DataStatus.Ready and (HasLatestAvailableTime and UseGoalMetricSummaryModuleResult.status == DataStatus.NotReady)
	local Config = if Value == nil then { type = "empty" } elseif Summary.kind == "number" then getNumberValueText(Summary, Value) elseif Summary.kind == "breakdown" then getBreakdownValueText(Summary, Value) else nil
	local NumberDelta = if Value == nil or Summary.kind ~= "number" then nil else getNumberDelta(Summary, Value)
	local Config1 = if NumberDelta == nil then { type = "empty" } else getDeltaValueText(NumberDelta)
	local LocalizationRequest = buildLocalizationRequest({ valueText = Config, deltaText = Config1 })
	
	if FFlagBuildAnalyticsFunnelTrackingCTAModule then
		LocalizationRequest.addFunnelTracking = AnalyticsKeysModule.ANALYTICS_ADD_FUNNEL_TRACKING
		LocalizationRequest.funnelTrackingPrompt = AnalyticsKeysModule.ANALYTICS_FUNNEL_TRACKING_PROMPT
	end
	local UseLocalizationResult = UseLocalizationFunction(LocalizationRequest)
	local NoDataPlaceholderModule1 = if Config.type == "empty" then NoDataPlaceholderModule elseif Config.type == "raw" then Config.value else UseLocalizationResult.valueText
	local Value1 = if Config1.type == "raw" then Config1.value elseif Config1.type == "empty" then nil else UseLocalizationResult.deltaText
	local EmptyStateAction = nil
	
	if FFlagBuildAnalyticsFunnelTrackingCTAModule and Summary.id == "TopDropOffStep" then
		local OnOpenChatFunction = p1.onOpenChat
		
		if p1.metadataStatus == DataStatus.Ready and (if HasLatestAvailableTime then UseGoalMetricSummaryModuleResult.status == DataStatus.Ready and Value == nil else Value == nil) and OnOpenChatFunction ~= nil then
			local FunnelTrackingPrompt = UseLocalizationResult.funnelTrackingPrompt
			EmptyStateAction = {
				text = UseLocalizationResult.addFunnelTracking,
				onActivated = function()
					-- upvalues: OnOpenChatFunction (copy), FunnelTrackingPrompt (copy)
					OnOpenChatFunction(FunnelTrackingPrompt)
				end
			}
		end
	end
	return {
		emptyStateAction = EmptyStateAction,
		title = p1.title,
		valueText = NoDataPlaceholderModule1,
		icon = if Summary.kind == "number" then Summary.icon else nil,
		deltaText = Value1,
		isDeltaPositive = NumberDelta ~= nil and NumberDelta.isPositive,
		isLoading = IsMetadataStatusMatch,
		layoutOrder = p1.layoutOrder,
		testId = p1.testId
	}
end