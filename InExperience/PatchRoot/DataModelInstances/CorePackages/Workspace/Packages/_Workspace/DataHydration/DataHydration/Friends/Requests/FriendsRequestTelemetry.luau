-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpService = game:GetService("HttpService")
local FFlagPresenceRefetchTelemetryRequestIdModule = require(Parent.SharedFlags.FFlagPresenceRefetchTelemetryRequestId)
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local SupportedTelemetryBackends = SocialLuaAnalyticsModule.Analytics.Enums.SupportedTelemetryBackends
local Emitter = SocialLuaAnalyticsModule.Telemetry.createEmitter({
	telemetryImpl = LoggingProtocolModule.default,
	defaultTelemetryConfig = {
		links = "https://docs.google.com/document/d/1uRCdl8pEuiW9wDiOTL39JPMGLhgxtpvVgiXovE8Xof4",
		throttlingThousandths = game:DefineFastInt("FriendsCommonAnalyticsThrottlingThousandths", 10000)
	},
	getSharedInfo = function()
		return {}
	end
})
local FriendsSortFeFindFriendsResponse = SocialLuaAnalyticsModule.Telemetry.new({
	name = "FriendsSortFeFindFriendsResponse",
	description = "User making a request to /FindFriends",
	lastUpdated = { 2026, 6, 18 },
	backendsList = {
		{
			type = SupportedTelemetryBackends.EventIngest,
			format = function(p1, _)
				return p1
			end
		}
	}
})
local NewResult = SocialLuaAnalyticsModule.Telemetry.new({
	name = "FriendsSortFeGetAllOnlineFriendsResponse",
	description = "User making a request to /GetAllOnlineFriends",
	lastUpdated = { 2026, 6, 18 },
	backendsList = {
		{
			type = SupportedTelemetryBackends.EventIngest,
			format = function(p1, _)
				return p1
			end
		}
	}
})

local function safeEmit(p1, p2)
	-- upvalues: Emitter (copy)
	pcall(function()
		-- upvalues: Emitter (upval), p1 (copy), p2 (copy)
		Emitter.emit(p1, p2)
	end)
end

return {
	generateRequestId = function(p1): string
		-- upvalues: FFlagPresenceRefetchTelemetryRequestIdModule (copy), HttpService (copy)
		if FFlagPresenceRefetchTelemetryRequestIdModule and p1 then
			return string.format("friends-sort-refetch-%s", HttpService:GenerateGUID(false))
		else
			return string.format("friends-sort-%s", HttpService:GenerateGUID(false))
		end
	end,
	getRequestOptions = function(p1)
		return if p1 == nil then nil else { headers = { ["friends-sort"] = p1 } }
	end,
	emitFindFriendsResponse = function(RequestId, List)
		-- upvalues: FriendsSortFeFindFriendsResponse (copy), Emitter (copy)
		local Data = {
			sortType = "FriendScore",
			requestId = RequestId,
			friendIds = table.concat(List, ",")
		}
		pcall(function()
			-- upvalues: Emitter (upval), FriendsSortFeFindFriendsResponse (copy), Data (copy)
			Emitter.emit(FriendsSortFeFindFriendsResponse, Data)
		end)
	end,
	emitGetAllOnlineFriendsResponse = function(RequestId, List)
		-- upvalues: NewResult (copy), Emitter (copy)
		local Data = {
			sortType = "Carousel",
			requestId = RequestId,
			friendIds = table.concat(List, ",")
		}
		pcall(function()
			-- upvalues: Emitter (upval), NewResult (copy), Data (copy)
			Emitter.emit(NewResult, Data)
		end)
	end
}