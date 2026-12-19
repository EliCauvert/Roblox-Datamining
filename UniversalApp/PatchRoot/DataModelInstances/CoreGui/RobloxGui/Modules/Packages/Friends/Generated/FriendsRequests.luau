local SendRequestFunction = require(script:FindFirstAncestor("Friends").Parent.HttpClient.buildRequest).sendRequest
local config = {
	GetFindFriendsPage = {
		base = "friends",
		from = "modules/app-common/data-hydration/src/Friends/Requests/GetFindFriendsPage.lua:60-90",
		method = "GET",
		name = "GetFindFriendsPage",
		path = "/v1/users/{userId}/friends/find",
		shouldSendAnalytics = false,
		userScoped = true,
		headers = {
			["friends-sort"] = { field = "requestId", kind = "field" }
		},
		pagination = { requestField = "cursor", token = { path = "NextCursor" } },
		query = {
			cursor = { field = "cursor", kind = "field" },
			limit = { field = "limit", kind = "field" },
			userSort = { field = "userSort", kind = "field" }
		}
	},
	GetFriendsSearch = {
		base = "friends",
		from = "modules/social/friends-menu/src/Requests/GetFriendsSearch.lua:5-13",
		method = "GET",
		name = "GetFriendsSearch",
		path = "/v1/users/{userId}/friends/search",
		shouldSendAnalytics = false,
		userScoped = true,
		query = {
			limit = { field = "limit", kind = "field" },
			query = { field = "query", kind = "field" }
		}
	},
	GetOnlineFriends = {
		base = "friends",
		from = "modules/app-common/data-hydration/src/Friends/Requests/GetOnlineFriends.lua:45-72",
		method = "GET",
		name = "GetOnlineFriends",
		path = "/v1/users/{userId}/friends/online",
		shouldSendAnalytics = false,
		userScoped = true,
		headers = {
			["friends-sort"] = { field = "requestId", kind = "field" }
		}
	}
}

local function decodeGetFindFriendsPage(p1)
	return p1
end

local function decodeGetFriendsSearch(p1)
	return p1
end

local function decodeGetOnlineFriends(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	GetFindFriendsPage = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetFindFriendsPage (copy)
		return SendRequestFunction(config.GetFindFriendsPage, p1, { decode = p2 or decodeGetFindFriendsPage })
	end,
	GetFriendsSearch = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetFriendsSearch (copy)
		return SendRequestFunction(config.GetFriendsSearch, p1, { decode = p2 or decodeGetFriendsSearch })
	end,
	GetOnlineFriends = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetOnlineFriends (copy)
		return SendRequestFunction(config.GetOnlineFriends, p1, { decode = p2 or decodeGetOnlineFriends })
	end
}