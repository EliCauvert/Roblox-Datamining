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
			end,
			lose = function()
				-- upvalues: Callback (copy)
				Callback({ isOk = false, status = 0, body = "", headers = {} })
			end,
			completeJson = function()
				-- upvalues: Callback (copy)
				Callback({
					isOk = true,
					status = 200,
					body = "{\"kill\":\"switch\"}",
					headers = { ["Content-Type"] = "application/json" }
				})
			end,
			garble = function()
				-- upvalues: Callback (copy)
				Callback({
					isOk = true,
					status = 200,
					body = buffer.fromstring("\255\255 not a response"),
					headers = {}
				})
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
		local ApplyItemResult, ApplyItemResult2 = SduiAdapterModule.applyItem(feedResponse({
			entry_order = { "alpha" },
			entry_map = { alpha = { title = "a2" }, gamma = { title = "c1" } },
			content_pools = { p2 = { "y" } }
		}), ApplyResult, { key = "alpha" })
		ExpectFunction(ApplyItemResult).never.toBeNil()
		ExpectFunction(ApplyItemResult2).toBe(true)
		ExpectFunction(ApplyItemResult.entries.HooksSurface_feed).toBe(HooksSurfaceFeed)
		ExpectFunction(ApplyItemResult.inputData.HooksSurface_feed.get).toBe(GetFunction)
		local GetResult = GetFunction(false)
		ExpectFunction(GetResult.entry_map).toEqual({ alpha = { title = "a2" }, beta = { title = "b1" } })
		ExpectFunction(GetResult.entry_order).toEqual({ "alpha", "beta" })
		ExpectFunction(GetResult.content_pools).toEqual({ p1 = { "x" }, p2 = { "y" } })
		ExpectFunction(BeginItemResult(ApplyItemResult)).toBe(true)
		local FeedResponseResult = feedResponse({
			entry_map = { beta = { title = "b2" } },
			content_pools = { p3 = { "z" } }
		})
		local ApplyItemResult1, ApplyItemResult2_1 = SduiAdapterModule.applyItem(FeedResponseResult, ApplyItemResult, { key = "alpha" })
		ExpectFunction(ApplyItemResult1).never.toBeNil()
		ExpectFunction(ApplyItemResult2_1).toBe(false)
		local GetResult1 = GetFunction(false)
		ExpectFunction(GetResult1.entry_map).toEqual({ alpha = { title = "a2" }, beta = { title = "b1" } })
		ExpectFunction(GetResult1.content_pools).toEqual({ p1 = { "x" }, p2 = { "y" }, p3 = { "z" } })
		local _, ApplyItemResult2_2 = SduiAdapterModule.applyItem(FeedResponseResult, ApplyItemResult1, { key = "alpha", isOmissionExpected = true })
		ExpectFunction(ApplyItemResult2_2).toBe(false)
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
				end,
				lose = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = false, status = 0, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end,
				garble = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = buffer.fromstring("\255\255 not a response"),
						headers = {}
					})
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
DescribeFunction("SDUI item send failure", function()
	-- upvalues: ItFunction (copy), installHost (copy), definition (copy), Frozen (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), responseBytes (copy), ExpectFunction (copy), SduiErrorsModule (copy), SduiPageTelemetryModule (copy)
	ItFunction("SHOULD report FailedToFetchPage for the latest send of an item that fails, and not for one it superseded", function()
		-- upvalues: installHost (upval), definition (upval), Frozen (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), responseBytes (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local InstallHostResult, InstallHostResult2 = installHost()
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
				end,
				lose = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = false, status = 0, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end,
				garble = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = buffer.fromstring("\255\255 not a response"),
						headers = {}
					})
				end
			})
			
			return function() end
		end
		
		local DefinitionResult = definition({
			surfaceKey = "HooksFailSurface",
			itemRefresh = { entries = "entry_map" }
		}, { request = Frozen })
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult)
		})
		Page.load()
		List[1].complete(responseBytes("One", nil, { alpha = { title = "a1" } }))
		local List1 = {}
		
		local function refreshAlpha()
			-- upvalues: Page (copy), List1 (copy)
			Page.refreshItem({ key = "alpha" }):andThen(function(Result)
				-- upvalues: List1 (upval)
				table.insert(List1, Result)
			end)
		end
		
		refreshAlpha()
		refreshAlpha()
		List[2].fail()
		ExpectFunction(InstallHostResult2).never.toHaveBeenCalled()
		List[3].fail()
		ExpectFunction(List1).toEqual({ false, false })
		ExpectFunction(InstallHostResult2).toHaveBeenCalledTimes(1)
		ExpectFunction(InstallHostResult2.mock.calls[1][1]).toBe(SduiErrorsModule.SduiErrorType.FailedToFetchPage)
		ExpectFunction(InstallHostResult2.mock.calls[1][3]).toBe("HooksFailSurface")
		ExpectFunction(InstallHostResult2.mock.calls[1][2].name).toBe("sdui-hooks/v1")
	end)
	ItFunction("SHOULD name an item's reports apart from the page's own (its surface key), whatever the report", function()
		-- upvalues: installHost (upval), definition (upval), Frozen (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), responseBytes (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local InstallHostResult, InstallHostResult2 = installHost()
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
				end,
				lose = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = false, status = 0, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end,
				garble = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = buffer.fromstring("\255\255 not a response"),
						headers = {}
					})
				end
			})
			
			return function() end
		end
		
		local DefinitionResult = definition({
			surfaceKey = "HooksNameSurface",
			itemRefresh = { entries = "entry_map" }
		}, { request = Frozen })
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult)
		})
		Page.load()
		List[1].complete(responseBytes("One", nil, { alpha = { title = "a1" } }))
		Page.refreshItem({ key = "alpha" })
		List[2].complete(responseBytes("Two", nil, { beta = { title = "b1" } }))
		Page.refreshItem({ key = "alpha" })
		List[3].lose()
		local List1 = {}
		
		for _, call in InstallHostResult2.mock.calls do
			table.insert(List1, `{call[1]}:{call[2].name}`)
		end
		ExpectFunction(List1).toEqual({
			`{SduiErrorsModule.SduiErrorType.InvalidFeedInResponse}:sdui-hooks/v1`,
			`{SduiErrorsModule.SduiErrorType.FailedToFetchPage}:sdui-hooks/v1`
		})
	end)
	ItFunction("SHOULD settle a superseded item send: its status event, outcome counter and timer, with no report", function()
		-- upvalues: installHost (upval), definition (upval), Frozen (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), responseBytes (upval), ExpectFunction (upval), SduiPageTelemetryModule (upval)
		local InstallHostResult, InstallHostResult2 = installHost()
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
				end,
				lose = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = false, status = 0, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end,
				garble = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = buffer.fromstring("\255\255 not a response"),
						headers = {}
					})
				end
			})
			
			return function() end
		end
		
		local DefinitionResult = definition({
			surfaceKey = "HooksDroppedSurface",
			itemRefresh = { entries = "entry_map" }
		}, { request = Frozen })
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult)
		})
		local t = {}
		local Timer = {
			start = function() end,
			finish = function() end,
			mark = function() end,
			markedAt = function()
				return nil
			end,
			set = function(Key, p2)
				-- upvalues: t (copy)
				t[Key] = p2
			end,
			get = function(p2)
				-- upvalues: t (copy)
				return t[p2]
			end
		}
		Page.load()
		List[1].complete(responseBytes("One", nil, { alpha = { title = "a1" } }))
		local CountTelemetry = #InstallHostResult.recorded.telemetry
		Page.refreshItem({ key = "alpha", timer = Timer })
		Page.refreshItem({ key = "alpha" })
		List[2].fail()
		local EventNames = {}
		
		for i = CountTelemetry + 1, #InstallHostResult.recorded.telemetry do
			local EventName: string = InstallHostResult.recorded.telemetry[i].config.eventName
			
			if string.sub(EventName, 1, 5) == "Sdui_" then
				table.insert(EventNames, EventName)
			end
		end
		ExpectFunction(EventNames).toEqual({
			SduiPageTelemetryModule.eventNames.Sdui_PageStatus,
			SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome
		})
		ExpectFunction(t.requestStatus).toBe("FailedToLoad")
		ExpectFunction(InstallHostResult2).never.toHaveBeenCalled()
	end)
