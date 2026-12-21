local Parent = script:FindFirstAncestor("SduiPage").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local EncodeStreamFrameModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.encodeStreamFrame)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local RequestUrlFunction = require(Parent.HttpClient.buildRequest).requestUrl
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetSduiCapabilitiesModule = require(Parent.SduiBuilder.getSduiCapabilities)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local SearchResultsPage = require(Parent.ServiceContractsProto).apppageplatform.search.search_results_page
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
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
DescribeFunction("a protobuf SDUI page answered with a 2xx JSON body", function()
	-- upvalues: ItFunction (copy), Jest (copy), GetSduiLoggerFunction (copy), v1 (ref), jsonPage (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), Frozen (copy), ExpectFunction (copy), SduiErrorsModule (copy), Parent (copy)
	ItFunction("SHOULD show the error state and report only the streamed send's FailedToFetchPage", function()
		-- upvalues: Jest (upval), GetSduiLoggerFunction (upval), v1 (upval), jsonPage (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), Frozen (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local ReportError = Jest.spyOn(GetSduiLoggerFunction(), "reportError")
		ReportError.mockImplementation(function() end)
		ReportError.mockClear()
		v1.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"kill\":\"switch\"}",
				headers = { ["Content-Type"] = "application/json" }
			}
		end)
		local JsonPageResult = jsonPage()
		local Page = CreatePageFunction({
			definition = JsonPageResult,
			adapter = CreateSduiAdapterModule(JsonPageResult, nil, Frozen)
		})
		Page.load()
		ExpectFunction(Page.uiStatus(false)).toBe("Error")
		local List = {}
		
		for _, call in ReportError.mock.calls do
			table.insert(List, call[1])
		end
		local function _(p1): number
			-- upvalues: List (copy)
			local Count = 0
			
			for _, value in List do
				if value == p1 then
					Count += 1
				end
			end
			return Count
		end
		
		local FailedToDecodeResponse = SduiErrorsModule.SduiErrorType.FailedToDecodeResponse
		local Count = 0
		
		for _, value in List do
			if value == FailedToDecodeResponse then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		local FailedToFetchPage = SduiErrorsModule.SduiErrorType.FailedToFetchPage
		local Count1 = 0
		
		for _, value1 in List do
			if value1 == FailedToFetchPage then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(1)
	end)
	ItFunction("SHOULD mark the page-runtime timer's UiResponseReceived milestone and FailedToLoad", function()
		-- upvalues: Parent (upval), Jest (upval), GetSduiLoggerFunction (upval), v1 (upval), jsonPage (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), Frozen (upval), ExpectFunction (upval)
		local LoadTimerModule = require(Parent.PageRuntime.LoadTimer)
		local ReportError = Jest.spyOn(GetSduiLoggerFunction(), "reportError")
		ReportError.mockImplementation(function() end)
		ReportError.mockClear()
		local t = {}
		local List = {}
		local CreateFunction = LoadTimerModule.create
		
		function LoadTimerModule.create(...)
			-- upvalues: CreateFunction (copy), t (copy), List (copy)
			local CreateResult = CreateFunction(...)
			local MarkFunction = CreateResult.mark
			local SetFunction = CreateResult.set
			
			function CreateResult.mark(Key, ...)
				-- upvalues: t (upval), MarkFunction (copy)
				t[Key] = true
				
				return MarkFunction(Key, ...)
			end
			
			function CreateResult.set(p2, p3, ...)
				-- upvalues: List (upval), SetFunction (copy)
				if p2 == "requestStatus" then
					table.insert(List, p3)
				end
				return SetFunction(p2, p3, ...)
			end
			
			return CreateResult
		end
		
		v1.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"kill\":\"switch\"}",
				headers = { ["Content-Type"] = "application/json" }
			}
		end)
		local JsonPageResult = jsonPage()
		CreatePageFunction({
			definition = JsonPageResult,
			adapter = CreateSduiAdapterModule(JsonPageResult, nil, Frozen)
		}).load()
		LoadTimerModule.create = CreateFunction
		ExpectFunction(t.UiResponseReceived).toBe(true)
		ExpectFunction(List).toContain("FailedToLoad")
	end)
