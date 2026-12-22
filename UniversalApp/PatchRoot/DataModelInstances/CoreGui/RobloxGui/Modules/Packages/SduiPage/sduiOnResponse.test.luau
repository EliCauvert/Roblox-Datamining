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

DescribeFunction("SDUI onResponse", function()
	-- upvalues: ItFunction (copy), installHost (copy), Frozen (copy), definition (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), responseBytes (copy), ExpectFunction (copy), SduiPageTelemetryModule (copy), HomePage (copy), SduiErrorsModule (copy)
	ItFunction("SHOULD run onResponse only for the page's own buffered response, with the fields its send carried", function()
		-- upvalues: installHost (upval), Frozen (upval), definition (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), responseBytes (upval), ExpectFunction (upval), SduiPageTelemetryModule (upval)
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
		
		local Copy = table.clone(Frozen)
		Copy.pagination = {
			requestField = "session_id",
			token = { path = "request_id" }
		}
		local DefinitionResult = definition({
			surfaceKey = "HooksPagedSurface",
			itemRefresh = { entries = "entry_map" }
		}, { request = table.freeze(Copy) })
		local List1 = {}
		local List2 = {}
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, {
				requestFields = function(_, p2)
					-- upvalues: List2 (copy)
					table.insert(List2, { cause = p2.cause, item = p2.item, nextPage = p2.nextPage })
					
					return { topic_ids = { "top" } }
				end,
				onResponse = function(p2, p3)
					-- upvalues: List1 (copy)
					table.insert(List1, { requestId = p2.request_id, topicIds = p3.topic_ids })
				end
			})
		})
		Page.load()
		List[1].complete(responseBytes("One", "token-2", { alpha = { title = "a1" } }))
		ExpectFunction(List1).toEqual({ { requestId = "token-2", topicIds = { "top" } } })
		local CountTelemetry = #InstallHostResult.recorded.telemetry
		local v1 = nil
		Page.refreshItem({ key = "alpha" }):andThen(function(Result)
			-- upvalues: v1 (ref)
			v1 = Result
		end)
		ExpectFunction(#List).toBe(2)
		List[2].complete(responseBytes("Two", nil, { alpha = { title = "a2" } }))
		ExpectFunction(v1).toBe(true)
		local List3 = {}
		
		for i = CountTelemetry + 1, #InstallHostResult.recorded.telemetry do
			local TelemetryEntry = InstallHostResult.recorded.telemetry[i]
			local CustomFields = if TelemetryEntry.data then TelemetryEntry.data.customFields else nil
			
			if string.sub(TelemetryEntry.config.eventName, 1, 5) == "Sdui_" then
				table.insert(List3, {
					TelemetryEntry.config.eventName,
					if CustomFields then CustomFields.pageKey else nil
				})
			end
		end
		ExpectFunction(List3).toEqual({
			{
				SduiPageTelemetryModule.eventNames.Sdui_PageStatus,
				"HooksPagedSurface"
			},
			{
				SduiPageTelemetryModule.eventNames.Sdui_PagePayloadSize,
				"HooksPagedSurface"
			},
			{
				SduiPageTelemetryModule.eventNames.Sdui_RequestOutcome,
				"HooksPagedSurface"
			}
		})
		Page.loadMore({})
		ExpectFunction(#List).toBe(3)
		List[3].complete(responseBytes("Three", nil, { beta = { title = "b1" } }))
		ExpectFunction(Page.isLoadingMore(false)).toBe(false)
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(List2).toEqual({
			{ cause = "mount", nextPage = false },
			{ cause = "loadMore", nextPage = true },
			{ cause = "item", item = "alpha", nextPage = false }
		})
	end)
	ItFunction("SHOULD NOT run onResponse for a response an identity reset dropped", function()
		-- upvalues: installHost (upval), definition (upval), Frozen (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), responseBytes (upval), ExpectFunction (upval)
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
		local DefinitionResult = definition({ surfaceKey = "HooksDroppedSurface" }, { request = Frozen })
		CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, {
				onResponse = function(p2)
					-- upvalues: List1 (copy)
					table.insert(List1, p2.request_id)
				end
			})
		}).load()
		InstallHostResult.set.userId(2)
		List[1].complete(responseBytes("Before", "req-before"))
		ExpectFunction(List1).toEqual({})
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD NOT run onResponse for a copy restored from disk", function()
		-- upvalues: installHost (upval), HomePage (upval), responseBytes (upval), definition (upval), Frozen (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), ExpectFunction (upval)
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
		
		InstallHostResult.setWallTimeMillis(1000000)
		InstallHostResult.storageValues.SduiHooksRestore = `\{"{InstallHostResult.identity.userId(false)}":\{"data":"stored","lastUpdatedTime":1000,"version":1}}`
		local DecodeResult = HomePage.HomePageResponse.decode(responseBytes("Disk", "req-disk"))
		local DefinitionResult = definition({ surfaceKey = "HooksRestoreSurface" }, {
			request = Frozen,
			recover = {
				persisted = {
					key = "SduiHooksRestore",
					version = 1,
					timeToLiveDays = 30,
					payload = {
						build = function(): string
							return "stored"
						end,
						restore = function()
							-- upvalues: DecodeResult (copy)
							return DecodeResult
						end,
						onStorageError = function() end
					}
				}
			}
		})
		local Count = 0
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, {
				onResponse = function()
					-- upvalues: Count (ref)
					Count += 1
				end
			})
		})
		Page.load()
		List[1].fail()
		ExpectFunction(Page.servedFrom(false)).toBe("persisted")
		ExpectFunction(Page.uiStatus(false)).toBe("Resolved")
		ExpectFunction(Count).toBe(0)
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD report a throw in onResponse and keep the response's data and status", function()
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
				end
			})
			
			return function() end
		end
		
		local Count = 0
		local DefinitionResult = definition({ surfaceKey = "HooksThrowSurface" }, { request = Frozen })
		local Page = CreatePageFunction({
			definition = DefinitionResult,
			adapter = CreateSduiAdapterModule(DefinitionResult, {
				onResponse = function()
					-- upvalues: Count (ref)
					Count += 1
					error("hook failed")
				end
			})
		})
		Page.load()
		List[1].complete(responseBytes("One", "req-1"))
		ExpectFunction(Count).toBe(1)
		ExpectFunction(Page.uiStatus(false)).toBe("Resolved")
		ExpectFunction(Page.data(false)).never.toBeNil()
		local Count1 = 0
		
		for _, call in InstallHostResult2.mock.calls do
			if call[1] == SduiErrorsModule.SduiErrorType.CodeError then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(1)
	end)
end)