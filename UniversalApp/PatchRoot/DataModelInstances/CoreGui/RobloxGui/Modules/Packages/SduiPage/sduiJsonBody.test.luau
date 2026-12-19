local Parent = script:FindFirstAncestor("SduiPage").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local EncodeStreamFrameModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.encodeStreamFrame)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local RequestUrlFunction = require(Parent.HttpClient.buildRequest).requestUrl
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetSduiCapabilitiesModule = require(Parent.SduiBuilder.getSduiCapabilities)
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local SearchResultsPage = require(Parent.ServiceContractsProto).apppageplatform.search.search_results_page
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
local Frozen = table.freeze({ searchKeyword = "obby & tycoon", searchUuid = "search-1" })
local Count = 0

local function jsonPage()
	-- upvalues: Count (ref)
	Count += 1
	
	return table.freeze({
		route = "SearchPage",
		adapter = "sdui",
		name = `SduiJsonBody{Count}`,
		data = table.freeze({
			request = table.freeze({
				name = "GetSduiJsonBodyPage",
				method = "POST",
				base = "apis",
				path = "/sdui-json-body/v1/page-stream",
				bodyField = "message",
				encoding = "json",
				responseEncoding = "protobuf",
				isStreaming = true,
				query = table.freeze({
					searchQuery = table.freeze({ kind = "field", field = "searchQuery" }),
					sessionId = table.freeze({ kind = "field", field = "sessionId" })
				})
			})
		}),
		requestOptions = table.freeze({
			requestFields = table.freeze({
				searchQuery = table.freeze({ routeParameter = "searchKeyword" }),
				sessionId = table.freeze({ routeParameter = "searchUuid" })
			})
		}),
		sduiPage = table.freeze({
			enableTemplateCache = true,
			clientCapabilities = true,
			surfaceKey = `SduiJsonBodySurface{Count}`,
			proto = table.freeze({
				package = "apppageplatform.search.search_results_page",
				response = "GetSearchResultsPageResponse"
			})
		})
	})
end

local function responseBody()
	-- upvalues: SearchResultsPage (copy), EncodeStreamFrameModule (copy)
	return EncodeStreamFrameModule(buffer.tostring(SearchResultsPage.GetSearchResultsPageResponse.jsonDecode({
		page_entries = {
			{
				page_entry = { roblox_component = "Title", identifier = "" }
			}
		},
		templates = {
			["t-title"] = {
				roblox_component = "Title",
				template = {
					text = {
						shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
						props = { text = { literal = "Results" } }
					}
				}
			}
		}
	}):encode()))
end

local function sendPage(Definition)
	-- upvalues: v1 (ref), responseBody (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), Frozen (copy), ExpectFunction (copy)
	local v2 = nil
	v1.respond(function(p1)
		-- upvalues: v2 (ref), responseBody (upval)
		v2 = p1
		
		return {
			ok = true,
			status = 200,
			body = responseBody(),
			headers = {}
		}
	end)
	local Page = CreatePageFunction({
		definition = Definition,
		adapter = CreateSduiAdapterModule(Definition, nil, Frozen)
	})
	Page.load()
	ExpectFunction(Page.uiStatus(false)).toBe("Resolved")
	
	return v2
end

local function _(p1, p2, p3, p4)
	return p1.encodeRequest(p2.data.request, p3, nil, p4)
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy)
	v1 = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	InstallTestEnvironmentModule()
