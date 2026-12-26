-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local EventIngestService = game:GetService("EventIngestService")
local Parent = ChatLineReporting.Parent
local EventIngest = require(Parent.Analytics).AnalyticsReporters.EventIngest
local NewResult = require(Parent.Analytics).Analytics.new((game:GetService("RbxAnalyticsService")))
local CryoModule = require(Parent.Cryo)
local _ = require(ChatLineReporting.Common.Types)
local Data = {
	ReportTimeSpent = game:DefineFastString("ChatLineReportingTimeSpentStat", "TimeSpent"),
	SubmittedAbuseType = game:DefineFastString("ChatLineReportingSubmittedAbuseTypeStat", "SubmittedAbuseType")
}

function submitAnalytics(p1, Interaction_type, Mute_button_clicked)
	-- upvalues: EventIngest (copy), EventIngestService (copy), NewResult (copy), CryoModule (copy), Data (copy)
	local NewEventIngest = EventIngest.new(EventIngestService)
	local Diag = NewResult.Diag
	local FlooredAccumulatedTimeMs = math.floor(workspace:GetServerTimeNow() * 1000 - p1.accumulated_time_ms)
	local JoinResult = CryoModule.Dictionary.join(p1, {
		accumulated_time_ms = FlooredAccumulatedTimeMs,
		interaction_type = Interaction_type,
		mute_button_clicked = Mute_button_clicked
	})
	local Text = p1.context .. "_" .. Data.SubmittedAbuseType .. "_" .. p1.reason_selection
	Diag:reportStats(p1.context .. "_" .. Data.ReportTimeSpent, FlooredAccumulatedTimeMs)
	Diag:reportCounter(Text, 1)
	NewEventIngest:sendEventDeferred(p1.context, p1.event_type, JoinResult)
end

return submitAnalytics