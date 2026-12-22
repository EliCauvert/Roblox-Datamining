local Parent = script:FindFirstAncestor("SduiPage").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local GcProbeModule = require(Parent.Dev.HostDev.TestHelpers.gcProbe)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn(function(p1)
	-- upvalues: Jest (copy), Parent (copy)
	return Jest.requireActual(Parent.HttpClient.mrRouterHeaders).injectMrRouterHeaders(p1)
end)
Jest.mock(Parent.HttpClient.mrRouterHeaders, function()
	-- upvalues: FnResult (copy)
	return { injectMrRouterHeaders = FnResult }
end)
local RequestUrlFunction = require(Parent.HttpClient.buildRequest).requestUrl
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateHydrationSourceModule = require(Parent.SduiBuilder.createHydrationSource)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local GetSduiLoadTimerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLoadTimer
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiRetryPolicyFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiRetryPolicy
local GetSduiCapabilitiesModule = require(Parent.SduiBuilder.getSduiCapabilities)
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local ResolveDataKeyModule = require(Parent.SduiPage.resolveDataKey)
local HomePage = require(Parent.ServiceContractsProto).apppageplatform.home.home_page
local MockImplementationResult = nil
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Tbl = AllOnHostFlagsModule(DefaultHostFlagsModule())
local Callback = FakeRuntimeHostsModule(AfterEach)

local function installHost(p1)
	-- upvalues: Callback (copy), Tbl (copy), InstallTestEnvironmentModule (copy), MockImplementationResult (ref), Jest (copy), GetSduiLoggerFunction (copy)
	local CallbackResult = Callback(p1 or { flags = Tbl })
	InstallTestEnvironmentModule()
	MockImplementationResult = Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
	MockImplementationResult.mockClear()
	
	return CallbackResult
end

BeforeEachFunction(function()
	-- upvalues: installHost (copy)
	installHost()
end)

local function definition(p1)
	return table.freeze({
		route = "Games",
		adapter = "sdui",
		name = `SduiAdapter{p1}`,
		data = {
			request = {
				method = "POST",
				base = "apis",
				path = "/sdui-adapter/v1",
				bodyField = "message",
				encoding = "protobuf",
				name = `SduiAdapter{p1}`,
				responseEncoding = if p1 == "Protobuf" then nil else "json"
			}
		},
		requestOptions = table.freeze({
			requestFields = table.freeze({
				session_id = table.freeze({ owned = true }),
				topic_ids = table.freeze({ owned = true })
			})
		}),
		sduiPage = {
			enableTemplateCache = true,
			clientCapabilities = true,
			surfaceKey = `AdapterSurface{p1}`,
			proto = {
				package = "apppageplatform.home.home_page",
				response = "HomePageResponse",
				request = "HomePageRequest"
			}
		}
	})
end

local function responseJson(Literal, p1)
	return {
		page_entries = {
			{
				page_entry = { roblox_component = "Title", identifier = "" }
			}
		},
		templates = {
			[p1] = {
				roblox_component = "Title",
				template = {
					text = {
						shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
						props = { text = { literal = Literal } }
					}
				}
			}
		}
	}
end

local function _(p1, p2)
	local Config = p1.entries[p2].config
	local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
	
	return if Text then Text.data else Config.props.text
end

