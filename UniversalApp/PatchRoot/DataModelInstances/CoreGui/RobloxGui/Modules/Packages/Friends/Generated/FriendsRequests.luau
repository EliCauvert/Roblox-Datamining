local SendRequestFunction = require(script:FindFirstAncestor("Friends").Parent.HttpClient.buildRequest).sendRequest
local config = {
	AcceptFriendRequestFromUserId = {
		base = "friends",
		from = "modules/app-common/data-hydration/src/Friends/Requests/AcceptFriendRequestFromUserId.lua:17-26",
		method = "POST",
		name = "AcceptFriendRequestFromUserId",
		path = "/v1/users/{targetUserId}/accept-friend-request",
		shouldSendAnalytics = false,
		retry = { maxRetryCount = 3 }
	},
	ClearNewFriendRequests = {
		analyticsKey = "friends.clear-new-friend-requests",
		base = "friends",
		from = "modules/app-common/data-hydration/src/FriendsRequests/Requests/ClearNewFriendRequests.lua:13-23",
		method = "DELETE",
		name = "ClearNewFriendRequests",
		path = "/v1/my/new-friend-requests",
		retry = { maxRetryCount = 4 }
	},
	DeclineFriendRequestFromUserId = {
		base = "friends",
		from = "modules/app-common/data-hydration/src/Friends/Requests/DeclineFriendRequestFromUserId.lua:17-26",
		method = "POST",
		name = "DeclineFriendRequestFromUserId",
		path = "/v1/users/{targetUserId}/decline-friend-request",
		shouldSendAnalytics = false,
		retry = { maxRetryCount = 3 }
	},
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
	GetFriendRequestsCount = {
		analyticsKey = "friends.get-friend-requests-count",
		base = "friends",
		from = "modules/app-common/data-hydration/src/FriendsRequests/Requests/GetFriendRequestsCount.lua:13-24",
		method = "GET",
		name = "GetFriendRequestsCount",
		path = "/v1/user/friend-requests/count"
	},
	GetFriendsCountFromUserId = {
		base = "friends",
		from = "modules/app-common/data-hydration/src/Friends/Requests/GetFriendsCountFromUserId.lua:25-35",
		method = "GET",
		name = "GetFriendsCountFromUserId",
		path = "/v1/users/{targetUserId}/friends/count",
		shouldSendAnalytics = false
	},
	GetFriendsRequests = {
		analyticsKey = "friends.get-friend-requests",
		base = "friends",
		from = "modules/app-common/data-hydration/src/FriendsRequests/Requests/GetFriendsRequests.lua:20-45",
		method = "GET",
		name = "GetFriendsRequests",
		path = "/v1/my/friends/requests",
		pagination = {
			requestField = "cursor",
			token = { path = "nextPageCursor" }
		},
		query = {
			cursor = { field = "cursor", kind = "field" },
			limit = { field = "limit", kind = "field" },
			sessionId = { field = "sessionId", kind = "field" },
			uprankUnseen = { kind = "literal", value = "true" }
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
	GetNewFriendRequestsCount = {
		analyticsKey = "friends.get-new-friend-requests-count",
		base = "friends",
		from = "modules/app-common/data-hydration/src/FriendsRequests/Requests/GetNewFriendRequestsCount.lua:13-24",
		method = "GET",
		name = "GetNewFriendRequestsCount",
		path = "/v1/my/new-friend-requests/count"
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
	},
	MultiGetFriendshipStatuses = {
		base = "friends",
		from = "modules/app-common/data-hydration/src/Friends/Requests/MultiGetFriendshipStatuses.lua:30-42",
		method = "GET",
		name = "MultiGetFriendshipStatuses",
		path = "/v1/users/{userId}/friends/statuses",
		shouldSendAnalytics = false,
		userScoped = true,
		query = { userIds = { field = "userIds", kind = "field" } }
	},
	RequestFriendshipFromContactId = {
		base = "friends",
		from = "modules/app-common/data-hydration/src/Friends/Requests/RequestFriendshipFromContactId.lua:20-24",
		method = "POST",
		name = "RequestFriendshipFromContactId",
		path = "/v1/contacts/{contactId}/request-friendship",
		shouldSendAnalytics = false,
		retry = { maxRetryCount = 3 }
	},
	RequestFriendshipFromUserId = {
		base = "friends",
		from = "modules/app-common/data-hydration/src/Friends/Requests/RequestFriendshipFromUserId.lua:22-30",
		method = "POST",
		name = "RequestFriendshipFromUserId",
		path = "/v1/users/{targetUserId}/request-friendship",
		shouldSendAnalytics = false,
		body = {
			friendshipOriginSourceType = { field = "source", kind = "field" }
		},
		retry = { maxRetryCount = 3 }
	}
}

local function decodeAcceptFriendRequestFromUserId(p1)
	return p1
end

local function decodeClearNewFriendRequests(p1)
	return p1
end

local function decodeDeclineFriendRequestFromUserId(p1)
	return p1
end

local function decodeGetFindFriendsPage(p1)
	return p1
end

local function decodeGetFriendRequestsCount(p1)
	return p1
end

local function decodeGetFriendsCountFromUserId(p1)
	return p1
end

local function decodeGetFriendsRequests(p1)
	return p1
end

local function decodeGetFriendsSearch(p1)
	return p1
end

local function decodeGetNewFriendRequestsCount(p1)
	return p1
end

local function decodeGetOnlineFriends(p1)
	return p1
end

local function decodeMultiGetFriendshipStatuses(p1)
	return p1
end

local function decodeRequestFriendshipFromContactId(p1)
	return p1
end

local function decodeRequestFriendshipFromUserId(p1)
	return p1
end

return {
	definitions = table.freeze(config),
	AcceptFriendRequestFromUserId = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeAcceptFriendRequestFromUserId (copy)
		return SendRequestFunction(config.AcceptFriendRequestFromUserId, p1, { decode = p2 or decodeAcceptFriendRequestFromUserId })
	end,
	ClearNewFriendRequests = function(p1)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeClearNewFriendRequests (copy)
		return SendRequestFunction(config.ClearNewFriendRequests, nil, { decode = p1 or decodeClearNewFriendRequests })
	end,
	DeclineFriendRequestFromUserId = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeDeclineFriendRequestFromUserId (copy)
		return SendRequestFunction(config.DeclineFriendRequestFromUserId, p1, { decode = p2 or decodeDeclineFriendRequestFromUserId })
	end,
	GetFindFriendsPage = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetFindFriendsPage (copy)
		return SendRequestFunction(config.GetFindFriendsPage, p1, { decode = p2 or decodeGetFindFriendsPage })
	end,
	GetFriendRequestsCount = function(p1)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetFriendRequestsCount (copy)
		return SendRequestFunction(config.GetFriendRequestsCount, nil, { decode = p1 or decodeGetFriendRequestsCount })
	end,
	GetFriendsCountFromUserId = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetFriendsCountFromUserId (copy)
		return SendRequestFunction(config.GetFriendsCountFromUserId, p1, { decode = p2 or decodeGetFriendsCountFromUserId })
	end,
	GetFriendsRequests = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetFriendsRequests (copy)
		return SendRequestFunction(config.GetFriendsRequests, p1, { decode = p2 or decodeGetFriendsRequests })
	end,
	GetFriendsSearch = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetFriendsSearch (copy)
		return SendRequestFunction(config.GetFriendsSearch, p1, { decode = p2 or decodeGetFriendsSearch })
	end,
	GetNewFriendRequestsCount = function(p1)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetNewFriendRequestsCount (copy)
		return SendRequestFunction(config.GetNewFriendRequestsCount, nil, { decode = p1 or decodeGetNewFriendRequestsCount })
	end,
	GetOnlineFriends = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeGetOnlineFriends (copy)
		return SendRequestFunction(config.GetOnlineFriends, p1, { decode = p2 or decodeGetOnlineFriends })
	end,
	MultiGetFriendshipStatuses = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeMultiGetFriendshipStatuses (copy)
		return SendRequestFunction(config.MultiGetFriendshipStatuses, p1, { decode = p2 or decodeMultiGetFriendshipStatuses })
	end,
	RequestFriendshipFromContactId = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeRequestFriendshipFromContactId (copy)
		return SendRequestFunction(config.RequestFriendshipFromContactId, p1, { decode = p2 or decodeRequestFriendshipFromContactId })
	end,
	RequestFriendshipFromUserId = function(p1, p2)
		-- upvalues: SendRequestFunction (copy), config (copy), decodeRequestFriendshipFromUserId (copy)
		return SendRequestFunction(config.RequestFriendshipFromUserId, p1, { decode = p2 or decodeRequestFriendshipFromUserId })
	end
}