end)
DescribeFunction("SDUI item refresh of an entry with an identifier the definition does not declare", function()
	-- upvalues: ItFunction (copy), installHost (copy), CreateSduiAdapterModule (copy), definition (copy), feedResponse (copy), ExpectFunction (copy)
	ItFunction("SHOULD find the items of the page's only entry, as the root lookup does", function()
		-- upvalues: installHost (upval), CreateSduiAdapterModule (upval), definition (upval), feedResponse (upval), ExpectFunction (upval)
		installHost()
		local SduiAdapterModule = CreateSduiAdapterModule(definition({ itemRefresh = { entries = "entry_map" } }))
		local ApplyResult = SduiAdapterModule.apply(feedResponse({ entry_map = { alpha = { title = "a1" } } }), nil)
		ExpectFunction(ApplyResult.inputData.HooksSurface_feed).never.toBeNil()
		ExpectFunction(SduiAdapterModule.beginItem({ key = "alpha" }, ApplyResult)).never.toBeNil()
		ExpectFunction(SduiAdapterModule.beginItem({ key = "unknown" }, ApplyResult)).toBeNil()
	end)
end)
DescribeFunction("SDUI item refresh top-level fields", function()
	-- upvalues: ItFunction (copy), installHost (copy), CreateSduiAdapterModule (copy), definition (copy), feedResponse (copy), ExpectFunction (copy)
	ItFunction("SHOULD overwrite a scalar top-level field with the focused response's, as lua-apps does", function()
		-- upvalues: installHost (upval), CreateSduiAdapterModule (upval), definition (upval), feedResponse (upval), ExpectFunction (upval)
		installHost()
		local SduiAdapterModule = CreateSduiAdapterModule(definition({
			contentIdentifier = "feed",
			itemRefresh = { entries = "entry_map" }
		}))
		local GetResult = SduiAdapterModule.applyItem(feedResponse({
			next_page_token = "",
			entry_map = { alpha = { title = "a2" } }
		}), SduiAdapterModule.apply(feedResponse({
			next_page_token = "tok",
			entry_map = { alpha = { title = "a1" } }
		}), nil), { key = "alpha" }).inputData.HooksSurface_feed.get(false)
		ExpectFunction(GetResult.next_page_token).toBe("")
		ExpectFunction(GetResult.entry_map.alpha.title).toBe("a2")
	end)
end)
DescribeFunction("SDUI item send failure timer", function()
	-- upvalues: ItFunction (copy), installHost (copy), definition (copy), Frozen (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), responseBytes (copy), ExpectFunction (copy)
	ItFunction("SHOULD mark the item's own timer FailedToLoad when its send fails", function()
		-- upvalues: installHost (upval), definition (upval), Frozen (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), responseBytes (upval), ExpectFunction (upval)
		local List = {}
		
		installHost().transport.request = function(_, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				complete = function(Body)
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 200, body = Body, headers = {} })
				end,
				fail = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = true, status = 500, body = "", headers = {} })
				end,
				lose = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = false, status = 0, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end,
				garble = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = buffer.fromstring("\255\255 not a response"),
						headers = {}
					})
				end
			})
			
			return function() end
		end
		
		local DefinitionResult = definition({
			surfaceKey = "HooksTimerSurface",
			itemRefresh = { entries = "entry_map" }
		}, { request = Frozen })
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult)
		})
		local t = {}
		local Timer = {
			start = function() end,
			finish = function() end,
			mark = function() end,
			markedAt = function()
				return nil
			end,
			set = function(Key, p2)
				-- upvalues: t (copy)
				t[Key] = p2
			end,
			get = function(p2)
				-- upvalues: t (copy)
				return t[p2]
			end
		}
		Page.load()
		List[1].complete(responseBytes("One", nil, { alpha = { title = "a1" } }))
		Page.refreshItem({ key = "alpha", timer = Timer })
		List[2].fail()
		ExpectFunction(t.requestStatus).toBe("FailedToLoad")
	end)
