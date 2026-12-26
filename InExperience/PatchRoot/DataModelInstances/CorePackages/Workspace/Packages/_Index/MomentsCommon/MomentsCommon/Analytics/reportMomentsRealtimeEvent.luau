-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local RealtimeEventNamesModule = require(script.Parent.RealtimeEventNames)
local RealtimeTelemetryActionListModule = require(script.Parent.RealtimeTelemetryActionList)
local RealtimeTelemetryEmitterModule = require(script.Parent.realtimeTelemetryEmitter)

local function emit(p1, p2, p3) --[[ Line: 27 | Recovered 26 calls inlined by the compiler ]]
	-- upvalues: RealtimeTelemetryEmitterModule (copy)
	(p3 or RealtimeTelemetryEmitterModule.emit)(p1, p2)
end

return {
	reportMomentsFeedLoadAttempt = function(FeedType, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsFeedLoadAttempt], { feedType = FeedType }, p1)
	end,
	reportMomentsFeedLoadMore = function(Status, FeedType, FailureReason, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsFeedLoadMore], {
			status = Status,
			feedType = FeedType,
			failureReason = FailureReason
		}, p1)
	end,
	reportMomentsFeedMediaLoad = function(Status, FeedType, FailureReason, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsFeedMediaLoad], {
			status = Status,
			feedType = FeedType,
			failureReason = FailureReason
		}, p1)
	end,
	reportMomentsFeedState = function(Status, FeedType, FailureReason, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsFeedState], {
			status = Status,
			feedType = FeedType,
			failureReason = FailureReason
		}, p1)
	end,
	reportMomentsSurfaceLoadAbort = function(Reason, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsSurfaceLoadAbort], { reason = Reason }, p1)
	end,
	reportMomentsViewBegan = function(Source, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsViewBegan], { source = Source }, p1)
	end,
	reportMomentsSessionStarted = function(Source, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsSessionStarted], { source = Source }, p1)
	end,
	reportMomentsSessionEnded = function(Source, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsSessionEnded], { source = Source }, p1)
	end,
	reportMomentsSessionHeartbeat = function(Source, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsSessionHeartbeat], { source = Source }, p1)
	end,
	reportMomentsEngagement = function(Action, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsEngagement], { action = Action }, p1)
	end,
	reportMomentsCreationStep = function(Step, Status, Reason, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsCreationStep], { step = Step, status = Status, reason = Reason }, p1)
	end,
	reportMomentsFeedItemsReceived = function(FeedType, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsFeedItemsReceived], { feedType = FeedType }, p1)
	end,
	reportMomentsFeedItemFiltered = function(Reason, FeedType, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsFeedItemFiltered], { reason = Reason, feedType = FeedType }, p1)
	end,
	reportMomentsPublishedWithEdit = function(EditType, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsPublishedWithEdit], { editType = EditType }, p1)
	end,
	reportMomentsPublishedEditCount = function(p1: number, p2)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsPublishedEditCount], {
			bucket = if p1 >= 3 then "3plus" elseif p1 == 2 then "2" elseif p1 == 1 then "1" else "0"
		}, p2)
	end,
	reportMomentsPublishedByCaptureType = function(CaptureType, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsPublishedByCaptureType], { captureType = CaptureType }, p1)
	end,
	reportMomentsEditToolOpened = function(Tool, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsEditToolOpened], { tool = Tool }, p1)
	end,
	reportMomentsEditToolAbandoned = function(Tool, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsEditToolAbandoned], { tool = Tool }, p1)
	end,
	reportMomentsGenerateText = function(Status, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsGenerateText], { status = Status }, p1)
	end,
	reportMomentsPostInsightsRequest = function(Query, Status, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsPostInsightsRequest], { query = Query, status = Status }, p1)
	end,
	reportMomentsPostInsightsRequestLatency = function(Query, Status, StatValue, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsPostInsightsRequestLatency], { query = Query, status = Status, statValue = StatValue }, p1)
	end,
	reportMomentsTimeLimitShown = function(State, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsTimeLimitShown], { state = State }, p1)
	end,
	reportMomentsEngagementToastShown = function(Kind, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsEngagementToastShown], { kind = Kind }, p1)
	end,
	reportMomentsSearchAction = function(Action, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsSearchAction], { action = Action }, p1)
	end,
	reportMomentsSearchResults = function(Status, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsSearchResults], { status = Status }, p1)
	end,
	reportMomentsSearchLatency = function(Status, StatValue, p1)
		-- upvalues: RealtimeTelemetryActionListModule (copy), RealtimeEventNamesModule (copy), RealtimeTelemetryEmitterModule (copy), emit (copy)
		emit(RealtimeTelemetryActionListModule[RealtimeEventNamesModule.MomentsSearchLatency], { status = Status, statValue = StatValue }, p1)
	end
}