end)
DescribeFunction("a streamed protobuf SDUI page answered with a long 2xx JSON body", function()
	-- upvalues: ItFunction (copy), Parent (copy), Jest (copy), GetSduiLoggerFunction (copy), v1 (ref), jsonPage (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), Frozen (copy), ExpectFunction (copy), SduiErrorsModule (copy)
	ItFunction("SHOULD decode the frames: FailedToDecodeResponse 1, FailedToFetchPage 1 and the timer's FailedToLoad", function()
		-- upvalues: Parent (upval), Jest (upval), GetSduiLoggerFunction (upval), v1 (upval), jsonPage (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), Frozen (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local LoadTimerModule = require(Parent.PageRuntime.LoadTimer)
		local ReportError = Jest.spyOn(GetSduiLoggerFunction(), "reportError")
		ReportError.mockImplementation(function() end)
		ReportError.mockClear()
		local List = {}
		local CreateFunction = LoadTimerModule.create
		
		function LoadTimerModule.create(...)
			-- upvalues: CreateFunction (copy), List (copy)
			local CreateResult = CreateFunction(...)
			local SetFunction = CreateResult.set
			
			function CreateResult.set(p2, p3, ...)
				-- upvalues: List (upval), SetFunction (copy)
				if p2 == "requestStatus" then
					table.insert(List, p3)
				end
				return SetFunction(p2, p3, ...)
			end
			
			return CreateResult
		end
		
		v1.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"" .. string.rep("x", 200) .. "\"}",
				headers = { ["Content-Type"] = "application/json" }
			}
		end)
		local JsonPageResult = jsonPage()
		local Page = CreatePageFunction({
			definition = JsonPageResult,
			adapter = CreateSduiAdapterModule(JsonPageResult, nil, Frozen)
		})
		Page.load()
		LoadTimerModule.create = CreateFunction
		ExpectFunction(Page.uiStatus(false)).toBe("Error")
		local t = {}
		
		for _, call in ReportError.mock.calls do
			t[call[1]] = (t[call[1]] or 0) + 1
		end
		ExpectFunction(t[SduiErrorsModule.SduiErrorType.FailedToDecodeResponse]).toBe(1)
		ExpectFunction(t[SduiErrorsModule.SduiErrorType.FailedToFetchPage]).toBe(1)
		ExpectFunction(List).toContain("FailedToLoad")
	end)
end)

local function loadWithSpies(Definition, Body)
	-- upvalues: Parent (copy), Jest (copy), GetSduiLoggerFunction (copy), v1 (ref), CreatePageFunction (copy), CreateSduiAdapterModule (copy), Frozen (copy)
	local LoadTimerModule = require(Parent.PageRuntime.LoadTimer)
	local ReportError = Jest.spyOn(GetSduiLoggerFunction(), "reportError")
	ReportError.mockImplementation(function() end)
	ReportError.mockClear()
	local t = {}
	local List = {}
	local CreateFunction = LoadTimerModule.create
	
	function LoadTimerModule.create(...)
		-- upvalues: CreateFunction (copy), t (copy), List (copy)
		local CreateResult = CreateFunction(...)
		local MarkFunction = CreateResult.mark
		local SetFunction = CreateResult.set
		
		function CreateResult.mark(Key, ...)
			-- upvalues: t (upval), MarkFunction (copy)
			t[Key] = true
			
			return MarkFunction(Key, ...)
		end
		
		function CreateResult.set(p2, p3, ...)
			-- upvalues: List (upval), SetFunction (copy)
			if p2 == "requestStatus" then
				table.insert(List, p3)
			end
			return SetFunction(p2, p3, ...)
		end
		
		return CreateResult
	end
	
	v1.respond(function()
		-- upvalues: Body (copy)
		return {
			ok = true,
			status = 200,
			body = Body,
			headers = { ["Content-Type"] = "application/json" }
		}
	end)
	local Page = CreatePageFunction({
		definition = Definition,
		adapter = CreateSduiAdapterModule(Definition, nil, Frozen)
	})
	Page.load()
	LoadTimerModule.create = CreateFunction
	local t1 = {}
	
	for _, call in ReportError.mock.calls do
		t1[call[1]] = (t1[call[1]] or 0) + 1
	end
	return t1, t, List, Page