end)
DescribeFunction("SDUI item send answered with a 2xx JSON body", function()
	-- upvalues: ItFunction (copy), installHost (copy), Frozen (copy), definition (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), responseBytes (copy), ExpectFunction (copy), SduiErrorsModule (copy)
	ItFunction("SHOULD report FailedToDecodeResponse once and mark the item's own timer FailedToLoad", function()
		-- upvalues: installHost (upval), Frozen (upval), definition (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), responseBytes (upval), ExpectFunction (upval), SduiErrorsModule (upval)
		local InstallHostResult, InstallHostResult2 = installHost()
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
				end,
				lose = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = false, status = 0, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end,
				garble = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = buffer.fromstring("\255\255 not a response"),
						headers = {}
					})
				end
			})
			
			return function() end
		end
		
		local DefinitionResult = definition({
			surfaceKey = "HooksJsonItemSurface",
			itemRefresh = { entries = "entry_map" }
		}, {
			request = table.freeze({
				responseEncoding = "protobuf",
				name = Frozen.name,
				method = Frozen.method,
				base = Frozen.base,
				path = Frozen.path,
				bodyField = Frozen.bodyField,
				encoding = Frozen.encoding
			})
		})
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult)
		})
		local t = {}
		local Timer = {
			start = function() end,
			finish = function() end,
			mark = function() end,
			markedAt = function()
				return nil
			end,
			set = function(Key, p2)
				-- upvalues: t (copy)
				t[Key] = p2
			end,
			get = function(p2)
				-- upvalues: t (copy)
				return t[p2]
			end
		}
		Page.load()
		List[1].complete(responseBytes("One", nil, { alpha = { title = "a1" } }))
		InstallHostResult2.mockClear()
		Page.refreshItem({ key = "alpha", timer = Timer })
		List[2].completeJson()
		ExpectFunction(t.requestStatus).toBe("FailedToLoad")
		local Count = 0
		
		for _, call in InstallHostResult2.mock.calls do
			if call[1] == SduiErrorsModule.SduiErrorType.FailedToDecodeResponse then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
