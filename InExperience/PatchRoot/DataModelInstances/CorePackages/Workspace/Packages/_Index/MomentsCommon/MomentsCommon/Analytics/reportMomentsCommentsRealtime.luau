-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local EventNamesModule = require(script.Parent.EventNames)
local RealtimeEventNamesModule = require(script.Parent.RealtimeEventNames)
local RealtimeTelemetryActionListModule = require(script.Parent.RealtimeTelemetryActionList)
local RealtimeTelemetryEmitterModule = require(script.Parent.realtimeTelemetryEmitter)
local Map = {
	[EventNamesModule.MomentCommentsListLoadAttempted] = {
		status = "attempted",
		counter = RealtimeEventNamesModule.MomentsCommentsListLoad
	},
	[EventNamesModule.MomentCommentsListLoadSucceeded] = {
		status = "succeeded",
		counter = RealtimeEventNamesModule.MomentsCommentsListLoad
	},
	[EventNamesModule.MomentCommentsListLoadFailed] = {
		status = "failed",
		counter = RealtimeEventNamesModule.MomentsCommentsListLoad
	},
	[EventNamesModule.MomentCommentPostAttempted] = {
		status = "attempted",
		counter = RealtimeEventNamesModule.MomentsCommentPost
	},
	[EventNamesModule.MomentCommentPostResult] = {
		statusField = "outcome",
		counter = RealtimeEventNamesModule.MomentsCommentPost
	},
	[EventNamesModule.MomentCommentTranslationToggled] = {
		statusField = "isTranslationShown",
		counter = RealtimeEventNamesModule.MomentsCommentTranslationToggle,
		statusLabels = { ["true"] = "translated", ["false"] = "original" }
	}
}
local Set = {
	[RealtimeEventNamesModule.MomentsCommentReaction] = true,
	[RealtimeEventNamesModule.MomentsCommentDelete] = true,
	[RealtimeEventNamesModule.MomentsCommentReport] = true,
	[RealtimeEventNamesModule.MomentsCommentAuthorBlock] = true
}

local function emit(Counter, p1, p2) --[[ Line: 61 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: RealtimeTelemetryEmitterModule (copy), RealtimeTelemetryActionListModule (copy)
	(p2 or RealtimeTelemetryEmitterModule.emit)(RealtimeTelemetryActionListModule[Counter], p1)
end

return {
	reportMomentsComments = function(p1, p2, p3)
		-- upvalues: Map (copy), RealtimeTelemetryEmitterModule (copy), RealtimeTelemetryActionListModule (copy), emit (copy)
		local Entry = Map[p1]
		
		if Entry == nil then return end
		local Status = Entry.status
		
		if Status == nil and Entry.statusField ~= nil then
			Status = p2[Entry.statusField]
			local StatusLabels = Entry.statusLabels
			
			if StatusLabels ~= nil and Status ~= nil then
				Status = StatusLabels[Status]
			end
		end
		emit(Entry.counter, {
			status = Status or "",
			loadType = p2.loadType,
			surface = p2.surface or "",
			failureReason = p2.failureReason
		}, p3)
	end,
	reportMomentsCommentAction = function(p1, p2, p3)
		-- upvalues: Set (copy), RealtimeTelemetryEmitterModule (copy), RealtimeTelemetryActionListModule (copy), emit (copy)
		if Set[p1] then
			emit(p1, {
				status = p2.status or "",
				action = p2.action,
				surface = p2.surface or "",
				failureReason = p2.failureReason
			}, p3)
		end
	end
}