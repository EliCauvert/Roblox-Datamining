local Parent = script:FindFirstAncestor("SduiPage").Parent
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local HomePage = require(Parent.ServiceContractsProto).apppageplatform.home.home_page
local Callback = FakeRuntimeHostsModule(AfterEach)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function installHost()
	-- upvalues: Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), Jest (copy), GetSduiLoggerFunction (copy)
	local CallbackResult = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	InstallTestEnvironmentModule()
	local MockImplementationResult = Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
	MockImplementationResult.mockClear()
	
	return CallbackResult, MockImplementationResult
end

local Frozen = table.freeze({
	name = "GetHooksPage",
	method = "POST",
	base = "apis",
	path = "/sdui-hooks/v1",
	bodyField = "message",
	encoding = "protobuf"
})

local function definition(List, p1)
	-- upvalues: Frozen (copy)
	local SduiPage = {
		surfaceKey = "HooksSurface",
		proto = {
			package = "apppageplatform.home.home_page",
			response = "HomePageResponse",
			request = "HomePageRequest"
		}
	}
	
	for i, value in List do
		SduiPage[i] = value
	end
	SduiPage.session = nil
	SduiPage.itemRefresh = nil
	
	return table.freeze({
		route = "Home",
		adapter = "sdui",
		name = if p1 then `SduiHooksPage-{SduiPage.surfaceKey}` else "SduiHooksPage",
		data = p1 or { request = Frozen },
		requestOptions = table.freeze({
			requestFields = table.freeze({ topic_ids = table.freeze({ owned = true }) }),
			session = SduiPage.session
		}),
		responseOptions = table.freeze({ itemRefresh = SduiPage.itemRefresh }),
		sduiPage = SduiPage
	})
end

local function responseBytes(Literal, Request_id, Entry_map)
	-- upvalues: HomePage (copy)
	local config = {
		page_entry = { roblox_component = "Title", identifier = "" }
	}
	
	if Entry_map then
		config.input_data = { sandbox_content = { entry_map = Entry_map } }
	end
	return buffer.fromstring(buffer.tostring(HomePage.HomePageResponse.jsonDecode({
		page_entries = { config },
		templates = {
			title = {
				roblox_component = "Title",
				template = {
					text = {
						shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
						props = { text = { literal = Literal } }
					}
				}
			}
		},
		request_id = Request_id
	}):encode()))
end

local function _(p2)
	local List = {}
	
	function p2.transport:request(Callback)
		-- upvalues: List (copy)
		table.insert(List, {
			complete = function(Body)
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 200, body = Body, headers = {} })
			end,
			fail = function()
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 500, body = "", headers = {} })
			end
		})
		
		return function() end
	end
	
	return List
end

local Templates = HomePage.HomePageResponse.jsonDecode({
	templates = {
		feed = {
			roblox_component = "Feed",
			template = {
				text = {
					shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
					props = { text = { literal = "feed" } }
				}
			}
		}
	}
}).templates

local function feedResponse(Value)
	-- upvalues: Templates (copy)
	return {
		page_entries = {
			{
				page_entry = { roblox_component = "Feed", identifier = "feed" },
				input_data = { kind = { type = "vertical_feed", value = Value } }
			}
		},
		templates = Templates
	}
end