end)
DescribeFunction("SDUI item send report rule", function()
	-- upvalues: installHost (copy), definition (copy), Frozen (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), responseBytes (copy), SduiErrorsModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function pageWithAlpha(SurfaceKey)
		-- upvalues: installHost (upval), definition (upval), Frozen (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), responseBytes (upval)
		local InstallHostResult, InstallHostResult2 = installHost()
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
				end,
				lose = function()
					-- upvalues: Callback (copy)
					Callback({ isOk = false, status = 0, body = "", headers = {} })
				end,
				completeJson = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = "{\"kill\":\"switch\"}",
						headers = { ["Content-Type"] = "application/json" }
					})
				end,
				garble = function()
					-- upvalues: Callback (copy)
					Callback({
						isOk = true,
						status = 200,
						body = buffer.fromstring("\255\255 not a response"),
						headers = {}
					})
				end
			})
			
			return function() end
		end
		
		local DefinitionResult = definition({
			surfaceKey = SurfaceKey,
			itemRefresh = { entries = "entry_map" }
		}, { request = Frozen })
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult)
		})
		Page.load()
		List[1].complete(responseBytes("One", nil, { alpha = { title = "a1" } }))
		
		return Page, List, InstallHostResult2
	end
	
	local function _(p2): number
		-- upvalues: SduiErrorsModule (upval)
		local Count = 0
		
		for _, call in p2.mock.calls do
			if call[1] == SduiErrorsModule.SduiErrorType.FailedToFetchPage then
				Count += 1
			end
		end
		return Count
	end
	
	ItFunction("SHOULD report FailedToFetchPage for an item send lost on the wire", function()
		-- upvalues: pageWithAlpha (copy), ExpectFunction (upval), SduiErrorsModule (upval)
		local HooksLostSurface, HooksLostSurface2, HooksLostSurface3 = pageWithAlpha("HooksLostSurface")
		HooksLostSurface.refreshItem({ key = "alpha" })
		HooksLostSurface2[2].lose()
		local Count = 0
		
		for _, call in HooksLostSurface3.mock.calls do
			if call[1] == SduiErrorsModule.SduiErrorType.FailedToFetchPage then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD report FailedToFetchPage for a 2xx response that could not be handled", function()
		-- upvalues: pageWithAlpha (copy), ExpectFunction (upval), SduiErrorsModule (upval)
		local HooksGarbledSurface, HooksGarbledSurface2, HooksGarbledSurface3 = pageWithAlpha("HooksGarbledSurface")
		HooksGarbledSurface.refreshItem({ key = "alpha" })
		HooksGarbledSurface2[2].garble()
		local Count = 0
		
		for _, call in HooksGarbledSurface3.mock.calls do
			if call[1] == SduiErrorsModule.SduiErrorType.FailedToFetchPage then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
end)