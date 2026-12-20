local JestGlobalsModule = require(script:FindFirstAncestor("RobloxAppHost").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local HttpService = game:GetService("HttpService")
local CreateSduiCaptureModule = require(script.Parent.createSduiCapture)
local config = {
	userId = 4242,
	name = "SeededUser",
	displayName = "Seeded Display"
}

local function readRequest(_, p1)
	return {
		platform = if p1 == "app" then "PLATFORM_APP" elseif p1 == "web" then "PLATFORM_WEB" else nil,
		capabilities = { "CAPABILITY_A" },
		body = `{p1}-cleared`
	}
end

local function setup(p1, p2, p3)
	-- upvalues: CreateSduiCaptureModule (copy), config (copy), readRequest (copy)
	local List = {}
	local P3 = p2 or { ok = true, status = 200, body = "wrote it", headers = {} }
	local SduiCaptureModule = CreateSduiCaptureModule({
		transport = {
			request = function(p4, Callback: (any) -> ())
				-- upvalues: List (copy), P3 (copy)
				table.insert(List, p4)
				Callback(P3)
				
				return function() end
			end
		},
		getUser = function()
			-- upvalues: config (upval)
			return config
		end,
		readRequest = readRequest,
		decodeResponse = function()
			-- upvalues: p1 (copy)
			return p1
		end,
		decodeFrames = function()
			-- upvalues: p3 (copy)
			return p3
		end,
		today = function(): string
			return "2026-12-04"
		end,
		clock = function(): string
			return "12:00:00"
		end
	})
	
	return SduiCaptureModule, List, function(Body)
		-- upvalues: SduiCaptureModule (copy)
		local PrepareResult, PrepareResult2 = SduiCaptureModule.prepare({
			method = "POST",
			url = "https://apis.roblox.com/charts-api/v1/charts-page?x=1",
			body = Body
		})
		SduiCaptureModule.complete(PrepareResult2, { ok = true, status = 200, body = "bytes", headers = {} })
		
		return PrepareResult2, PrepareResult
	end, function(p4): string
		-- upvalues: SduiCaptureModule (copy)
		local v1 = ""
		SduiCaptureModule.save(p4, "response.json", function(p5)
			-- upvalues: v1 (ref)
			v1 = p5
		end)
		
		return v1
	end
end

DescribeFunction("createSduiCapture", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), HttpService (copy), DescribeFunction (copy)
	ItFunction("sends the request on with the cached template map cleared, and lists the response", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local TemplatesChartsFeed1, _, TemplatesChartsFeed13 = setup("{\"templates\":{\"charts-feed-1\":{}}}")
		local App, App2 = TemplatesChartsFeed13("app")
		ExpectFunction(App2.body).toBe("app-cleared")
		local EntriesResult = TemplatesChartsFeed1.entries()
		ExpectFunction(#EntriesResult).toBe(1)
		ExpectFunction(EntriesResult[1].id).toBe(App)
		ExpectFunction(EntriesResult[1].path).toBe("/charts-api/v1/charts-page")
		ExpectFunction(EntriesResult[1].templateIds).toEqual({ "charts-feed-1" })
		ExpectFunction(EntriesResult[1].refused).toBeNil()
	end)
	ItFunction("ignores a request that is not a page request", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local config = { method = "GET", url = "https://x.roblox.com/y" }
		local PrepareResult, PrepareResult2 = setup("{}").prepare(config)
		ExpectFunction(PrepareResult).toBe(config)
		ExpectFunction(PrepareResult2).toBeNil()
	end)
	ItFunction("refuses a request that did not carry PLATFORM_APP, without posting", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, Templates2, Templates3, Templates4 = setup("{\"templates\":{}}")
		ExpectFunction(Templates4((Templates3("web")))).toContain("refused: the request did not carry client_capabilities.platform = PLATFORM_APP")
		ExpectFunction(Templates4((Templates3("none")))).toContain("refused")
		ExpectFunction(#Templates2).toBe(0)
	end)
	ItFunction("refuses a response still holding the user's id after stripping, without posting", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, TemplatesPageEntriesTitleHelloNote42422, TemplatesPageEntriesTitleHelloNote42423, TemplatesPageEntriesTitleHelloNote42424 = setup("{\"templates\":{},\"pageEntries\":[{\"title\":\"Hello\",\"note\":\"4242\"}]}")
		ExpectFunction(TemplatesPageEntriesTitleHelloNote42424(TemplatesPageEntriesTitleHelloNote42423("app"))).toContain("the signed-in user's id still appears")
		ExpectFunction(#TemplatesPageEntriesTitleHelloNote42422).toBe(0)
	end)
	ItFunction("refuses the user's name inside the templates too", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, TemplatesFeedTextSeededUser2, TemplatesFeedTextSeededUser3, TemplatesFeedTextSeededUser4 = setup("{\"templates\":{\"feed\":{\"text\":\"SeededUser\"}}}")
		ExpectFunction(TemplatesFeedTextSeededUser4(TemplatesFeedTextSeededUser3("app"))).toContain("name still appears")
		ExpectFunction(#TemplatesFeedTextSeededUser2).toBe(0)
	end)
	ItFunction("posts the stripped response with provenance to the sink", function()
		-- upvalues: setup (upval), ExpectFunction (upval), HttpService (upval)
		local _, TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop2, TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop3, TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop4 = setup("{\"templates\":{\"charts-feed-1\":{}},\"session_id\":\"s\",\"pageEntries\":[{\"userId\":4242,\"title\":\"Top\"}]}")
		ExpectFunction(TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop4(TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop3("app"))).toBe("saved: wrote it")
		ExpectFunction(#TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop2).toBe(1)
		ExpectFunction(TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop2[1].url).toBe("http://localhost:8765/fixture")
		ExpectFunction(TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop2[1].method).toBe("POST")
		local Data = HttpService:JSONDecode(TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop2[1].body)
		ExpectFunction(Data.requestPath).toBe("/charts-api/v1/charts-page")
		ExpectFunction(Data.fileName).toBe("response.json")
		ExpectFunction(Data.fixture.session_id).toBeNil()
		ExpectFunction(Data.fixture.pageEntries[1]).toEqual({ title = "Top" })
		ExpectFunction(Data.fixture.provenance).toEqual({
			source = "dev/roblox-app-host capture panel",
			endpoint = "POST /charts-api/v1/charts-page",
			platform = "PLATFORM_APP",
			signedIn = true,
			date = "2026-12-04",
			cachedTemplateMapSent = false,
			capabilities = { "CAPABILITY_A" },
			templateIds = { "charts-feed-1" },
			strippedKeys = { session_id = 1, userId = 1 }
		})
		ExpectFunction((string.find(TemplatesChartsFeed1SessionIdSPageEntriesUserId4242TitleTop2[1].body, "4242", 1, true))).toBeNil()
	end)
	ItFunction("refuses a file name that is not a plain .json name", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local v1, v2, v3 = setup("{}")
		local App = v3("app")
		local v4 = ""
		v1.save(App, "../x.json", function(p1)
			-- upvalues: v4 (ref)
			v4 = p1
		end)
		ExpectFunction(v4).toContain("not a plain .json file name")
		ExpectFunction(#v2).toBe(0)
	end)
	ItFunction("reports a sink that refused or is not running", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local v1, v2, v3 = setup("{}", {
			ok = false,
			status = 0,
			body = "RequestInternal failed",
			headers = {}
		})
		local App = v3("app")
		local v4 = ""
		v1.save(App, "response.json", function(p1)
			-- upvalues: v4 (ref)
			v4 = p1
		end)
		ExpectFunction(v4).toContain("sink answered 0")
		ExpectFunction(v4).toContain("dev/capture-sink.sh")
		ExpectFunction(#v2).toBe(1)
	end)
	DescribeFunction("a streamed response", function()
		-- upvalues: ItFunction (upval), setup (upval), ExpectFunction (upval), HttpService (upval)
		local list = {
			"{\"templates\":{\"srp-a\":{}},\"session_id\":\"s\",\"pageEntries\":[{\"title\":\"first\",\"userId\":4242}]}",
			"{\"templates\":{\"srp-b\":{}},\"pageEntries\":[{\"title\":\"second\"}]}",
			"{\"templates\":{\"srp-a\":{},\"srp-c\":{}},\"pageEntries\":[{\"title\":\"third\",\"user_id\":7}]}"
		}
		ItFunction("is listed with its frame count and the template ids of all frames", function()
			-- upvalues: setup (upval), list (copy), ExpectFunction (upval)
			local v1, _, v2 = setup("{}", nil, list)
			v2("app")
			local EntriesResultEntry = v1.entries()[1]
			ExpectFunction(EntriesResultEntry.frames).toBe(3)
			ExpectFunction(EntriesResultEntry.templateIds).toEqual({ "srp-a", "srp-b", "srp-c" })
		end)
		ItFunction("is refused for a request that did not carry PLATFORM_APP, without posting", function()
			-- upvalues: setup (upval), list (copy), ExpectFunction (upval)
			local _, v1, v2, v3 = setup("{}", nil, list)
			ExpectFunction(v3(v2("web"))).toContain("refused: the request did not carry client_capabilities.platform = PLATFORM_APP")
			ExpectFunction(#v1).toBe(0)
		end)
		ItFunction("refuses when the user's id is in a later frame, without posting", function()
			-- upvalues: list (copy), setup (upval), ExpectFunction (upval)
			local _, v1, v2, v3 = setup("{}", nil, {
				list[1],
				list[2],
				"{\"templates\":{},\"pageEntries\":[{\"note\":\"4242\"}]}"
			})
			ExpectFunction(v3(v2("app"))).toContain("the signed-in user's id still appears")
			ExpectFunction(#v1).toBe(0)
		end)
		ItFunction("posts the frames in order, stripped in every frame, with the summed strip counts", function()
			-- upvalues: setup (upval), list (copy), ExpectFunction (upval), HttpService (upval)
			local _, v1, v2, v3 = setup("{}", nil, list)
			ExpectFunction(v3(v2("app"))).toBe("saved: wrote it")
			local Data = HttpService:JSONDecode(v1[1].body)
			ExpectFunction(Data.requestPath).toBe("/charts-api/v1/charts-page")
			ExpectFunction(#Data.fixture.frames).toBe(3)
			ExpectFunction(Data.fixture.frames[1].pageEntries[1]).toEqual({ title = "first" })
			ExpectFunction(Data.fixture.frames[2].pageEntries[1]).toEqual({ title = "second" })
			ExpectFunction(Data.fixture.frames[3].pageEntries[1]).toEqual({ title = "third" })
			ExpectFunction(Data.fixture.frames[1].session_id).toBeNil()
			ExpectFunction(Data.fixture.provenance.frameCount).toBe(3)
			ExpectFunction(Data.fixture.provenance.templateIds).toEqual({ "srp-a", "srp-b", "srp-c" })
			ExpectFunction(Data.fixture.provenance.strippedKeys).toEqual({ session_id = 1, userId = 1, user_id = 1 })
			ExpectFunction((string.find(v1[1].body, "4242", 1, true))).toBeNil()
		end)
	end)
end)