end)
DescribeFunction("a JSON-body SDUI page", function()
	-- upvalues: ItFunction (copy), TryJsonDecodeFunction (copy), sendPage (copy), jsonPage (copy), ExpectFunction (copy), GetSduiCapabilitiesModule (copy), GetSduiTemplateStoreModule (copy), RequestUrlFunction (copy), CreateSduiAdapterModule (copy), Frozen (copy)
	ItFunction("SHOULD post its declared request fields under their wire names as the JSON body", function()
		-- upvalues: TryJsonDecodeFunction (upval), sendPage (upval), jsonPage (upval), ExpectFunction (upval)
		local TryJsonDecodeResult = TryJsonDecodeFunction(sendPage(jsonPage()).body)
		ExpectFunction(TryJsonDecodeResult.searchQuery).toBe("obby & tycoon")
		ExpectFunction(TryJsonDecodeResult.sessionId).toBe("search-1")
	end)
	ItFunction("SHOULD send the template map and the client capabilities in proto JSON form", function()
		-- upvalues: TryJsonDecodeFunction (upval), sendPage (upval), jsonPage (upval), ExpectFunction (upval), GetSduiCapabilitiesModule (upval), GetSduiTemplateStoreModule (upval)
		local TryJsonDecodeResult = TryJsonDecodeFunction(sendPage(jsonPage()).body)
		ExpectFunction(TryJsonDecodeResult.cachedRobloxComponentToTemplateId).toBeNil()
		ExpectFunction(TryJsonDecodeResult.clientCapabilities).toEqual(GetSduiCapabilitiesModule().buildClientCapabilities():jsonEncode())
		ExpectFunction(TryJsonDecodeResult.client_capabilities).toBeNil()
		local JsonPageResult = jsonPage()
		GetSduiTemplateStoreModule().applyLive({
			locale = "en_us",
			isCompleteMapping = false,
			surfaceKey = JsonPageResult.sduiPage.surfaceKey,
			templates = {
				["cached-title"] = { kind = { type = "text", value = {} } }
			},
			mapping = { Title = "cached-title" }
		})
		local TryJsonDecodeResult1 = TryJsonDecodeFunction(sendPage(JsonPageResult).body)
		ExpectFunction(TryJsonDecodeResult1.cachedRobloxComponentToTemplateId).toEqual({ Title = "cached-title" })
		ExpectFunction(TryJsonDecodeResult1.cached_roblox_component_to_template_id).toBeNil()
	end)
	ItFunction("SHOULD fill the request's URL query from the values its body carries", function()
		-- upvalues: ExpectFunction (upval), sendPage (upval), jsonPage (upval), RequestUrlFunction (upval)
		ExpectFunction(sendPage(jsonPage()).url).toBe(`{RequestUrlFunction("apis", "/sdui-json-body/v1/page-stream")}?searchQuery=obby%20%26%20tycoon&sessionId=search-1`)
	end)
	ItFunction("SHOULD post the page's fields with the item's cause as the body of an item send", function()
		-- upvalues: jsonPage (upval), CreateSduiAdapterModule (upval), Frozen (upval), ExpectFunction (upval)
		local JsonPageResult = jsonPage()
		local EncodeRequestResult = CreateSduiAdapterModule(JsonPageResult, nil, Frozen).encodeRequest(JsonPageResult.data.request, nil, nil, { item = { key = "item-1", input = {} } })
		local Message = EncodeRequestResult.request.message
		ExpectFunction(Message.searchQuery).toBe("obby & tycoon")
		ExpectFunction(Message.sessionId).toBe("search-1")
		ExpectFunction(EncodeRequestResult.request.searchQuery).toBe("obby & tycoon")
	end)
	ItFunction("SHOULD post a next page's postBody as the body and fill its query from it", function()
		-- upvalues: jsonPage (upval), CreateSduiAdapterModule (upval), Frozen (upval), ExpectFunction (upval)
		local JsonPageResult = jsonPage()
		local PostBody = {
			searchQuery = "next query",
			sessionId = "search-2",
			pageToken = "t2"
		}
		local EncodeRequestResult = CreateSduiAdapterModule(JsonPageResult, nil, Frozen).encodeRequest(JsonPageResult.data.request, {
			url = "https://apis.roblox.com/next",
			payload = { postBody = PostBody }
		}, nil, nil)
		ExpectFunction(EncodeRequestResult.request.message).toEqual(PostBody)
		ExpectFunction(EncodeRequestResult.request.searchQuery).toBe("next query")
		ExpectFunction(EncodeRequestResult.request.sessionId).toBe("search-2")
	end)
end)