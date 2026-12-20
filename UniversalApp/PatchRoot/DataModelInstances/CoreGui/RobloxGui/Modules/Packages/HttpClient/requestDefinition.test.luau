local Parent = script:FindFirstAncestor("HttpClient").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BuildRequestModule = require(script.Parent.buildRequest)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local config = {
	name = "GetUserVote",
	method = "GET",
	base = "games",
	path = "/v1/games/{universeId}/votes/user",
	retry = false,
	shouldSendAnalytics = false,
	query = { format = { kind = "literal", value = "json" } }
}
local config1 = {
	name = "GetChartsPage",
	method = "POST",
	base = "apis",
	path = "/charts-api/v1/charts-page",
	bodyField = "message",
	encoding = "protobuf",
	isStreaming = true,
	retry = false,
	shouldSendAnalytics = false,
	pagination = {
		requestField = "feed_page_token",
		token = { pageEntry = "charts_feed", field = "next_page_token" }
	}
}
DescribeFunction("RequestDefinition", function()
	-- upvalues: ItFunction (copy), Callback (copy), BuildRequestModule (copy), config (copy), config1 (copy), ExpectFunction (copy)
	ItFunction("sends a JSON GET and an SDUI protobuf stream through the same sendRequest", function()
		-- upvalues: Callback (upval), BuildRequestModule (upval), config (upval), config1 (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return if p1.method == "GET" then {
				ok = true,
				status = 200,
				body = "{\"canVote\":true}",
				headers = {}
			} else {
				ok = true,
				status = 200,
				body = "frame1frame2",
				headers = {}
			}
		end)
		CallbackResult.respondChunks(function(p1)
			return if p1.method == "POST" then { "frame1", "frame2" } else nil
		end)
		local v1, v2 = BuildRequestModule.sendRequest(config, { universeId = 123 }, nil, CallbackResult):await()
		local List1 = {}
		local v3, v4 = BuildRequestModule.sendRequest(config1, {
			message = {
				encode = function(_)
					return buffer.fromstring("\b\1")
				end
			}
		}, {
			onMessage = function(p1)
				-- upvalues: List1 (copy)
				table.insert(List1, p1)
			end,
			decode = function(Buf): string
				return buffer.tostring(Buf)
			end
		}, CallbackResult):await()
		ExpectFunction(v1).toBe(true)
		ExpectFunction(v2).toEqual({ canVote = true })
		ExpectFunction(List[1].url).toBe("https://games.roblox.com/v1/games/123/votes/user?format=json")
		ExpectFunction(List[1].body).toBeNil()
		ExpectFunction(List[1].headers.Accept).toBe("application/json")
		ExpectFunction(List1).toEqual({ "frame1", "frame2" })
		ExpectFunction(v3).toBe(true)
		ExpectFunction(v4).toBe("frame1frame2")
		ExpectFunction(List[2].url).toBe("https://apis.roblox.com/charts-api/v1/charts-page")
		ExpectFunction(List[2].body).toBe("\b\1")
		local Headers = List[2].headers
		ExpectFunction(Headers.Accept).toBe("application/x-protobuf")
		ExpectFunction(Headers["Content-Type"]).toBe("application/x-protobuf")
	end)
	ItFunction("takes priority and the transport timeout from the definition, read per send; a send's own replace them", function()
		-- upvalues: BuildRequestModule (upval), ExpectFunction (upval), config (upval)
		local v1 = 1500
		local config1 = {
			name = "GetProfiles",
			method = "POST",
			base = "apis",
			path = "/user-profile-api/v1/user/profiles/get-profiles",
			retry = false,
			shouldSendAnalytics = false,
			priority = 0,
			transportTimeoutMs = function()
				-- upvalues: v1 (ref)
				return v1
			end
		}
		local FetchOptions = BuildRequestModule.buildFetchOptions(config1, nil)
		ExpectFunction(FetchOptions.priority).toBe(0)
		ExpectFunction(FetchOptions.timeoutMs).toBe(1500)
		v1 = 3000
		ExpectFunction(BuildRequestModule.buildFetchOptions(config1, nil).timeoutMs).toBe(3000)
		local FetchOptions1 = BuildRequestModule.buildFetchOptions(config1, nil, { priority = 2, timeoutMs = 500 })
		ExpectFunction(FetchOptions1.priority).toBe(2)
		ExpectFunction(FetchOptions1.timeoutMs).toBe(500)
		local FetchOptions2 = BuildRequestModule.buildFetchOptions(config, { universeId = 1 })
		ExpectFunction(FetchOptions2.priority).toBeNil()
		ExpectFunction(FetchOptions2.timeoutMs).toBeNil()
	end)
	ItFunction("URL-encodes a path field the definition names in pathEncode, and only that field", function()
		-- upvalues: BuildRequestModule (upval), ExpectFunction (upval)
		ExpectFunction(BuildRequestModule.buildFetchOptions({
			name = "GetSuggestions",
			method = "GET",
			base = "apis",
			path = "/games-autocomplete/v2/get-suggestion/{prefix}/{kind}",
			retry = false,
			shouldSendAnalytics = false,
			pathEncode = { prefix = "url" }
		}, { prefix = "obby & more", kind = "a b" }).url).toBe("https://apis.roblox.com/games-autocomplete/v2/get-suggestion/obby%20%26%20more/a b")
	end)
	ItFunction("encodes query keys and values as lua-apps' UrlBuilder does (encodeURIComponent)", function()
		-- upvalues: BuildRequestModule (upval), ExpectFunction (upval)
		ExpectFunction(BuildRequestModule.buildFetchOptions({
			name = "Search",
			method = "GET",
			base = "apis",
			path = "/search",
			retry = false,
			shouldSendAnalytics = false,
			query = {
				["a b"] = { kind = "field", field = "term" },
				ids = { kind = "field", field = "ids" }
			}
		}, {
			term = "obby & more=1 caf" .. utf8.char(233) .. " 'x'(!)~*",
			ids = { "a/b", "c" }
		}).url).toBe("https://apis.roblox.com/search?a%20b=obby%20%26%20more%3D1%20caf%C3%A9%20'x'(!)~*&ids=a%2Fb&ids=c")
	end)
	ItFunction("builds the query in wire-key order and drops what a flag or a nil field leaves out", function()
		-- upvalues: BuildRequestModule (upval), ExpectFunction (upval)
		local Flag = true
		local config = {
			name = "GetIcons",
			method = "POST",
			base = "thumbnails",
			path = "/v1/icons/{kind}",
			query = {
				format = { kind = "literal", value = "png" },
				size = { kind = "field", field = "size" },
				universeIds = { kind = "field", field = "ids" },
				tag = {
					kind = "flag",
					field = "tag",
					enabled = function()
						-- upvalues: Flag (ref)
						return Flag
					end
				}
			},
			body = {
				version = { kind = "literal", value = 2 },
				name = { kind = "field", field = "name" }
			},
			headers = { ["friends-sort"] = { kind = "field", field = "sortId" } }
		}
		local config1 = {
			kind = "game",
			size = "150x150",
			tag = "t",
			name = "n",
			ids = { 3, 1, 2 }
		}
		local FetchOptions = BuildRequestModule.buildFetchOptions(config, config1)
		ExpectFunction(FetchOptions.url).toBe("https://thumbnails.roblox.com/v1/icons/game?format=png&size=150x150&tag=t&universeIds=3&universeIds=1&universeIds=2")
		ExpectFunction(FetchOptions.body).toEqual({ version = 2, name = "n" })
		ExpectFunction(FetchOptions.headers).toEqual({ Accept = "application/json" })
		Flag = false
		config1.ids = {}
		config1.sortId = "s-1"
		local FetchOptions1 = BuildRequestModule.buildFetchOptions(config, config1)
		ExpectFunction(FetchOptions1.url).toBe("https://thumbnails.roblox.com/v1/icons/game?format=png&size=150x150")
		ExpectFunction(FetchOptions1.headers["friends-sort"]).toBe("s-1")
	end)
end)
DescribeFunction("nextRequest with a loadedCount token", function()
	-- upvalues: ItFunction (copy), BuildRequestModule (copy), ExpectFunction (copy), config1 (copy), config (copy)
	local config2 = {
		name = "GetConnectionsByEntityId",
		method = "GET",
		base = "games",
		path = "/v1/connections",
		retry = false,
		shouldSendAnalytics = false,
		pagination = {
			requestField = "cursor",
			token = { loadedCount = true, totalPath = "totalConnections" }
		}
	}
	ItFunction("asks for the next page with the loaded count as a string, and ends when the count reaches the total", function()
		-- upvalues: BuildRequestModule (upval), config2 (copy), ExpectFunction (upval)
		local config = { entityId = "42", cursor = "" }
		ExpectFunction((BuildRequestModule.nextRequest(config2, config, { totalConnections = 9 }, nil, 3))).toEqual({ entityId = "42", cursor = "3" })
		ExpectFunction(config.cursor).toBe("")
		ExpectFunction(BuildRequestModule.nextRequest(config2, config, { totalConnections = 9 }, nil, 9)).toBeNil()
		ExpectFunction(BuildRequestModule.nextRequest(config2, config, { totalConnections = 9 }, nil, 12)).toBeNil()
		ExpectFunction(BuildRequestModule.nextRequest(config2, config, { totalConnections = 9 }, nil, nil)).toBeNil()
	end)
	ItFunction("ends paging when the response has no total (lua-apps: totalCount = totalConnections or 0)", function()
		-- upvalues: ExpectFunction (upval), BuildRequestModule (upval), config2 (copy)
		ExpectFunction(BuildRequestModule.nextRequest(config2, { entityId = "42" }, {}, nil, 3)).toBeNil()
		ExpectFunction(BuildRequestModule.nextRequest(config2, { entityId = "42" }, { totalConnections = "9" }, nil, 3)).toBeNil()
	end)
	ItFunction("sends the first page with an empty cursor (lua-apps: the cursor state starts as \"\")", function()
		-- upvalues: ExpectFunction (upval), BuildRequestModule (upval), config2 (copy), config1 (upval), config (upval)
		ExpectFunction(BuildRequestModule.firstRequest(config2, { entityId = "42" })).toEqual({ entityId = "42", cursor = "" })
		ExpectFunction(BuildRequestModule.firstRequest(config1, { a = 1 })).toEqual({ a = 1 })
		ExpectFunction(BuildRequestModule.firstRequest(config, { a = 1 })).toEqual({ a = 1 })
	end)
end)