DescribeFunction("createSduiAdapter", function()
	-- upvalues: ItFunction (copy), definition (copy), ExpectFunction (copy), CreateSduiAdapterModule (copy), GetSduiTemplateStoreModule (copy), HomePage (copy), Parent (copy), GetSduiCapabilitiesModule (copy), GetSduiClientPageScopeModule (copy), GcProbeModule (copy), responseJson (copy), ResolveDataKeyModule (copy), Jest (copy), GetSduiLoadTimerFunction (copy), Tbl (copy), installHost (copy), CreatePageFunction (copy), GetSduiRetryPolicyFunction (copy), FnResult (copy), MockImplementationResult (ref), CreateEntityStoreModule (copy), CreateHydrationSourceModule (copy), InstallTestEnvironmentModule (copy), RequestUrlFunction (copy)
	ItFunction("SHOULD report the page's requests under its surfaceKey, not its name", function()
		-- upvalues: definition (upval), ExpectFunction (upval), CreateSduiAdapterModule (upval)
		local Protobuf = definition("Protobuf")
		ExpectFunction(Protobuf.name).never.toBe(Protobuf.sduiPage.surfaceKey)
		ExpectFunction(CreateSduiAdapterModule(Protobuf).analyticsKey).toBe(Protobuf.sduiPage.surfaceKey)
	end)
	ItFunction("SHOULD encode the page's fields, the cached template map and the capabilities per send", function()
		-- upvalues: GetSduiTemplateStoreModule (upval), CreateSduiAdapterModule (upval), definition (upval), ExpectFunction (upval), HomePage (upval)
		GetSduiTemplateStoreModule().applyLive({
			surfaceKey = "AdapterSurfaceProtobuf",
			locale = "en_us",
			isCompleteMapping = false,
			templates = {
				["cached-title"] = { kind = { type = "text", value = {} } }
			},
			mapping = { Title = "cached-title" }
		})
		local EncodeRequestResult = CreateSduiAdapterModule(definition("Protobuf"), {
			requestFields = function()
				return { session_id = "session-1" }
			end
		}).encodeRequest(definition("Protobuf").data.request)
		ExpectFunction(EncodeRequestResult.headers).toEqual({})
		local DecodeResult = HomePage.HomePageRequest.decode(EncodeRequestResult.request.message:encode())
		ExpectFunction(DecodeResult.session_id).toBe("session-1")
		ExpectFunction(DecodeResult.cached_roblox_component_to_template_id).toEqual({ Title = "cached-title" })
		ExpectFunction(DecodeResult.client_capabilities).never.toBeNil()
		ExpectFunction(#DecodeResult.client_capabilities.enabled_capabilities > 0).toBe(true)
		local EncodeRequestResult1 = CreateSduiAdapterModule(definition("ProtobufJson")).encodeRequest(definition("ProtobufJson").data.request)
		ExpectFunction(definition("ProtobufJson").data.request.responseEncoding).toBe("json")
		ExpectFunction(HomePage.HomePageRequest.decode(EncodeRequestResult1.request.message:encode()).client_capabilities).never.toBeNil()
	end)
	ItFunction("SHOULD read a header and a path segment from the page's fields on a request with a body and no query", function()
		-- upvalues: definition (upval), ExpectFunction (upval), CreateSduiAdapterModule (upval), Parent (upval)
		local Protobuf = definition("Protobuf")
		local Copy = table.clone(Protobuf.data.request)
		Copy.path = "/sdui-adapter/v1/{session_id}"
		Copy.headers = table.freeze({
			["X-Session"] = table.freeze({ kind = "field", field = "session_id" })
		})
		table.freeze(Copy)
		ExpectFunction(Copy.query).toBeNil()
		local Copy1 = table.clone(Protobuf)
		Copy1.data = table.freeze({ request = Copy })
		local FetchOptions = require(Parent.HttpClient.buildRequest).buildFetchOptions(Copy, CreateSduiAdapterModule(table.freeze(Copy1), {
			requestFields = function()
				return { session_id = "session-1" }
			end
		}).encodeRequest(Copy).request)
		ExpectFunction(FetchOptions.headers["X-Session"]).toBe("session-1")
		ExpectFunction((string.sub(FetchOptions.url, -26))).toBe("/sdui-adapter/v1/session-1")
	end)
	ItFunction("SHOULD send the request message's proto JSON as the body when the request declares encoding json", function()
		-- upvalues: definition (upval), CreateSduiAdapterModule (upval), ExpectFunction (upval), GetSduiCapabilitiesModule (upval)
		local Protobuf = definition("Protobuf")
		local Copy = table.clone(Protobuf.data.request)
		Copy.encoding = "json"
		Copy.responseEncoding = "protobuf"
		table.freeze(Copy)
		local Copy1 = table.clone(Protobuf)
		Copy1.data = table.freeze({ request = Copy })
		local EncodeRequestResult = CreateSduiAdapterModule(table.freeze(Copy1), {
			requestFields = function()
				return { session_id = "session-1" }
			end
		}).encodeRequest(Copy)
		ExpectFunction(EncodeRequestResult.request.message.encode).toBeNil()
		ExpectFunction(EncodeRequestResult.request.message.sessionId).toBe("session-1")
		ExpectFunction(EncodeRequestResult.request.message.clientCapabilities).toEqual(GetSduiCapabilitiesModule().buildClientCapabilities():jsonEncode())
	end)
	ItFunction("SHOULD send the page's fields as the body when a json request declares no request message", function()
		-- upvalues: definition (upval), CreateSduiAdapterModule (upval), ExpectFunction (upval), GetSduiCapabilitiesModule (upval)
		local Protobuf = definition("Protobuf")
		local Copy = table.clone(Protobuf.data.request)
		Copy.encoding = "json"
		Copy.responseEncoding = "protobuf"
		table.freeze(Copy)
		local Copy1 = table.clone(Protobuf)
		Copy1.data = table.freeze({ request = Copy })
		local Copy2 = table.clone(Protobuf.sduiPage)
		Copy2.proto = table.freeze({
			package = Copy2.proto.package,
			response = Copy2.proto.response
		})
		Copy1.sduiPage = table.freeze(Copy2)
		local EncodeRequestResult = CreateSduiAdapterModule(table.freeze(Copy1), {
			requestFields = function()
				return { session_id = "session-1" }
			end
		}).encodeRequest(Copy)
		ExpectFunction(EncodeRequestResult.request.message.encode).toBeNil()
		ExpectFunction(EncodeRequestResult.request.message.session_id).toBe("session-1")
		ExpectFunction(EncodeRequestResult.request.message.clientCapabilities).toEqual(GetSduiCapabilitiesModule().buildClientCapabilities():jsonEncode())
	end)
	ItFunction("SHOULD hold the entry's page scope for the adapter's life, so a write before the first response survives a GC", function()
		-- upvalues: CreateSduiAdapterModule (upval), definition (upval), GetSduiClientPageScopeModule (upval), GcProbeModule (upval), ExpectFunction (upval)
		local SduiAdapterModule = CreateSduiAdapterModule(definition("ProtobufJson"), {
			dataKey = function(p1): string
				return `Held-{p1.id}`
			end
		}, { id = 9 })
		GetSduiClientPageScopeModule("Held-9").set("selectedSortId", "kept")
		local WatchResult = GcProbeModule.watch(GetSduiClientPageScopeModule("Held-control"))
		WatchResult.waitUntilCollected()
		ExpectFunction(WatchResult.isAlive()).toBe(false)
		ExpectFunction(GetSduiClientPageScopeModule("Held-9").get("selectedSortId")).toBe("kept")
		ExpectFunction(SduiAdapterModule).never.toBeNil()
	end)
	ItFunction("SHOULD build the request from the entry's parameters and the page scope per send, under the page's dataKey", function()
		-- upvalues: GetSduiClientPageScopeModule (upval), CreateSduiAdapterModule (upval), definition (upval), ExpectFunction (upval), HomePage (upval), responseJson (upval), ResolveDataKeyModule (upval)
		local config = {
			dataKey = function(p1): string
				return `Keyed-{p1.id}`
			end,
			requestFields = function(p1)
				-- upvalues: GetSduiClientPageScopeModule (upval)
				return {
					session_id = `{p1.id}-{GetSduiClientPageScopeModule(`Keyed-{p1.id}`).get("filter")}`
				}
			end
		}
		local Keyed7 = GetSduiClientPageScopeModule("Keyed-7")
		Keyed7.set("filter", "a")
		local SduiAdapterModule = CreateSduiAdapterModule(definition("ProtobufJson"), config, { id = 7 })
		local Request = definition("ProtobufJson").data.request
		local EncodeRequestFunction = SduiAdapterModule.encodeRequest
		ExpectFunction(HomePage.HomePageRequest.decode(EncodeRequestFunction(Request).request.message:encode()).session_id).toBe("7-a")
		Keyed7.set("filter", "b")
		ExpectFunction(HomePage.HomePageRequest.decode(EncodeRequestFunction(Request).request.message:encode()).session_id).toBe("7-b")
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(responseJson("Keyed", "t-keyed"), Request), nil)
		local Config = ApplyResult.entries["Keyed-7"].config
		local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
		ExpectFunction(if Text then Text.data else Config.props.text).toBe("Keyed")
		ExpectFunction(ApplyResult.pageScope).toBe(Keyed7)
		ExpectFunction(ResolveDataKeyModule(config, { id = 7 }, definition("ProtobufJson"))).toBe("Keyed-7")
		ExpectFunction(ResolveDataKeyModule({}, { id = 7 }, definition("ProtobufJson"))).toBeNil()
		local Copy = table.clone(definition("ProtobufJson"))
		Copy.requestOptions = table.freeze({
			requestFields = table.freeze({ sort_id = table.freeze({ routeParameter = "sortId" }) })
		})
		local Frozen = table.freeze(Copy)
		local ResolveDataKeyModuleResult = ResolveDataKeyModule({}, { sortId = "top" }, Frozen)
		ExpectFunction(ResolveDataKeyModuleResult).never.toBeNil()
		ExpectFunction(ResolveDataKeyModule({}, { sortId = "bottom" }, Frozen)).never.toBe(ResolveDataKeyModuleResult)
		ExpectFunction(ResolveDataKeyModule(config, { sortId = "top" }, Frozen)).toBe("Keyed-nil")
	end)
	ItFunction("SHOULD tell the request hook whether the send is the store's refresh, and key the page timers", function()
		-- upvalues: CreateSduiAdapterModule (upval), definition (upval), ExpectFunction (upval), Jest (upval), GetSduiLoadTimerFunction (upval)
		local List = {}
		local config = {
			dataKey = function(p1): string
				return `Keyed-{p1.id}`
			end,
			requestFields = function(_, p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
				
				return {}
			end
		}
		local SduiAdapterModule = CreateSduiAdapterModule(definition("Protobuf"), config, { id = 7 })
		local Request = definition("Protobuf").data.request
		local EncodeRequestFunction: (any, any, any, any) -> () = SduiAdapterModule.encodeRequest
		
		local function Publish(): boolean
			return true
		end
		
		EncodeRequestFunction(Request, nil, nil, { refresh = false, publish = Publish })
		EncodeRequestFunction(Request, nil, nil, { refresh = true, publish = Publish })
		ExpectFunction(List).toEqual({
			{ cause = "mount", refresh = false, nextPage = false },
			{ cause = "mount", refresh = true, nextPage = false }
		})
		local List1 = {}
		local MockImplementationResult = Jest.spyOn(GetSduiLoadTimerFunction(), "report").mockImplementation(function(p1)
			-- upvalues: List1 (copy)
			table.insert(List1, p1)
		end)
		
		local function sinkKey(Tbl, p1)
			-- upvalues: definition (upval), CreateSduiAdapterModule (upval)
			local Copy = table.clone(definition("Protobuf"))
			Copy.sduiPage = table.freeze(Tbl)
			CreateSduiAdapterModule(Copy, p1, { id = 7 }).timing.sink.done({ finished = true })
		end
		
		sinkKey({
			surfaceKey = "Surface",
			configKey = "ChartsPage",
			proto = {}
		}, config)
		sinkKey({ surfaceKey = "Surface", proto = {} }, config)
		sinkKey({ surfaceKey = "Surface", proto = {} }, nil)
		MockImplementationResult.mockRestore()
		ExpectFunction(List1).toEqual({ "ChartsPage", "Keyed-7", "Surface" })
	end)
	ItFunction("SHOULD keep a send with no response pending past Data's 30 s and end it at the request deadline", function()
		-- upvalues: Tbl (upval), installHost (upval), CreatePageFunction (upval), definition (upval), CreateSduiAdapterModule (upval), GetSduiRetryPolicyFunction (upval), ExpectFunction (upval)
		local Copy = table.clone(Tbl)
		Copy.FIntSduiFetchTimeoutHeadroomSec += 20
		local InstallHostResult = installHost({ flags = Copy })
		
		function InstallHostResult.transport.request()
			return function() end
		end
		
		local Page = CreatePageFunction({
			definition = definition("Protobuf"),
			adapter = CreateSduiAdapterModule(definition("Protobuf"))
		})
		Page.load()
		local FetchTimeoutSecDelta = GetSduiRetryPolicyFunction().getFetchTimeoutSec() - 5
		ExpectFunction(FetchTimeoutSecDelta).toBeGreaterThan(30)
		InstallHostResult.advance(FetchTimeoutSecDelta - 0.5)
		ExpectFunction(Page.isInFlight()).toBe(true)
		InstallHostResult.advance(0.5)
		ExpectFunction(Page.isInFlight()).toBe(false)
	end)
	ItFunction("SHOULD send the page request at the SduiPageRequestPriority flag's value", function()
		-- upvalues: Tbl (upval), installHost (upval), CreatePageFunction (upval), definition (upval), CreateSduiAdapterModule (upval), ExpectFunction (upval)
		local Copy = table.clone(Tbl)
		Copy.FIntSduiPageRequestPriority = 7
		local config = { flags = Copy }
		local List = {}
		
		installHost(config).transport.request = function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.priority)
			
			return function() end
		end
		
		CreatePageFunction({
			definition = definition("Protobuf"),
			adapter = CreateSduiAdapterModule(definition("Protobuf"))
		}).load()
		ExpectFunction(List).toEqual({ 7 })
	end)
	ItFunction("SHOULD pass the request headers through injectMrRouterHeaders", function()
		-- upvalues: installHost (upval), FnResult (upval), ExpectFunction (upval), CreateSduiAdapterModule (upval), definition (upval)
		installHost()
		local config = { Tracestate = "mrrouter-env=test" }
		FnResult.mockImplementationOnce(function(p1)
			-- upvalues: ExpectFunction (upval), config (copy)
			ExpectFunction(p1).toEqual({})
			
			return config
		end)
		ExpectFunction(CreateSduiAdapterModule(definition("Protobuf")).encodeRequest(definition("Protobuf").data.request).headers).toBe(config)
	end)
	ItFunction("SHOULD decode Protobuf and ProtobufJson responses to the same page", function()
		-- upvalues: CreateSduiAdapterModule (upval), definition (upval), HomePage (upval), responseJson (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local SduiAdapterModule = CreateSduiAdapterModule(definition("Protobuf"))
		local Config = SduiAdapterModule.apply(SduiAdapterModule.decode(HomePage.HomePageResponse.jsonDecode((responseJson("Hello", "t-proto"))):encode(), definition("Protobuf").data.request), nil).entries.AdapterSurfaceProtobuf.config
		local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
		ExpectFunction(if Text then Text.data else Config.props.text).toBe("Hello")
		local SduiAdapterModule1 = CreateSduiAdapterModule(definition("ProtobufJson"))
		local Config1 = SduiAdapterModule1.apply(SduiAdapterModule1.decode(HomePage.HomePageResponse.jsonDecode((responseJson("Hello", "t-json"))):jsonEncode(), definition("ProtobufJson").data.request), nil).entries.AdapterSurfaceProtobufJson.config
		local Text1 = if getmetatable(Config1) == nil then nil else Config1:read("text", false)
		ExpectFunction(if Text1 then Text1.data else Config1.props.text).toBe("Hello")
		ExpectFunction(#MockImplementationResult.mock.calls).toBe(0)
	end)
	ItFunction("SHOULD keep one input data signal per page key", function()
		-- upvalues: CreateSduiAdapterModule (upval), definition (upval), responseJson (upval), ExpectFunction (upval)
		local SduiAdapterModule = CreateSduiAdapterModule(definition("ProtobufJson"))
		local Count = 0
		
		for _ in SduiAdapterModule.apply(SduiAdapterModule.decode(responseJson("Hello", "t-budget"), definition("ProtobufJson").data.request), nil).inputData do
			Count += 1
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD join new entries into the previous page data per cache key", function()
		-- upvalues: CreateSduiAdapterModule (upval), definition (upval), responseJson (upval), ExpectFunction (upval)
		local SduiAdapterModule = CreateSduiAdapterModule(definition("ProtobufJson"))
		local config = {
			entries = {
				AdapterSurfaceProtobufJson = { config = "stale", nextPagePostBody = { cursor = "kept" } },
				Other = { config = "other" }
			},
			inputData = {}
		}
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(responseJson("Fresh", "t-merge"), definition("ProtobufJson").data.request), config)
		local Config = ApplyResult.entries.AdapterSurfaceProtobufJson.config
		local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
		ExpectFunction(if Text then Text.data else Config.props.text).toBe("Fresh")
		ExpectFunction(ApplyResult.entries.AdapterSurfaceProtobufJson.nextPagePostBody).toEqual({ cursor = "kept" })
		ExpectFunction(ApplyResult.entries.Other).toBe(config.entries.Other)
		ExpectFunction(ApplyResult.inputData.AdapterSurfaceProtobufJson).never.toBeNil()
		ExpectFunction(config.entries.AdapterSurfaceProtobufJson.config).toBe("stale")
	end)
	ItFunction("SHOULD keep page-scope bindings live across a collection while the page data is held", function()
		-- upvalues: CreateSduiAdapterModule (upval), definition (upval), responseJson (upval), ExpectFunction (upval), GcProbeModule (upval), GetSduiClientPageScopeModule (upval)
		local SduiAdapterModule = CreateSduiAdapterModule(definition("ProtobufJson"))
		local Unused = responseJson("unused", "t-scope")
		Unused.templates["t-scope"].template.text.props.text = { binding_path = "clientPageScope.selected" }
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(Unused, definition("ProtobufJson").data.request), nil)
		local Config = ApplyResult.entries.AdapterSurfaceProtobufJson.config
		local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
		ExpectFunction(if Text then Text.data else Config.props.text).toBeNil()
		GcProbeModule.collect()
		GetSduiClientPageScopeModule("AdapterSurfaceProtobufJson").set("selected", "tab-2")
		local Config1 = ApplyResult.entries.AdapterSurfaceProtobufJson.config
		local Text1 = if getmetatable(Config1) == nil then nil else Config1:read("text", false)
		ExpectFunction(if Text1 then Text1.data else Config1.props.text).toBe("tab-2")
	end)
	ItFunction("SHOULD report FailedToFetchPage and fail when handling the response throws", function()
		-- upvalues: CreateSduiAdapterModule (upval), definition (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local SduiAdapterModule = CreateSduiAdapterModule(definition("ProtobufJson"))
		ExpectFunction(function()
			-- upvalues: SduiAdapterModule (copy)
			SduiAdapterModule.apply({ page_entries = { {} } }, nil)
		end).toThrow()
		ExpectFunction(MockImplementationResult).toHaveBeenCalledTimes(1)
		local Call = MockImplementationResult.mock.calls[1]
		ExpectFunction(Call[1]).toBe("FailedToFetchPage")
		ExpectFunction(Call[2].name).toBe("AdapterSurfaceProtobufJson")
		ExpectFunction((string.sub(Call[2].message, 1, 85))).toBe("handleSduiApiResponse not successful for https://apis.roblox.com/sdui-adapter/v1 err ")
	end)
	ItFunction("SHOULD recover a stored copy's hydration without overwriting a fresh entity, and a live response still writes", function()
		-- upvalues: installHost (upval), CreateEntityStoreModule (upval), CreateHydrationSourceModule (upval), InstallTestEnvironmentModule (upval), CreateSduiAdapterModule (upval), definition (upval), responseJson (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local EntityStoreModule = CreateEntityStoreModule(installHost(), { name = "RecoverHydration" })
		local List = {}
		local HydrationSourceModule = CreateHydrationSourceModule(function()
			-- upvalues: EntityStoreModule (copy)
			return EntityStoreModule
		end)
		local WriteFunction = HydrationSourceModule.write
		InstallTestEnvironmentModule({
			hydrationSources = {
				creator = {
					kind = HydrationSourceModule.kind,
					read = HydrationSourceModule.read,
					write = function(p1, p2)
						-- upvalues: List (copy), WriteFunction (copy)
						table.insert(List, p2)
						WriteFunction(p1, p2)
					end
				}
			}
		})
		local SduiAdapterModule = CreateSduiAdapterModule(definition("ProtobufJson"))
		
		local function response(Creator_name)
			-- upvalues: responseJson (upval)
			local Hydrating = responseJson("hydrating", "t-hydrate")
			Hydrating.hydration_data = {
				creator = {
					["1"] = { creator_name = Creator_name },
					["2"] = { creator_name = Creator_name }
				}
			}
			
			return Hydrating
		end
		
		EntityStoreModule.updateMany({ ["1"] = { creator_name = "fresh" } })
		assert(SduiAdapterModule.recover, "the SDUI adapter recovers")(assert((assert(SduiAdapterModule.snapshot, "the SDUI adapter keeps a copy")(SduiAdapterModule.decode(response("stored"), definition("ProtobufJson").data.request)))))
		ExpectFunction(MockImplementationResult.mock.calls).toEqual({})
		ExpectFunction(List).toEqual({ true })
		ExpectFunction(EntityStoreModule.get("1").data(false).creator_name).toBe("fresh")
		local _, _12 = EntityStoreModule.get("1")
		ExpectFunction(_12).toBe(false)
		local _2, _22 = EntityStoreModule.get("2")
		ExpectFunction(_2.data(false).creator_name).toBe("stored")
		ExpectFunction(_22).toBe(true)
		SduiAdapterModule.apply(SduiAdapterModule.decode(response("live"), definition("ProtobufJson").data.request), nil)
		ExpectFunction(List).toEqual({ true, false })
		ExpectFunction(EntityStoreModule.get("1").data(false).creator_name).toBe("live")
	end)
	ItFunction("SHOULD show a response restored from disk as a network one, and report one that errors or builds no configs", function()
		-- upvalues: CreateSduiAdapterModule (upval), definition (upval), responseJson (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local SduiAdapterModule = CreateSduiAdapterModule(definition("ProtobufJson"))
		local TheSDUIAdapterRecovers = assert(SduiAdapterModule.recover, "the SDUI adapter recovers")
		local Config = TheSDUIAdapterRecovers(assert(assert(SduiAdapterModule.snapshot, "the SDUI adapter keeps a copy")((SduiAdapterModule.decode(responseJson("from disk", "t-disk"), definition("ProtobufJson").data.request))), "a response is storable")).entries.AdapterSurfaceProtobufJson.config
		local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
		ExpectFunction(if Text then Text.data else Config.props.text).toBe("from disk")
		ExpectFunction(#MockImplementationResult.mock.calls).toBe(0)
		ExpectFunction(TheSDUIAdapterRecovers({ page_entries = { {} } })).toBeNil()
		local Call = MockImplementationResult.mock.calls[#MockImplementationResult.mock.calls]
		ExpectFunction(Call[1]).toBe("FailedToApplyFallbackResponse")
		ExpectFunction((string.sub(Call[2].message, 1, 18))).toBe("recovery errored: ")
		ExpectFunction(Call[2].name).toBe("AdapterSurfaceProtobufJson")
		MockImplementationResult.mockClear()
		ExpectFunction(TheSDUIAdapterRecovers({ page_entries = {} })).toBeNil()
		local Call1 = MockImplementationResult.mock.calls[#MockImplementationResult.mock.calls]
		ExpectFunction(Call1[1]).toBe("FailedToApplyFallbackResponse")
		ExpectFunction(Call1[2].message).toBe("recovery built no configs")
	end)
	ItFunction("SHOULD page from the declared token: the page's own URL, the page's fields with the token, the capabilities, and a merge that keeps the tree", function()
		-- upvalues: definition (upval), CreateSduiAdapterModule (upval), responseJson (upval), ExpectFunction (upval), RequestUrlFunction (upval), HomePage (upval)
		local List = {}
		local Copy = table.clone(definition("ProtobufJson"))
		local Copy1 = table.clone(Copy.data)
		local Copy2 = table.clone(Copy1.request)
		Copy2.pagination = {
			requestField = "session_id",
			token = { path = "request_id" }
		}
		Copy1.request = table.freeze(Copy2)
		Copy.data = table.freeze(Copy1)
		local SduiAdapterModule = CreateSduiAdapterModule(table.freeze(Copy), {
			requestFields = function(p1, p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
				
				return { topic_ids = { p1.sortId } }
			end
		}, { sortId = "top" })
		local Request = Copy.data.request
		local First = responseJson("First", "t-page")
		First.request_id = "token-2"
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(First, Request), nil)
		local AdapterSurfaceProtobufJson = ApplyResult.entries.AdapterSurfaceProtobufJson
		ExpectFunction(AdapterSurfaceProtobufJson.nextPageUrl).toBe(RequestUrlFunction(Request.base, Request.path))
		local TheEntryHasANextPage = assert(SduiAdapterModule.nextPage(ApplyResult, {}), "the entry has a next page")
		local DecodeResult = HomePage.HomePageRequest.decode(SduiAdapterModule.encodeRequest(Request, TheEntryHasANextPage).request.message:encode())
		ExpectFunction(DecodeResult.session_id).toBe("token-2")
		ExpectFunction(DecodeResult.topic_ids).toEqual({ "top" })
		ExpectFunction(DecodeResult.client_capabilities).never.toBeNil()
		ExpectFunction(DecodeResult.cached_roblox_component_to_template_id).never.toBeNil()
		ExpectFunction(List[1].nextPage).toBe(true)
		ExpectFunction(List[1].refresh).toBe(false)
		ApplyResult.inputData.AdapterSurfaceProtobufJson.set({ items = {} })
		ExpectFunction(SduiAdapterModule.apply(SduiAdapterModule.decode(responseJson("First", "t-page"), Request), ApplyResult, TheEntryHasANextPage).entries.AdapterSurfaceProtobufJson.config).toBe(AdapterSurfaceProtobufJson.config)
		local ApplyResult1 = SduiAdapterModule.apply(SduiAdapterModule.decode(responseJson("Last", "t-page-3"), Request), nil)
		ExpectFunction(ApplyResult1.entries.AdapterSurfaceProtobufJson.nextPageUrl).toBe("")
		ExpectFunction(SduiAdapterModule.nextPage(ApplyResult1, {})).toBeNil()
	end)
	ItFunction("SHOULD rotate the page session once per send under perSend, not on a next page, and only read under none", function()
		-- upvalues: definition (upval), CreateSduiAdapterModule (upval), ExpectFunction (upval)
		local Text = "s0"
		local config = { get = 0, refresh = 0 }
		local config1 = {
			get = function()
				-- upvalues: config (copy), Text (ref)
				config.get += 1
				
				return Text
			end,
			refresh = function(): string
				-- upvalues: config (copy), Text (ref)
				config.refresh += 1
				Text = `s{config.refresh}`
				
				return Text
			end,
			getSessionId = function()
				-- upvalues: Text (ref)
				return Text
			end
		}
		local Request = definition("Protobuf").data.request
		
		local function Publish(): boolean
			return true
		end
		
		local function adapterFor(Rotation)
			-- upvalues: definition (upval), config1 (copy), CreateSduiAdapterModule (upval)
			local Copy = table.clone(definition("Protobuf"))
			local Copy1 = table.clone(Copy.requestOptions)
			Copy1.session = table.freeze({
				rotation = Rotation,
				getStore = function()
					-- upvalues: config1 (upval)
					return config1
				end
			})
			Copy.requestOptions = table.freeze(Copy1)
			local List = {}
			
			return CreateSduiAdapterModule(table.freeze(Copy), {
				requestFields = function(_, p1)
					-- upvalues: List (copy)
					table.insert(List, p1.sessionId)
					
					return {}
				end
			}), List
		end
		
		local PerSend, PerSend2 = adapterFor("perSend")
		PerSend.encodeRequest(Request, nil, nil, { refresh = false, publish = Publish })
		PerSend.encodeRequest(Request, nil, nil, { refresh = true, publish = Publish })
		ExpectFunction(config).toEqual({ get = 0, refresh = 2 })
		ExpectFunction(PerSend2).toEqual({ "s1", "s2" })
		PerSend.encodeRequest(Request, {
			url = "https://apis.roblox.com/next",
			payload = { postBody = { session_id = "x" } }
		})
		ExpectFunction(config.refresh).toBe(2)
		local None, None2 = adapterFor("none")
		None.encodeRequest(Request, nil, nil, { refresh = true, publish = Publish })
		ExpectFunction(config).toEqual({ get = 1, refresh = 2 })
		ExpectFunction(None2).toEqual({ "s2" })
	end)
end)