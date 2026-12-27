local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local HttpService = game:GetService("HttpService")
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local _ = require(FriendsCalling.Stores.GetRecentCallsStore.createRecentCallsStore)
local LogFriendsCallingTelemetryModule = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)

local function serializeRecentCalls(RecentCalls)
	local List = {}
	
	for _, recentCall in RecentCalls do
		local Call = recentCall.call
		local CallInstance = nil
		
		if Call then
			local Participants = {}
			
			for _, participant in Call.participants do
				table.insert(Participants, {
					userId = participant.userId,
					status = participant.status.Name,
					leaveReason = participant.leaveReason,
					volume = participant.volume,
					isLocalMuted = participant.isLocalMuted,
					isSpeaking = participant.isSpeaking,
					error = participant.error
				})
			end
			CallInstance = {
				callId = Call.callId,
				phase = Call.phase.Name,
				initiatorUserId = Call.initiatorUserId,
				endReason = Call.endReason.Name,
				volume = Call.volume,
				isDeafened = Call.isDeafened,
				conversationId = Call.conversationId,
				participants = Participants
			}
		end
		table.insert(List, {
			callId = recentCall.callId,
			updatedAt = recentCall.updatedAt,
			callInstance = CallInstance,
			callingState = recentCall.callingState
		})
	end
	return List
end

local function joinIds(CallIds): string
	local List = {}
	
	for _, callId in CallIds do
		table.insert(List, (tostring(callId)))
	end
	return table.concat(List, ",")
end

local function toUnpaddedBase64(Json): string
	return (string.gsub(buffer.tostring(game:GetService("EncodingService"):Base64Encode(buffer.fromstring(Json))), "=+$", ""))
end

local function getLogUrl(Lowered): string
	-- upvalues: HttpService (copy), toUnpaddedBase64 (copy)
	return `https://console.backtrace.rbx.com/p/LogReports/debug?time=all&filters={toUnpaddedBase64((HttpService:JSONEncode({ { "reportId", "equal", Lowered } })))}`
end

return function(LogReporterService, Attributes)
	-- upvalues: HttpService (copy), getLogUrl (copy), toUnpaddedBase64 (copy), joinIds (copy), serializeRecentCalls (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy)
	local Lowered = string.lower(HttpService:GenerateGUID(false))
	local LogUrl = getLogUrl(Lowered)
	local Acf7a0a09d95195b4c5199480f9af1a3a0f8385c0485140f38ce5e9bc280060b = toUnpaddedBase64("acf7a0a09d95195b4c5199480f9af1a3a0f8385c0485140f38ce5e9bc280060b")
	local Description = Attributes.description
	
	if utf8.len(Description) ~= nil and utf8.len(Description) > 256 then
		Description = string.sub(Description, 1, utf8.offset(Description, 257) - 1) .. "…"
	end
	local RecentCall = Attributes.recentCalls[1]
	local Status = if RecentCall and RecentCall.callingState then RecentCall.callingState.status else nil
	local CallIds = {}
	
	for _, recentCall in Attributes.recentCalls do
		table.insert(CallIds, recentCall.callId)
	end
	local config = {
		report_type = "friends_calling_bug_bash",
		reportId = Lowered,
		description = Description,
		userId = if Attributes.userId == nil then "" else tostring(Attributes.userId),
		username = Attributes.username or "",
		host = if Attributes.isInExperience then "in_experience" else "in_app",
		placeId = tostring(game.PlaceId),
		callId = if RecentCall then RecentCall.callId else "",
		callPhase = if RecentCall and RecentCall.call then RecentCall.call.phase.Name else "",
		callingStatus = if type(Status) == "string" then Status else "",
		recentCallIds = joinIds(CallIds),
		reportedUserIds = joinIds(Attributes.reportedUserIds)
	}
	local Success, Result = pcall(HttpService.JSONEncode, HttpService, (serializeRecentCalls(Attributes.recentCalls)))
	LogReporterService:ReportMultipleLogs(Acf7a0a09d95195b4c5199480f9af1a3a0f8385c0485140f38ce5e9bc280060b, Lowered, "friends_calling_bug_bash", config, {
		description = Attributes.description,
		recentCalls = if Success then Result else `JSONEncode failed: {Result}`
	}, 2)
	
	if FFlagFriendsCallingDebugTraceLuaModule then
		LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.BugBashReport, FriendsCallingTelemetryEventModule.BugBashReportSubmitted, FriendsCallingTelemetryEventTypeModule.UserAction, config.callId, {
			reportId = Lowered,
			host = config.host,
			callPhase = config.callPhase,
			callingStatus = config.callingStatus,
			recentCallIds = config.recentCallIds,
			reportedUserCount = #Attributes.reportedUserIds
		})
	end
	return { reportId = Lowered, logUrl = LogUrl }
end