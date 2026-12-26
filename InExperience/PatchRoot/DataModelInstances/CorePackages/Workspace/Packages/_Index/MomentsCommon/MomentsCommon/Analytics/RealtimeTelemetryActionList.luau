-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.2ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local SocialLuaAnalyticsModule = require(MomentsCommon.Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalyticsModule.Analytics.Enums.SupportedTelemetryBackends
local RealtimeEventNamesModule = require(script.Parent.RealtimeEventNames)
local FFlagMomentsParentTimeLimitModule = require(MomentsCommon.Flags.FFlagMomentsParentTimeLimit)
local Telemetry = SocialLuaAnalyticsModule.Telemetry
local Config = {
	watch_tab = "watch_tab",
	deeplink = "deeplink",
	profile = "profile",
	flyout_menu = "flyout_menu"
}

local function normalizeViewSource(Source) --[[ Line: 228 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Config (copy)
	return Config[Source] or "unknown"
end

local function normalizeRequestFailureReason(FailureReason) --[[ Line: 232 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagMomentsParentTimeLimitModule (copy)
	return if FailureReason == nil or FailureReason == "" then "unknown" elseif FailureReason == "requestFailed" or FailureReason == "malformedResponse" then FailureReason elseif FFlagMomentsParentTimeLimitModule and FailureReason == "parentalTimeLimitReached" then FailureReason else "unknown"
end

local function normalizeMediaFailureReason(Text: string): string
	return if Text == nil or Text == "" then "unknown" elseif string.find(Text, "video load errored:", 1, true) == 1 then "videoLoadErrored" elseif string.find(Text, "video load failed:", 1, true) == 1 then "videoLoadFailed" elseif string.find(Text, "screenshot load failed:", 1, true) == 1 then "screenshotLoadFailed" else "unknown"
end

local Config1 = {
	reaction_add = "reaction_add",
	reaction_remove = "reaction_remove",
	share = "share",
	join = "join",
	report = "report",
	report_click = "report_click"
}

local function normalizeEngagementAction(Action) --[[ Line: 267 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config1 (copy)
	return Config1[Action] or "unknown"
end

local Config2 = {
	create_intent = "create_intent",
	gallery_selected = "gallery_selected",
	published = "published",
	upload = "upload",
	post_review = "post_review"
}

local function normalizeCreationStep(Step) --[[ Line: 279 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config2 (copy)
	return Config2[Step] or "unknown"
end

local function normalizeCreationStatus(Status) --[[ Line: 283 | Recovered 1 call inlined by the compiler ]]
	return if Status == "success" or Status == "failed" then Status else "unknown"
end

local Config3 = {
	Moderated = "moderated",
	CaptureModerated = "moderated",
	UploadQuotaReached = "quota",
	Timeout = "timeout",
	StartUploadFailed = "startFailed",
	RegistrationFailed = "registrationFailed",
	PollError = "pollError",
	NetworkError = "network",
	ServerError = "serverError",
	InvalidRequest = "invalidRequest",
	GenericFailure = "generic"
}

local function normalizeUploadFailureReason(Reason) --[[ Line: 304 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config3 (copy)
	return Config3[Reason] or "unknown"
end

local Config4 = {
	malformed = "malformed",
	duplicate = "duplicate",
	moderated = "moderated",
	deleted = "deleted"
}

local function normalizeFilterReason(Reason) --[[ Line: 315 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config4 (copy)
	return Config4[Reason] or "unknown"
end

local Config5 = {
	music = "music",
	trim = "trim",
	text_overlay = "text_overlay",
	sticker = "sticker",
	description = "description",
	tts = "tts"
}

local function normalizePublishedEditType(EditType) --[[ Line: 328 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config5 (copy)
	return Config5[EditType] or "unknown"
end

local Config6 = {
	music = "music",
	trim = "trim",
	text = "text",
	sticker = "sticker",
	generateText = "generateText",
	voice = "voice"
}

local function normalizeEditTool(Tool) --[[ Line: 341 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Config6 (copy)
	return Config6[Tool] or "unknown"
end

local function normalizeCaptureType(CaptureType) --[[ Line: 345 | Recovered 1 call inlined by the compiler ]]
	return if CaptureType == "screenshot" or CaptureType == "video" then CaptureType else "unknown"
end

local function normalizeGenerateTextStatus(Status) --[[ Line: 349 | Recovered 1 call inlined by the compiler ]]
	return if Status == "succeeded" or Status == "failed" or Status == "filtered" then Status else "unknown"
end

local function normalizeCommentsSurface(Surface) --[[ Line: 353 | Recovered 7 calls inlined by the compiler ]]
	return if Surface == "watch_tab" or Surface == "profile" then Surface else "unknown"
end

local Config7 = {
	attempted = "attempted",
	succeeded = "succeeded",
	failed = "failed"
}

local function normalizeCommentsListLoadStatus(Status) --[[ Line: 363 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config7 (copy)
	return Config7[Status] or "unknown"
end

local Config8 = {
	initial = "initial",
	pagination = "pagination",
	refresh = "refresh"
}

local function normalizeCommentsLoadType(LoadType) --[[ Line: 373 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config8 (copy)
	return Config8[LoadType] or "unknown"
end

local Config9 = {
	attempted = "attempted",
	success = "success",
	rejected = "rejected",
	failed = "failed",
	unknown = "unknown",
	cancelled = "cancelled"
}

local function normalizeCommentPostStatus(Status) --[[ Line: 386 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config9 (copy)
	return Config9[Status] or "unknown"
end

local function normalizeCommentsFailureReason(Text: string): string --[[ Line: 392 | Recovered 4 calls inlined by the compiler ]]
	return if Text == nil or string.find(Text, "^unknown_") ~= nil then "unknown" else Text
end

local Set = { rejected = true, failed = true, unknown = true }
local Config10 = {
	attempted = "attempted",
	succeeded = "succeeded",
	failed = "failed"
}

local function normalizeCommentRequestStatus(Status) --[[ Line: 408 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Config10 (copy)
	return Config10[Status] or "unknown"
end

local function normalizeCommentReactionAction(Action) --[[ Line: 412 | Recovered 1 call inlined by the compiler ]]
	return if Action == "add" or Action == "remove" then Action else "unknown"
end

local function normalizeCommentDeleteStatus(Status) --[[ Line: 416 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config10 (copy), normalizeCommentRequestStatus (copy)
	return if Status == "already_deleted" then Status else normalizeCommentRequestStatus(Status)
end

local function normalizeCommentReportStatus(Status) --[[ Line: 420 | Recovered 1 call inlined by the compiler ]]
	return if Status == "clicked" then Status else "unknown"
end

local LifetimeConfig = {
	views = "views",
	lifetime_views = "lifetime_views",
	lifetime_watch_time = "lifetime_watch_time",
	lifetime_watch_time_no_replay = "lifetime_watch_time_no_replay",
	lifetime_joins = "lifetime_joins"
}

local function normalizePostInsightsQuery(Query) --[[ Line: 432 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: LifetimeConfig (copy)
	return LifetimeConfig[Query] or "unknown"
end

local function normalizePostInsightsRequestStatus(Status) --[[ Line: 436 | Recovered 2 calls inlined by the compiler ]]
	return if Status == "success" or Status == "failed" then Status else "unknown"
end

local function normalizeCommentTranslationShown(Status) --[[ Line: 440 | Recovered 1 call inlined by the compiler ]]
	return if Status == "translated" or Status == "original" then Status else "unknown"
end

local function normalizeTimeLimitState(State) --[[ Line: 444 | Recovered 1 call inlined by the compiler ]]
	return if State == "time_up" or State == "moments_off" then State else "unknown"
end

local Config11 = {
	comments = "comments",
	reactionMilestone = "reactionMilestone",
	likes = "likes",
	rollup = "rollup"
}

local function normalizeEngagementToastKind(Kind) --[[ Line: 455 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config11 (copy)
	return Config11[Kind] or "unknown"
end

local Config12 = {
	opened = "opened",
	submitted = "submitted",
	result_pressed = "result_pressed",
	recommendation_pressed = "recommendation_pressed",
	closed = "closed"
}

local function normalizeSearchAction(Action) --[[ Line: 467 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config12 (copy)
	return Config12[Action] or "unknown"
end

local Config13 = { ready = "ready", empty = "empty", failed = "failed" }

local function normalizeSearchResultStatus(Status) --[[ Line: 477 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Config13 (copy)
	return Config13[Status] or "unknown"
end

local function formatFeedOperationInfo(p1, Callback) --[[ Line: 481 | Recovered 1 call inlined by the compiler ]]
	local Data = { status = p1.status, feedType = p1.feedType }
	
	if p1.status == "failed" then
		Data.failureReason = Callback(p1.failureReason)
	end
	return Data
end

return {
	[RealtimeEventNamesModule.MomentsFeedLoadAttempt] = Telemetry.new({
		description = "Counts Moments feed load attempts in real time, providing the denominator for feed outcome rates.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsFeedLoadAttempt,
		lastUpdated = { 2026, 7, 30 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					return { feedType = p1.feedType }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsFeedState] = Telemetry.new({
		description = "Counts completed Moments top-of-feed outcomes in real time, dimensioned by status, feed type, and bounded failure reason.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsFeedState,
		lastUpdated = { 2026, 7, 30 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: FFlagMomentsParentTimeLimitModule (copy), normalizeRequestFailureReason (copy)
					local Data = { status = p1.status, feedType = p1.feedType }
					
					if p1.status == "failed" then
						local FailureReason = p1.failureReason
						Data.failureReason = normalizeRequestFailureReason(FailureReason)
					end
					return Data
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsFeedLoadMore] = Telemetry.new({
		description = "Counts attempted and failed Moments pagination requests in real time.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsFeedLoadMore,
		lastUpdated = { 2026, 7, 30 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: normalizeRequestFailureReason (copy), FFlagMomentsParentTimeLimitModule (copy)
					local Data = { status = p1.status, feedType = p1.feedType }
					
					if p1.status == "failed" then
						local FailureReason = p1.failureReason
						Data.failureReason = normalizeRequestFailureReason(FailureReason)
					end
					return Data
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsFeedMediaLoad] = Telemetry.new({
		description = "Counts attempted and failed unique Moments media loads in the coordinator download window.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsFeedMediaLoad,
		lastUpdated = { 2026, 7, 30 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: normalizeMediaFailureReason (copy), formatFeedOperationInfo (copy)
					return formatFeedOperationInfo(p1, normalizeMediaFailureReason)
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsSurfaceLoadAbort] = Telemetry.new({
		description = "Counts Moments surface loads that end before the first frame, dimensioned by bounded abort reason.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsSurfaceLoadAbort,
		lastUpdated = { 2026, 7, 30 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					return { reason = p1.reason }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsViewBegan] = Telemetry.new({
		description = "Counts Moments views in real time, dimensioned by a bounded source.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsViewBegan,
		lastUpdated = { 2026, 7, 30 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config (copy), normalizeViewSource (copy)
					return { source = normalizeViewSource(p1.source) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsSessionStarted] = Telemetry.new({
		description = "Counts Moments session starts in real time, dimensioned by a bounded entry source.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsSessionStarted,
		lastUpdated = { 2026, 8, 1 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config (copy), normalizeViewSource (copy)
					return { source = normalizeViewSource(p1.source) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsSessionEnded] = Telemetry.new({
		description = "Counts Moments session ends in real time, dimensioned by a bounded entry source.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsSessionEnded,
		lastUpdated = { 2026, 8, 1 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config (copy), normalizeViewSource (copy)
					return { source = normalizeViewSource(p1.source) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsSessionHeartbeat] = Telemetry.new({
		description = "Counts periodic heartbeats emitted while a Moments session is active; multiply the per-second rate by the heartbeat interval to estimate concurrent sessions (CCU).",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsSessionHeartbeat,
		lastUpdated = { 2026, 8, 1 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config (copy), normalizeViewSource (copy)
					return { source = normalizeViewSource(p1.source) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsEngagement] = Telemetry.new({
		description = "Counts Moments engagement actions (reactions, shares, joins, report submissions, report clicks, experience-detail opens) in real time, dimensioned by a bounded action.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsEngagement,
		lastUpdated = { 2026, 10, 2 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config1 (copy), normalizeEngagementAction (copy)
					return { action = normalizeEngagementAction(p1.action) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsCreationStep] = Telemetry.new({
		description = "Counts Moments creation-flow steps in real time, dimensioned by bounded step and (for upload) status.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsCreationStep,
		lastUpdated = { 2026, 8, 1 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config2 (copy), Config3 (copy), normalizeCreationStep (copy), normalizeCreationStatus (copy), normalizeUploadFailureReason (copy)
					local Data = { step = normalizeCreationStep(p1.step) }
					
					if p1.status ~= nil then
						local Status = p1.status
						Data.status = normalizeCreationStatus(Status)
					end
					if p1.reason ~= nil then
						Data.reason = normalizeUploadFailureReason(p1.reason)
					end
					return Data
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsFeedItemsReceived] = Telemetry.new({
		description = "Counts feed items received from the backend before client-side filtering; the denominator for the filtered-item rate.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsFeedItemsReceived,
		lastUpdated = { 2026, 8, 5 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					return { feedType = p1.feedType }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsFeedItemFiltered] = Telemetry.new({
		description = "Counts feed items the client dropped, dimensioned by bounded reason. deleted/moderated are dropped by the feed source's availability filter; malformed/duplicate are dropped by the feed store's dedupe. Denominator is MomentsFeedItemsReceived.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsFeedItemFiltered,
		lastUpdated = { 2026, 8, 5 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config4 (copy), normalizeFilterReason (copy)
					return {
						reason = normalizeFilterReason(p1.reason),
						feedType = p1.feedType
					}
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsPublishedWithEdit] = Telemetry.new({
		description = "Counts published moments carrying each edit type (one increment per edit type present), dimensioned by bounded editType.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsPublishedWithEdit,
		lastUpdated = { 2026, 8, 5 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config5 (copy), normalizePublishedEditType (copy)
					return { editType = normalizePublishedEditType(p1.editType) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsPublishedEditCount] = Telemetry.new({
		description = "Counts published moments by how many edit types they carry, dimensioned by a bounded bucket (0/1/2/3plus).",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsPublishedEditCount,
		lastUpdated = { 2026, 8, 5 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					return { bucket = p1.bucket }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsPublishedByCaptureType] = Telemetry.new({
		description = "Counts published moments by bounded capture type (screenshot/video).",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsPublishedByCaptureType,
		lastUpdated = { 2026, 8, 5 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: normalizeCaptureType (copy)
					local CaptureType = p1.captureType
					
					return { captureType = normalizeCaptureType(CaptureType) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsEditToolOpened] = Telemetry.new({
		description = "Counts creation edit-tool opens, dimensioned by bounded tool (music/trim/text/sticker/generateText/voice).",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsEditToolOpened,
		lastUpdated = { 2026, 8, 5 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config6 (copy), normalizeEditTool (copy)
					return { tool = normalizeEditTool(p1.tool) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsEditToolAbandoned] = Telemetry.new({
		description = "Counts creation edit-tool cancels (Back without applying), dimensioned by bounded tool. Pairs with MomentsEditToolOpened for an open→apply conversion.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsEditToolAbandoned,
		lastUpdated = { 2026, 8, 5 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config6 (copy), normalizeEditTool (copy)
					return { tool = normalizeEditTool(p1.tool) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsGenerateText] = Telemetry.new({
		description = "Counts AI generate-text attempts by bounded status (succeeded/failed/filtered).",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsGenerateText,
		lastUpdated = { 2026, 8, 17 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: normalizeGenerateTextStatus (copy)
					local Status = p1.status
					
					return { status = normalizeGenerateTextStatus(Status) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsCommentsListLoad] = Telemetry.new({
		description = "Counts Moments comment list requests in real time by bounded status, load type, surface and (failed only) failure reason. Mirrors the product list-load events.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsCommentsListLoad,
		lastUpdated = { 2026, 9, 29 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config7 (copy), Config8 (copy), normalizeCommentsListLoadStatus (copy), normalizeCommentsLoadType (copy), normalizeCommentsSurface (copy), normalizeCommentsFailureReason (copy)
					local NormalizeCommentsListLoadStatusResult = normalizeCommentsListLoadStatus(p1.status)
					local Surface = p1.surface
					local Data = {
						status = NormalizeCommentsListLoadStatusResult,
						loadType = normalizeCommentsLoadType(p1.loadType),
						surface = normalizeCommentsSurface(Surface)
					}
					
					if NormalizeCommentsListLoadStatusResult == "failed" then
						local FailureReason: string = p1.failureReason
						Data.failureReason = normalizeCommentsFailureReason(FailureReason)
					end
					return Data
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsCommentPost] = Telemetry.new({
		description = "Counts Moments comment post requests and outcomes in real time by bounded status, surface and (rejected/failed/unknown only) failure reason. Mirrors the product post events.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsCommentPost,
		lastUpdated = { 2026, 9, 29 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config9 (copy), Set (copy), normalizeCommentPostStatus (copy), normalizeCommentsSurface (copy), normalizeCommentsFailureReason (copy)
					local NormalizeCommentPostStatusResult = normalizeCommentPostStatus(p1.status)
					local Surface = p1.surface
					local Data = {
						status = NormalizeCommentPostStatusResult,
						surface = normalizeCommentsSurface(Surface)
					}
					
					if Set[NormalizeCommentPostStatusResult] then
						local FailureReason: string = p1.failureReason
						Data.failureReason = normalizeCommentsFailureReason(FailureReason)
					end
					return Data
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsCommentReaction] = Telemetry.new({
		description = "Counts Moments comment reaction requests in real time, one attempt per network request including retries, by bounded status, action (add/remove), surface and (failed only) failure reason.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsCommentReaction,
		lastUpdated = { 2026, 10, 1 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config10 (copy), normalizeCommentRequestStatus (copy), normalizeCommentReactionAction (copy), normalizeCommentsSurface (copy), normalizeCommentsFailureReason (copy)
					local NormalizeCommentRequestStatusResult = normalizeCommentRequestStatus(p1.status)
					local Action = p1.action
					local NormalizeCommentReactionActionResult = normalizeCommentReactionAction(Action)
					local Surface = p1.surface
					local Data = {
						status = NormalizeCommentRequestStatusResult,
						action = NormalizeCommentReactionActionResult,
						surface = normalizeCommentsSurface(Surface)
					}
					
					if NormalizeCommentRequestStatusResult == "failed" then
						local FailureReason: string = p1.failureReason
						Data.failureReason = normalizeCommentsFailureReason(FailureReason)
					end
					return Data
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsCommentDelete] = Telemetry.new({
		description = "Counts Moments comment delete requests and outcomes in real time by bounded status (already_deleted = the server reported the comment gone), surface and (failed only) failure reason.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsCommentDelete,
		lastUpdated = { 2026, 10, 1 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config10 (copy), normalizeCommentRequestStatus (copy), normalizeCommentsSurface (copy), normalizeCommentsFailureReason (copy), normalizeCommentDeleteStatus (copy)
					local Status = p1.status
					local NormalizeCommentDeleteStatusResult = normalizeCommentDeleteStatus(Status)
					local Surface = p1.surface
					local Data = {
						status = NormalizeCommentDeleteStatusResult,
						surface = normalizeCommentsSurface(Surface)
					}
					
					if NormalizeCommentDeleteStatusResult == "failed" then
						local FailureReason: string = p1.failureReason
						Data.failureReason = normalizeCommentsFailureReason(FailureReason)
					end
					return Data
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsCommentReport] = Telemetry.new({
		description = "Counts Moments comment report flow opens in real time by surface, including Block and Report. Counted at the same point as the product report-click event; submission happens in the host abuse-report flow.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsCommentReport,
		lastUpdated = { 2026, 10, 1 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: normalizeCommentReportStatus (copy), normalizeCommentsSurface (copy)
					local Status = p1.status
					local Surface = p1.surface
					
					return {
						status = normalizeCommentReportStatus(Status),
						surface = normalizeCommentsSurface(Surface)
					}
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsCommentAuthorBlock] = Telemetry.new({
		description = "Counts blocks of a comment author started from a Moments comment in real time by bounded status (attempted on confirm, then succeeded/failed) and surface.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsCommentAuthorBlock,
		lastUpdated = { 2026, 10, 1 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config10 (copy), normalizeCommentRequestStatus (copy), normalizeCommentsSurface (copy)
					local Surface = p1.surface
					
					return {
						status = normalizeCommentRequestStatus(p1.status),
						surface = normalizeCommentsSurface(Surface)
					}
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsPostInsightsRequest] = Telemetry.new({
		description = "Counts Post insights Creator Analytics (CAaaS) request outcomes in real time, once per query per page open, by bounded query (views series or one of the four lifetime totals) and status (success or failed).",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsPostInsightsRequest,
		lastUpdated = { 2026, 11, 10 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: LifetimeConfig (copy), normalizePostInsightsQuery (copy), normalizePostInsightsRequestStatus (copy)
					local Status = p1.status
					
					return {
						query = normalizePostInsightsQuery(p1.query),
						status = normalizePostInsightsRequestStatus(Status)
					}
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsPostInsightsRequestLatency] = Telemetry.new({
		description = "Post insights Creator Analytics (CAaaS) request latency in ms, as a stat (p50/p95/p99), by bounded query and status. Same requests as MomentsPostInsightsRequest: each query's first request on a cold page open, including the gateway's polling.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsPostInsightsRequestLatency,
		lastUpdated = { 2026, 11, 6 },
		backendsList = {
			{
				type = SupportedTelemetryBackends.RobloxTelemetryStat,
				format = function(p1)
					-- upvalues: LifetimeConfig (copy), normalizePostInsightsQuery (copy), normalizePostInsightsRequestStatus (copy)
					local Status = p1.status
					
					return {
						query = normalizePostInsightsQuery(p1.query),
						status = normalizePostInsightsRequestStatus(Status)
					}
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsCommentTranslationToggle] = Telemetry.new({
		description = "Counts taps on a Moments comment's translation toggle in real time by the text shown after the tap (translated/original) and surface. Counted at the same point as the product translation-toggled event.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsCommentTranslationToggle,
		lastUpdated = { 2026, 11, 5 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: normalizeCommentTranslationShown (copy), normalizeCommentsSurface (copy)
					local Status = p1.status
					local NormalizeCommentTranslationShownResult = normalizeCommentTranslationShown(Status)
					local Surface = p1.surface
					
					return {
						status = NormalizeCommentTranslationShownResult,
						surface = normalizeCommentsSurface(Surface)
					}
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsTimeLimitShown] = Telemetry.new({
		description = "Counts the parent-managed daily limit's screens in real time by state: time_up (today's limit is used up) or moments_off (the limit is 0). Counted at the same point as the product time-limit-shown event.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsTimeLimitShown,
		lastUpdated = { 2026, 11, 12 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: normalizeTimeLimitState (copy)
					local State = p1.state
					
					return { state = normalizeTimeLimitState(State) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsEngagementToastShown] = Telemetry.new({
		description = "Counts engagement toasts shown in Moments in real time by kind: comments, reactionMilestone, likes or rollup (a digest). Counted at the same point as the product engagement-toast-shown event.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsEngagementToastShown,
		lastUpdated = { 2026, 11, 17 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config11 (copy), normalizeEngagementToastKind (copy)
					return { kind = normalizeEngagementToastKind(p1.kind) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsSearchAction] = Telemetry.new({
		description = "Counts Moments search UI funnel actions in real time by bounded action (opened, submitted, result_pressed, recommendation_pressed, closed). Counted at the same points as the product search UI events.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsSearchAction,
		lastUpdated = { 2026, 12, 4 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config12 (copy), normalizeSearchAction (copy)
					return { action = normalizeSearchAction(p1.action) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsSearchResults] = Telemetry.new({
		description = "Counts Moments search first-page request outcomes in real time by bounded status (ready, empty, failed). Counted at the same points as SearchResultsReady and SearchResultsFailed.",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsSearchResults,
		lastUpdated = { 2026, 12, 4 },
		backendsList = {
			{
				incrementValue = 1,
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				format = function(p1)
					-- upvalues: Config13 (copy), normalizeSearchResultStatus (copy)
					return { status = normalizeSearchResultStatus(p1.status) }
				end
			}
		}
	}),
	[RealtimeEventNamesModule.MomentsSearchLatency] = Telemetry.new({
		description = "Moments search first-page request latency in ms, as a stat (p50/p95/p99), by bounded status (ready, empty, failed).",
		throttlingThousandths = 10000,
		name = RealtimeEventNamesModule.MomentsSearchLatency,
		lastUpdated = { 2026, 12, 4 },
		backendsList = {
			{
				type = SupportedTelemetryBackends.RobloxTelemetryStat,
				format = function(p1)
					-- upvalues: Config13 (copy), normalizeSearchResultStatus (copy)
					return { status = normalizeSearchResultStatus(p1.status) }
				end
			}
		}
	})
}