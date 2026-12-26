-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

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
	
	for _, RecentCall in RecentCalls do
		local Call = RecentCall.call
		local CallInstance = nil
		
		if Call then
			local Participants = {}
			
			for _, Participant in Call.participants do
				table.insert(Participants, {
					userId = Participant.userId,
					status = Participant.status.Name,
					leaveReason = Participant.leaveReason,
					volume = Participant.volume,
					isLocalMuted = Participant.isLocalMuted,
					isSpeaking = Participant.isSpeaking,
					error = Participant.error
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
			callId = RecentCall.callId,
			updatedAt = RecentCall.updatedAt,
			callInstance = CallInstance,
			callingState = RecentCall.callingState
		})
	end
	return List
end

local function joinIds(CallIds): string
	local List = {}
	
	for _, CallId in CallIds do
		table.insert(List, (tostring(CallId)))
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
	
	for _, RecentCall1 in Attributes.recentCalls do
		table.insert(CallIds, RecentCall1.callId)
	end
	local Data = {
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
	LogReporterService:ReportMultipleLogs(Acf7a0a09d95195b4c5199480f9af1a3a0f8385c0485140f38ce5e9bc280060b, Lowered, "friends_calling_bug_bash", Data, {
		description = Attributes.description,
		recentCalls = if Success then Result else `JSONEncode failed: {Result}`
	}, 2)
	
	if FFlagFriendsCallingDebugTraceLuaModule then
		LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.BugBashReport, FriendsCallingTelemetryEventModule.BugBashReportSubmitted, FriendsCallingTelemetryEventTypeModule.UserAction, Data.callId, {
			reportId = Lowered,
			host = Data.host,
			callPhase = Data.callPhase,
			callingStatus = Data.callingStatus,
			recentCallIds = Data.recentCallIds,
			reportedUserCount = #Attributes.reportedUserIds
		})
	end
	return { reportId = Lowered, logUrl = LogUrl }
end