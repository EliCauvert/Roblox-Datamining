-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SocialLuaAnalyticsModule = require(script:FindFirstAncestor("UserSearch").Parent.SocialLuaAnalytics)
local DiagEventTypes = SocialLuaAnalyticsModule.Analytics.Enums.DiagEventTypes
local EventNamesModule = require(script.Parent.EventNames)
local Data = {
	Done = game:DefineFastString("UserSearchLoadingTimeDoneStats", "UserSearchLoadingTimeDone"),
	Failed = game:DefineFastString("UserSearchLoadingTimeFailedStats", "UserSearchLoadingTimeFailed")
}
local Data1 = {
	Done = game:DefineFastString("UserSearchLoadingTimeNextPageDoneStats", "UserSearchLoadingTimeNextPageDone"),
	Failed = game:DefineFastString("UserSearchLoadingTimeNextPageFailedStats", "UserSearchLoadingTimeNextPageFailed")
}
local Config = {
	Done = "UserSearchLoadedDone",
	Failed = "UserSearchLoadedFailed"
}
local Config1 = {
	Done = "UserSearchLoadedNextPageDone",
	Failed = "UserSearchLoadedNextPageFailed"
}

return {
	[EventNamesModule.PlayerFriendRequest] = {
		type = DiagEventTypes.Counter,
		name = game:DefineFastString("UserSearchPlayerFriendRequestCounter", "UserSearchPlayerFriendRequest")
	},
	[EventNamesModule.PlayerFriendAccept] = {
		type = DiagEventTypes.Counter,
		name = game:DefineFastString("UserSearchPlayerFriendAcceptCounter", "UserSearchPlayerFriendAccept")
	},
	[EventNamesModule.PlayerTileClick] = {
		type = DiagEventTypes.Counter,
		name = game:DefineFastString("UserSearchPlayerTileClickCounter", "UserSearchPlayerTileClick")
	},
	[EventNamesModule.PlayerTileImpressions] = {
		type = DiagEventTypes.Counter,
		name = game:DefineFastString("UserSearchPlayerTileImpressionsCounter", "UserSearchPlayerTileImpressions"),
		count = function(p1): number
			return if p1 and p1.playerId then #p1.playerId else 0
		end
	},
	[EventNamesModule.UserSearchLoadingTime] = {
		type = DiagEventTypes.Stats,
		name = function(p1)
			-- upvalues: Data1 (copy), Data (copy)
			return if p1.nextPage then Data1[p1.status] else Data[p1.status]
		end,
		stats = function(p1)
			return p1.loadingTime or 0
		end
	},
	[EventNamesModule.UserSearchLoaded] = {
		type = DiagEventTypes.Counter,
		name = function(p1)
			-- upvalues: Config1 (copy), Config (copy)
			return if p1.nextPage then Config1[p1.status] else Config[p1.status]
		end,
		platformSpecificity = SocialLuaAnalyticsModule.Analytics.Enums.PlatformSpecificity.BucketsOnly
	}
}