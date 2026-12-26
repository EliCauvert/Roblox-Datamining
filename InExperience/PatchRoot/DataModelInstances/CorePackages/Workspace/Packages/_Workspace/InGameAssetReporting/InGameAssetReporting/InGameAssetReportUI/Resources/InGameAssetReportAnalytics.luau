-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local EventIngestService = game:GetService("EventIngestService")
local Parent = InGameAssetReporting.Parent
local EventIngest = require(Parent.Analytics).AnalyticsReporters.EventIngest
local NewResult = require(Parent.Analytics).Analytics.new((game:GetService("RbxAnalyticsService")))
local CryoModule = require(Parent.Cryo)
local _ = require(InGameAssetReporting.InGameAssetReportUI.Resources.Types)
local Data = {
	ReportTimeSpent = game:DefineFastString("InGameAssetReportingTimeSpentStat", "TimeSpent"),
	SubmittedAbuseType = game:DefineFastString("InGameAssetReportingSubmittedAbuseTypeStat", "SubmittedAbuseType")
}

function submitAnalytics(p1, Interaction_type)
	-- upvalues: EventIngest (copy), EventIngestService (copy), NewResult (copy), CryoModule (copy), Data (copy)
	local NewEventIngest = EventIngest.new(EventIngestService)
	local Diag = NewResult.Diag
	local FlooredAccumulatedTimeMs = math.floor(workspace:GetServerTimeNow() * 1000 - p1.accumulated_time_ms)
	local JoinResult = CryoModule.Dictionary.join(p1, {
		accumulated_time_ms = FlooredAccumulatedTimeMs,
		interaction_type = Interaction_type
	})
	local Text = p1.context .. "_" .. Data.SubmittedAbuseType .. "_" .. p1.reason_selection
	Diag:reportStats(p1.context .. "_" .. Data.ReportTimeSpent, FlooredAccumulatedTimeMs)
	Diag:reportCounter(Text, 1)
	NewEventIngest:sendEventDeferred(p1.context, p1.event_type, JoinResult)
end

return submitAnalytics