DescribeFunction("SDUI item refresh", function()
	-- upvalues: ItFunction (copy), installHost (copy), CreateSduiAdapterModule (copy), definition (copy), feedResponse (copy), ExpectFunction (copy), SduiErrorsModule (copy)
	ItFunction("SHOULD replace only the item, keep its siblings and other fields, merge the declared paths and keep the tree", function()
		-- upvalues: installHost (upval), CreateSduiAdapterModule (upval), definition (upval), feedResponse (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local _, InstallHostResult2 = installHost()
		local SduiAdapterModule = CreateSduiAdapterModule(definition({
			contentIdentifier = "feed",
			itemRefresh = { entries = "entry_map", merged = { "content_pools" } }
		}))
		local ApplyResult = SduiAdapterModule.apply(feedResponse({
			entry_order = { "alpha", "beta" },
			entry_map = { alpha = { title = "a1" }, beta = { title = "b1" } },
			content_pools = { p1 = { "x" } }
		}), nil)
		local HooksSurfaceFeed = ApplyResult.entries.HooksSurface_feed
		local GetFunction = ApplyResult.inputData.HooksSurface_feed.get
		ExpectFunction(SduiAdapterModule.beginItem({ key = "unknown" }, ApplyResult)).toBeNil()
		local BeginItemResult = SduiAdapterModule.beginItem({ key = "alpha" }, ApplyResult)
		ExpectFunction(BeginItemResult(ApplyResult)).toBe(true)
		local ApplyItemResult = SduiAdapterModule.applyItem(feedResponse({
			entry_order = { "alpha" },
			entry_map = { alpha = { title = "a2" }, gamma = { title = "c1" } },
			content_pools = { p2 = { "y" } }
		}), ApplyResult, { key = "alpha" })
		ExpectFunction(ApplyItemResult).never.toBeNil()
		ExpectFunction(ApplyItemResult.entries.HooksSurface_feed).toBe(HooksSurfaceFeed)
		ExpectFunction(ApplyItemResult.inputData.HooksSurface_feed.get).toBe(GetFunction)
		local GetResult = GetFunction(false)
		ExpectFunction(GetResult.entry_map).toEqual({ alpha = { title = "a2" }, beta = { title = "b1" } })
		ExpectFunction(GetResult.entry_order).toEqual({ "alpha", "beta" })
		ExpectFunction(GetResult.content_pools).toEqual({ p1 = { "x" }, p2 = { "y" } })
		ExpectFunction(BeginItemResult(ApplyItemResult)).toBe(true)
		local FeedResponseResult = feedResponse({ entry_map = { beta = { title = "b2" } } })
		ExpectFunction(SduiAdapterModule.applyItem(FeedResponseResult, ApplyItemResult, { key = "alpha" })).toBeNil()
		ExpectFunction(SduiAdapterModule.applyItem(FeedResponseResult, ApplyItemResult, { key = "alpha", isOmissionExpected = true })).toBeNil()
		local Count = 0
		
		for _, call in InstallHostResult2.mock.calls do
			if call[1] == SduiErrorsModule.SduiErrorType.InvalidFeedInResponse then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		ExpectFunction(BeginItemResult((SduiAdapterModule.apply(feedResponse({ entry_map = { alpha = { title = "a3" } } }), ApplyItemResult)))).toBe(false)
	end)
end)
DescribeFunction("SDUI item send", function()
	-- upvalues: ItFunction (copy), installHost (copy), definition (copy), Frozen (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), responseBytes (copy), ExpectFunction (copy), SduiPageTelemetryModule (copy)
	ItFunction("SHOULD send cause item with the item key, read the session without rotating it and report the page events", function()
		-- upvalues: installHost (upval), definition (upval), Frozen (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), responseBytes (upval), ExpectFunction (upval), SduiPageTelemetryModule (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport:request(Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end
			})
			
			return function() end
		end
		
		local List1 = {}
		local Count = 0
		local DefinitionResult = definition({
			surfaceKey = "HooksItemSurface",
			itemRefresh = { entries = "entry_map" },
			session = {
				rotation = "perSend",
				getStore = function()
					-- upvalues: Count (ref)
					return {
						get = function(): string
							return "current"
						end,
						refresh = function(): string
							-- upvalues: Count (upval)
							Count += 1
							
							return "rotated"
						end
					}
				end
			}
		}, { request = Frozen })
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, {
				requestFields = function(_, p2)
					-- upvalues: List1 (copy)
					table.insert(List1, {
						cause = p2.cause,
						item = p2.item,
						sessionId = p2.sessionId
					})
					
					return {}
				end
			})
		})
		Page.load()
		List[1].complete(responseBytes("One", nil, { alpha = { title = "a1" } }))
		local CountTelemetry = #InstallHostResult.recorded.telemetry
		local v1 = nil
		Page.refreshItem({ key = "alpha" }):andThen(function(Result)
			-- upvalues: v1 (ref)
			v1 = Result
		end)
		ExpectFunction(#List).toBe(2)
		List[2].complete(responseBytes("Two", nil, { alpha = { title = "a2" } }))
		ExpectFunction(v1).toBe(true)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(List1).toEqual({
			{ cause = "mount", sessionId = "rotated" },
			{ cause = "item", item = "alpha", sessionId = "current" }
		})
		local List2 = {}
		
		for i = CountTelemetry + 1, #InstallHostResult.recorded.telemetry do
			local TelemetryEntry = InstallHostResult.recorded.telemetry[i]
			local CustomFields = if TelemetryEntry.data then TelemetryEntry.data.customFields else nil
			
			if string.sub(TelemetryEntry.config.eventName, 1, 5) == "Sdui_" then
				table.insert(List2, {
					TelemetryEntry.config.eventName,
					if CustomFields then CustomFields.pageKey else nil
				})
			end
		end
		ExpectFunction(List2).toEqual({
			{
				SduiPageTelemetryModule.eventNames.Sdui_PageStatus,
				"HooksItemSurface"
			},
			{
				SduiPageTelemetryModule.eventNames.Sdui_PagePayloadSize,
				"HooksItemSurface"
			},
			{
				SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome,
				"HooksItemSurface"
			}
		})
	end)
end)