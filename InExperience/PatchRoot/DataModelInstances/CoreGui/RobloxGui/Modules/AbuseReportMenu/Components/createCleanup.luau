-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local _ = require(AbuseReportMenu.Components.Types)
local CorePackages = game:GetService("CorePackages")
local ConstantsModule = require(AbuseReportMenu.Components.Constants)
local ReportTypes = ConstantsModule.ReportTypes
local ReportAnythingAnalyticsModule = require(AbuseReportMenu.ReportAnything.Utility.ReportAnythingAnalytics)
local EventIngest = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest
local NewResult = require(CorePackages.Workspace.Packages.Analytics).Analytics.new((game:GetService("RbxAnalyticsService")))
local ReportAbuseAnalyticsModule = require(AbuseReportMenu.Analytics.ReportAbuseAnalytics)
local CollectAnalyticsParametersModule = require(AbuseReportMenu.Analytics.collectAnalyticsParameters)
local NewReportAbuseAnalytics = ReportAbuseAnalyticsModule.new(EventIngest.new((game:GetService("EventIngestService"))), NewResult.Diag, ReportAbuseAnalyticsModule.MenuContexts.NewMenu)

return function(p1, Callback, Callback1, Person)
	-- upvalues: ReportTypes (copy), CollectAnalyticsParametersModule (copy), ReportAnythingAnalyticsModule (copy), NewReportAbuseAnalytics (copy), ConstantsModule (copy)
	return function(p2, Callback2: (any) -> ())
		-- upvalues: p1 (copy), Person (copy), ReportTypes (upval), CollectAnalyticsParametersModule (upval), ReportAnythingAnalyticsModule (upval), NewReportAbuseAnalytics (upval), ConstantsModule (upval), Callback (copy), Callback1 (copy)
		if p1.menuEverShown then
			NewReportAbuseAnalytics:reportInGameAbuseReportInteraction(if Person == ReportTypes.Person then CollectAnalyticsParametersModule.forPersonReport(p1, p2, ReportAnythingAnalyticsModule.getAccumulatedParameters()) else CollectAnalyticsParametersModule.forExperienceReport(p1, p2, ReportAnythingAnalyticsModule.getAccumulatedParameters()))
			Callback2({
				type = ConstantsModule.ReportAnythingActions.ClearAnnotationFlowProperties
			})
			Callback({ type = ConstantsModule.AnalyticsActions.Reset })
			ReportAnythingAnalyticsModule.clear()
			Callback1(nil)
			NewReportAbuseAnalytics:endAbuseReportSession()
		end
	end
end