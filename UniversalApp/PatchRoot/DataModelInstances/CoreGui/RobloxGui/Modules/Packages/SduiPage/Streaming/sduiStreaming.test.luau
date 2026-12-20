local Parent = script:FindFirstAncestor("SduiPage").Parent
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local EncodeStreamFrameModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.encodeStreamFrame)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local GetSduiCapabilitiesModule = require(Parent.SduiBuilder.getSduiCapabilities)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local StreamingFeedMergeStrategyModule = require(script.Parent.streamingFeedMergeStrategy)
local HomePageResponse = require(Parent.ServiceContractsProto).apppageplatform.home.home_page.HomePageResponse
local MockImplementationResult = nil
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Callback = FakeRuntimeHostsModule(AfterEach)
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())

local function installHost()
	-- upvalues: Callback (copy), AllOnHostFlagsModuleResult (copy), InstallTestEnvironmentModule (copy), MockImplementationResult (ref), Jest (copy), GetSduiLoggerFunction (copy)
	local CallbackResult = Callback({ flags = AllOnHostFlagsModuleResult })
	InstallTestEnvironmentModule()
	MockImplementationResult = Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
	MockImplementationResult.mockClear()
	
	return CallbackResult
end

local Count = 0

local function definition(AllowNoConfigsBuilt)
	-- upvalues: Count (ref)
	Count += 1
	
	return table.freeze({
		route = "Games",
		adapter = "sdui",
		name = `SduiStreaming{Count}`,
		data = {
			request = {
				name = "GetSduiStreaming",
				method = "POST",
				base = "apis",
				path = "/sdui-streaming/v1",
				bodyField = "message",
				encoding = "protobuf",
				isStreaming = true
			}
		},
		sduiPage = {
			surfaceKey = `StreamingSurface{Count}`,
			proto = {
				package = "apppageplatform.home.home_page",
				response = "HomePageResponse"
			},
			allowNoConfigsBuilt = AllowNoConfigsBuilt
		}
	})
end

local function mergeHooks(Callback)
	local t = {}
	
	for _, value in { "entry_map", "entry_order" } do
		t[value] = function(p1, p2)
			-- upvalues: Callback (copy), value (copy)
			return Callback({ value }, p1, p2)
		end
	end
	return t
end

local function responseBytes(Literal, Sandbox_content): string
	-- upvalues: HomePageResponse (copy)
	local config = {
		page_entry = { roblox_component = "Title", identifier = "" }
	}
	
	if Sandbox_content then
		config.input_data = { sandbox_content = Sandbox_content }
	end
	return buffer.tostring(HomePageResponse.jsonDecode({
		page_entries = { config },
		templates = {
			[`t-{Literal}`] = {
				roblox_component = "Title",
				template = {
					text = {
						shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
						props = { text = { literal = Literal } }
					}
				}
			}
		}
	}):encode())
end

local function _(p1, p2)
	local Config = p1.entries[p2].config
	local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
	
	return if Text then Text.data else Config.props.text
end

local _ = function(p1)
	local List = {}
	
	function p1.transport.request(p2, OnComplete)
		-- upvalues: List (copy)
		table.insert(List, {
			onMessage = p2.onMessage,
			onComplete = OnComplete,
			body = p2.body
		})
		
		return function() end
	end
	
	return List
end

local _ = function(p1)
	return buffer.fromstring(p1)
end

local function complete(p1, Body)
	p1.onComplete({ isOk = true, status = 200, body = Body, headers = {} })
end

local _ = function(Definition, p1, p2)
	-- upvalues: CreatePageFunction (copy), CreateSduiAdapterModule (copy)
	return CreatePageFunction({
		definition = Definition,
		adapter = CreateSduiAdapterModule(Definition, p1, p2)
	})
end