end

DescribeFunction("a protobuf SDUI page whose 2xx JSON body is empty or not streamed", function()
	-- upvalues: ItFunction (copy), loadWithSpies (copy), jsonPage (copy), ExpectFunction (copy), SduiErrorsModule (copy)
	ItFunction("SHOULD report a streamed page's empty JSON body as FailedToFetchPage, not FailedToDecodeResponse", function()
		-- upvalues: loadWithSpies (upval), jsonPage (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local WithSpies, _, WithSpies3, WithSpies4 = loadWithSpies(jsonPage(), nil)
		ExpectFunction(WithSpies4.uiStatus(false)).toBe("Error")
		ExpectFunction(WithSpies[SduiErrorsModule.SduiErrorType.FailedToDecodeResponse]).toBe(nil)
		ExpectFunction(WithSpies[SduiErrorsModule.SduiErrorType.FailedToFetchPage]).toBe(1)
		ExpectFunction(WithSpies3).toContain("FailedToLoad")
	end)
	ItFunction("SHOULD report a buffered page once: FailedToDecodeResponse 1, no FailedToFetchPage, decode milestones, FailedToLoad", function()
		-- upvalues: jsonPage (upval), loadWithSpies (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local JsonPageResult = jsonPage()
		local Copy = table.clone(JsonPageResult)
		local Copy1 = table.clone(JsonPageResult.data.request)
		Copy1.isStreaming = false
		Copy.data = table.freeze({ request = table.freeze(Copy1) })
		local KillSwitch, KillSwitch2, KillSwitch3, KillSwitch4 = loadWithSpies(Copy, "{\"kill\":\"switch\"}")
		ExpectFunction(KillSwitch4.uiStatus(false)).toBe("Error")
		ExpectFunction(KillSwitch[SduiErrorsModule.SduiErrorType.FailedToDecodeResponse]).toBe(1)
		ExpectFunction(KillSwitch[SduiErrorsModule.SduiErrorType.FailedToFetchPage]).toBe(nil)
		ExpectFunction(KillSwitch2.ResponseDecodeBegin).toBe(true)
		ExpectFunction(KillSwitch2.ResponseDecodeEnd).toBe(true)
		ExpectFunction(KillSwitch3[#KillSwitch3]).toBe("FailedToLoad")
	end)
end)
DescribeFunction("a ProtobufJson SDUI page whose decode fails", function()
	-- upvalues: ItFunction (copy), Jest (copy), GetSduiLoggerFunction (copy), v1 (ref), jsonPage (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), Frozen (copy), SduiErrorsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD report FailedToDecodeResponse exactly once", function()
		-- upvalues: Jest (upval), GetSduiLoggerFunction (upval), v1 (upval), jsonPage (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), Frozen (upval), SduiErrorsModule (upval), ExpectFunction (upval)
		local ReportError = Jest.spyOn(GetSduiLoggerFunction(), "reportError")
		ReportError.mockImplementation(function() end)
		ReportError.mockClear()
		local Count = 0
		v1.respond(function()
			-- upvalues: Count (ref)
			Count += 1
			
			return {
				ok = true,
				status = 200,
				body = "{\"page_entries\": \"not a list\"}",
				headers = { ["Content-Type"] = "application/json" }
			}
		end)
		local JsonPageResult = jsonPage()
		local Copy = table.clone(JsonPageResult)
		local Copy1 = table.clone(JsonPageResult.data.request)
		Copy1.responseEncoding = "json"
		Copy1.isStreaming = false
		Copy.data = table.freeze({ request = table.freeze(Copy1) })
		CreatePageFunction({
			definition = Copy,
			adapter = CreateSduiAdapterModule(Copy, nil, Frozen)
		}).load()
		local Count1 = 0
		
		for _, call in ReportError.mock.calls do
			if call[1] == SduiErrorsModule.SduiErrorType.FailedToDecodeResponse then
				Count1 += 1
			end
		end
		ExpectFunction(Count).toBeGreaterThan(0)
		ExpectFunction(Count1).toBe(Count)
	end)
end)