DescribeFunction("SDUI streaming", function()
	-- upvalues: ItFunction (copy), installHost (copy), definition (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), EncodeStreamFrameModule (copy), responseBytes (copy), ExpectFunction (copy), complete (copy), MockImplementationResult (ref), mergeHooks (copy), StreamingFeedMergeStrategyModule (copy), TryJsonDecodeFunction (copy), GetSduiCapabilitiesModule (copy), HomePageResponse (copy), Jest (copy), SduiPageTelemetryModule (copy)
	ItFunction("SHOULD apply each frame as its last chunk arrives and settle on the last frame", function()
		-- upvalues: installHost (upval), definition (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), EncodeStreamFrameModule (upval), responseBytes (upval), ExpectFunction (upval), complete (upval), MockImplementationResult (upval)
		local List = {}
		
		installHost().transport.request = function(p1, OnComplete)
			-- upvalues: List (copy)
			table.insert(List, {
				onMessage = p1.onMessage,
				onComplete = OnComplete,
				body = p1.body
			})
			
			return function() end
		end
		
		local DefinitionResult = definition()
		local SurfaceKey = DefinitionResult.sduiPage.surfaceKey
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, nil, nil)
		})
		Page.load()
		local Text = EncodeStreamFrameModule(responseBytes("First")) .. EncodeStreamFrameModule(responseBytes("Second"))
		local Count = #EncodeStreamFrameModule(responseBytes("First"))
		List[1].onMessage((string.sub(Text, 1, 3)))
		ExpectFunction((Page.data(false))).toBeNil()
		List[1].onMessage((string.sub(Text, 4, Count + 1)))
		local Config = Page.data(false).entries[SurfaceKey].config
		local Text1 = if getmetatable(Config) == nil then nil else Config:read("text", false)
		ExpectFunction(if Text1 then Text1.data else Config.props.text).toBe("First")
		ExpectFunction(Page.isInFlight()).toBe(true)
		List[1].onMessage((string.sub(Text, Count + 2)))
		local Config1 = Page.data(false).entries[SurfaceKey].config
		local Text2 = if getmetatable(Config1) == nil then nil else Config1:read("text", false)
		ExpectFunction(if Text2 then Text2.data else Config1.props.text).toBe("Second")
		complete(List[1], Text)
		ExpectFunction(Page.uiStatus(false)).toBe("Resolved")
		local Config2 = Page.data(false).entries[SurfaceKey].config
		local Text3 = if getmetatable(Config2) == nil then nil else Config2:read("text", false)
		ExpectFunction(if Text3 then Text3.data else Config2.props.text).toBe("Second")
		ExpectFunction(#MockImplementationResult.mock.calls).toBe(0)
	end)
	ItFunction("SHOULD apply a JSON-body page's stream frame by frame to the same page as a protobuf-body stream", function()
		-- upvalues: installHost (upval), EncodeStreamFrameModule (upval), responseBytes (upval), mergeHooks (upval), StreamingFeedMergeStrategyModule (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), complete (upval), definition (upval), TryJsonDecodeFunction (upval), ExpectFunction (upval), GetSduiCapabilitiesModule (upval), MockImplementationResult (upval)
		local List = {}
		
		installHost().transport.request = function(p1, OnComplete)
			-- upvalues: List (copy)
			table.insert(List, {
				onMessage = p1.onMessage,
				onComplete = OnComplete,
				body = p1.body
			})
			
			return function() end
		end
		
		local list = {
			EncodeStreamFrameModule(responseBytes("First", { entry_map = { first = "1" }, entry_order = { "first" } })),
			EncodeStreamFrameModule(responseBytes("Second", {
				entry_map = { second = "2" },
				entry_order = { "first", "second" }
			}))
		}
		local Body = nil
		
		local function stream(Definition)
			-- upvalues: mergeHooks (upval), StreamingFeedMergeStrategyModule (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), List (copy), Body (ref), list (copy), complete (upval)
			local SurfaceKey = Definition.sduiPage.surfaceKey
			local Page = CreatePageFunction({
				definition = Definition,
				adapter = CreateSduiAdapterModule(Definition, { merge = mergeHooks(StreamingFeedMergeStrategyModule) }, { keyword = "obby" })
			})
			Page.load()
			local Entry = List[#List]
			Body = Entry.body
			Entry.onMessage(list[1])
			local Config = Page.data(false).entries[SurfaceKey].config
			local Text = if getmetatable(Config) == nil then nil else Config:read("text", false)
			local Data = if Text then Text.data else Config.props.text
			Entry.onMessage(list[2])
			complete(Entry, list[1] .. list[2])
			
			return {
				status = Page.uiStatus(false),
				firstText = Data,
				inputData = Page.data(false).inputData[SurfaceKey].get(false)
			}
		end
		
		local Copy = table.clone(definition())
		local Copy1 = table.clone(Copy.data.request)
		Copy1.encoding = "json"
		Copy1.responseEncoding = "protobuf"
		Copy.data = table.freeze({ request = table.freeze(Copy1) })
		Copy.requestOptions = table.freeze({
			requestFields = table.freeze({
				searchQuery = table.freeze({ routeParameter = "keyword" })
			})
		})
		local Copy2 = table.clone(Copy.sduiPage)
		Copy2.clientCapabilities = true
		Copy.sduiPage = table.freeze(Copy2)
		local StreamResult = stream(table.freeze(Copy))
		local TryJsonDecodeResult = TryJsonDecodeFunction(Body)
		ExpectFunction(TryJsonDecodeResult.searchQuery).toBe("obby")
		ExpectFunction(TryJsonDecodeResult.clientCapabilities).toEqual(GetSduiCapabilitiesModule().buildClientCapabilities():jsonEncode())
		ExpectFunction(StreamResult).toEqual({
			status = "Resolved",
			firstText = "First",
			inputData = {
				entry_map = { first = "1", second = "2" },
				entry_order = { "first", "second" }
			}
		})
		ExpectFunction(StreamResult).toEqual((stream(definition())))
		ExpectFunction(#MockImplementationResult.mock.calls).toBe(0)
	end)
	ItFunction("SHOULD fail the send and leave the page without data when a stream ends with no frame", function()
		-- upvalues: installHost (upval), definition (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), complete (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local List = {}
		
		installHost().transport.request = function(p1, OnComplete)
			-- upvalues: List (copy)
			table.insert(List, {
				onMessage = p1.onMessage,
				onComplete = OnComplete,
				body = p1.body
			})
			
			return function() end
		end
		
		local DefinitionResult = definition()
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, nil, nil)
		})
		Page.load()
		complete(List[1], "")
		ExpectFunction((Page.data(false))).toBeNil()
		ExpectFunction(#MockImplementationResult.mock.calls).toBe(1)
	end)
	ItFunction("SHOULD stream the whole body at the end when the host delivered no chunk; allowNoConfigsBuilt accepts a frame without entries", function()
		-- upvalues: installHost (upval), HomePageResponse (upval), definition (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), complete (upval), EncodeStreamFrameModule (upval), responseBytes (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local List = {}
		
		installHost().transport.request = function(p1, OnComplete)
			-- upvalues: List (copy)
			table.insert(List, {
				onMessage = p1.onMessage,
				onComplete = OnComplete,
				body = p1.body
			})
			
			return function() end
		end
		
		local Text = buffer.tostring(HomePageResponse.jsonDecode({ localized_literals = { ["Streaming.Only"] = "frame" } }):encode())
		local DefinitionResult = definition(true)
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, nil, nil)
		})
		Page.load()
		complete(List[1], EncodeStreamFrameModule(responseBytes("Whole")) .. EncodeStreamFrameModule(Text))
		ExpectFunction(Page.uiStatus(false)).toBe("Resolved")
		local Config = Page.data(false).entries[DefinitionResult.sduiPage.surfaceKey].config
		local Text1 = if getmetatable(Config) == nil then nil else Config:read("text", false)
		ExpectFunction(if Text1 then Text1.data else Config.props.text).toBe("Whole")
		ExpectFunction(#MockImplementationResult.mock.calls).toBe(0)
		local DefinitionResult1, DefinitionResult2, DefinitionResult3 = definition()
		CreatePageFunction({
			definition = DefinitionResult1,
			adapter = CreateSduiAdapterModule(DefinitionResult1, DefinitionResult2, DefinitionResult3)
		}).load()
		complete(List[2], EncodeStreamFrameModule(Text))
		ExpectFunction(MockImplementationResult).toHaveBeenCalledTimes(1)
		ExpectFunction(MockImplementationResult.mock.calls[1][1]).toBe("NoComponentConfigsBuilt")
	end)
	ItFunction("SHOULD report FailedToFetchPage and fail the send on a malformed frame", function()
		-- upvalues: installHost (upval), definition (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), complete (upval), ExpectFunction (upval), MockImplementationResult (upval)
		local List = {}
		
		installHost().transport.request = function(p1, OnComplete)
			-- upvalues: List (copy)
			table.insert(List, {
				onMessage = p1.onMessage,
				onComplete = OnComplete,
				body = p1.body
			})
			
			return function() end
		end
		
		local DefinitionResult = definition()
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, nil, nil)
		})
		Page.load()
		List[1].onMessage("\0")
		complete(List[1], "\0")
		ExpectFunction(Page.uiStatus(false)).toBe("Error")
		ExpectFunction(MockImplementationResult).toHaveBeenCalledTimes(1)
		local Call = MockImplementationResult.mock.calls[1]
		ExpectFunction(Call[1]).toBe("FailedToFetchPage")
		ExpectFunction(Call[2].name).toBe(DefinitionResult.sduiPage.surfaceKey)
	end)
	ItFunction("SHOULD replace the input data with a store refresh's first frame, merging a pull and later frames with the merge hook", function()
		-- upvalues: installHost (upval), definition (upval), Jest (upval), mergeHooks (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), complete (upval), EncodeStreamFrameModule (upval), responseBytes (upval), ExpectFunction (upval)
		local List = {}
		
		installHost().transport.request = function(p1, OnComplete)
			-- upvalues: List (copy)
			table.insert(List, {
				onMessage = p1.onMessage,
				onComplete = OnComplete,
				body = p1.body
			})
			
			return function() end
		end
		
		local DefinitionResult = definition()
		local SurfaceKey = DefinitionResult.sduiPage.surfaceKey
		local FnResult = Jest.fn(function()
			return nil
		end)
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, { merge = mergeHooks(FnResult) }, nil)
		})
		Page.load()
		complete(List[1], EncodeStreamFrameModule(responseBytes("Loaded", { kept = "load" })))
		
		local function inputData()
			-- upvalues: Page (copy), SurfaceKey (copy)
			return Page.data(false).inputData[SurfaceKey].get(false)
		end
		
		ExpectFunction(inputData()).toEqual({ kept = "load" })
		Page.refresh({ cause = "pull" })
		List[2].onMessage(EncodeStreamFrameModule(responseBytes("Pulled", { pulled = "merge" })))
		ExpectFunction(inputData()).toEqual({ kept = "load", pulled = "merge" })
		complete(List[2], "")
		FnResult.mockClear()
		Page.refresh({ cause = "store" })
		List[3].onMessage(EncodeStreamFrameModule(responseBytes("Refreshed", { entry_map = { first = "refresh" } })))
		ExpectFunction(inputData()).toEqual({ entry_map = { first = "refresh" } })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		List[3].onMessage(EncodeStreamFrameModule(responseBytes("Refreshed", { entry_map = { second = "frame" } })))
		ExpectFunction(inputData()).toEqual({ entry_map = { first = "refresh", second = "frame" } })
		ExpectFunction(FnResult).toHaveBeenCalled()
	end)
	ItFunction("SHOULD merge a next page's input data with the page's merge hook", function()
		-- upvalues: installHost (upval), Jest (upval), StreamingFeedMergeStrategyModule (upval), definition (upval), CreateSduiAdapterModule (upval), mergeHooks (upval), responseBytes (upval), ExpectFunction (upval)
		installHost()
		local FnResult = Jest.fn(StreamingFeedMergeStrategyModule)
		local Copy = table.clone(definition())
		Copy.data = table.clone(Copy.data)
		Copy.data.request = table.clone(Copy.data.request)
		Copy.data.request.isStreaming = nil
		local SduiAdapterModule = CreateSduiAdapterModule(Copy, { merge = mergeHooks(FnResult) })
		local Request = Copy.data.request
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(buffer.fromstring((responseBytes("Two", { entry_map = { two = "2" } }))), Request), SduiAdapterModule.apply(SduiAdapterModule.decode(buffer.fromstring((responseBytes("One", { entry_map = { one = "1" } }))), Request), nil), {})
		ExpectFunction(FnResult).toHaveBeenCalled()
		ExpectFunction(ApplyResult.inputData[Copy.sduiPage.surfaceKey].get(false)).toEqual({ entry_map = { one = "1", two = "2" } })
	end)
	ItFunction("SHOULD send Sdui_StaleResponseDiscarded once for a stream the identity reset dropped, buffered for a buffered page", function()
		-- upvalues: installHost (upval), definition (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), EncodeStreamFrameModule (upval), responseBytes (upval), complete (upval), SduiPageTelemetryModule (upval), ExpectFunction (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(p1, OnComplete)
			-- upvalues: List (copy)
			table.insert(List, {
				onMessage = p1.onMessage,
				onComplete = OnComplete,
				body = p1.body
			})
			
			return function() end
		end
		
		local DefinitionResult = definition()
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, nil, nil)
		})
		Page.load()
		List[1].onMessage(EncodeStreamFrameModule(responseBytes("Before")))
		InstallHostResult.set.userId(2)
		List[1].onMessage(EncodeStreamFrameModule(responseBytes("Late")))
		complete(List[1], "")
		local Copy = table.clone(DefinitionResult)
		Copy.data = table.clone(Copy.data)
		Copy.data.request = table.clone(Copy.data.request)
		Copy.data.request.isStreaming = nil
		CreateSduiAdapterModule(Copy).onStale("response")
		local SurfaceKey = DefinitionResult.sduiPage.surfaceKey
		local List1 = {}
		
		for _, value in InstallHostResult.recorded.telemetry do
			if value.config.eventName == SduiPageTelemetryModule.eventNames.Sdui_StaleResponseDiscarded then
				table.insert(List1, (assert(assert(value.data, "event has data").customFields, "event has customFields")))
			end
		end
		ExpectFunction(List1).toEqual({
			{
				mode = "streaming",
				stage = "streamFrame",
				surface = SurfaceKey
			},
			{
				mode = "buffered",
				stage = "response",
				surface = SurfaceKey
			}
		})
		local DataResult = Page.data(false)
		ExpectFunction(DataResult == nil or DataResult.entries[SurfaceKey] == nil).toBe(true)
	end)
	ItFunction("SHOULD keep the last frame's decode and data-update marks when the stream settles", function()
		-- upvalues: installHost (upval), definition (upval), CreateSduiAdapterModule (upval), CreatePageFunction (upval), EncodeStreamFrameModule (upval), responseBytes (upval), complete (upval), ExpectFunction (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(p1, OnComplete)
			-- upvalues: List (copy)
			table.insert(List, {
				onMessage = p1.onMessage,
				onComplete = OnComplete,
				body = p1.body
			})
			
			return function() end
		end
		
		local DefinitionResult = definition()
		local SduiAdapterModule = CreateSduiAdapterModule(DefinitionResult)
		local v1 = nil
		local Copy = table.clone(SduiAdapterModule)
		Copy.timing = table.freeze({
			sink = SduiAdapterModule.timing.sink,
			servedFromCache = SduiAdapterModule.timing.servedFromCache,
			bodyReady = function(p1)
				-- upvalues: v1 (ref), SduiAdapterModule (copy)
				v1 = p1
				SduiAdapterModule.timing.bodyReady(p1)
			end
		})
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = table.freeze(Copy)
		})
		Page.startPageTimer()
		Page.load()
		List[1].onMessage(EncodeStreamFrameModule(responseBytes("First")))
		InstallHostResult.advance(1)
		List[1].onMessage(EncodeStreamFrameModule(responseBytes("Last")))
		local ResponseDataUpdateEnd = v1.markedAt("ResponseDataUpdateEnd")
		InstallHostResult.advance(1)
		complete(List[1], "")
		ExpectFunction(Page.uiStatus(false)).toBe("Resolved")
		ExpectFunction(v1.markedAt("ResponseDataUpdateEnd")).toBe(ResponseDataUpdateEnd)
		ExpectFunction(v1.markedAt("ResponseDecodeBegin") <= ResponseDataUpdateEnd).toBe(true)
		ExpectFunction(ResponseDataUpdateEnd < v1.markedAt("UiResponseReceived")).toBe(true)
	end)
end)