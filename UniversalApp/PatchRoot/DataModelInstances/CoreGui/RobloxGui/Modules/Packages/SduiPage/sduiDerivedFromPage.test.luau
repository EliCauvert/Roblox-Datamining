local Parent = script:FindFirstAncestor("SduiPage").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SignalsModule = require(Parent.Signals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local PageResourcesModule = require(Parent.SduiPage.pageResources)
local TemplateApiMessages = require(Parent.ServiceContractsProto).apppageplatform.templates.template_api_messages
local Frozen = table.freeze({
	name = "GetSduiTemplates",
	method = "POST",
	base = "apis",
	path = "/landing-page-api/v1/templates",
	bodyField = "message",
	encoding = "protobuf"
})
local Frozen1 = table.freeze({
	package = "apppageplatform.templates.template_api_messages",
	request = "GetTemplatesRequest",
	response = "GetTemplatesResponse"
})
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function installHost()
	-- upvalues: Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), Jest (copy), GetSduiLoggerFunction (copy)
	local CallbackResult = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	InstallTestEnvironmentModule()
	Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
	
	return CallbackResult
end

local function _(p1)
	local List = {}
	
	function p1.transport.request(Request, Callback)
		-- upvalues: List (copy)
		table.insert(List, {
			request = Request,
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

local function templatesBytes()
	-- upvalues: TemplateApiMessages (copy)
	return buffer.fromstring(buffer.tostring(TemplateApiMessages.GetTemplatesResponse.jsonDecode({
		templates = {
			["detail-1"] = {
				roblox_component = "Detail",
				template = {
					text = {
						shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
						props = { text = { binding_path = "items" } }
					}
				}
			}
		},
		component_mappings = {
			{
				display_location = "DISPLAY_LOCATION_HOME_SORT_DETAIL",
				roblox_component_to_template_id = { Detail = "detail-1" }
			}
		}
	}):encode()))
end

local function registerSource()
	-- upvalues: SignalsModule (copy), List (copy), PageResourcesModule (copy)
	local Loading, Loading2 = SignalsModule.createSignal("Loading")
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local config = { loads = {}, refreshes = {} }
	config.resource = {
		uiStatus = Loading,
		data = Signal1,
		load = function(p1)
			-- upvalues: config (copy)
			table.insert(config.loads, p1)
		end,
		refresh = function(p1)
			-- upvalues: config (copy)
			table.insert(config.refreshes, p1)
		end
	}
	
	function config.show(p1)
		-- upvalues: Signal2 (copy), Signal2_1 (copy), Signal (copy), Loading2 (copy)
		Signal2(p1)
		Signal2_1({
			inputData = { Home_home_page_feed = { get = Signal, set = Signal2 } },
			entries = {}
		})
		Loading2("Resolved")
	end
	
	config.setFeed = Signal2
	
	function config.fail()
		-- upvalues: Loading2 (copy)
		Loading2("Error")
	end
	
	PageResourcesModule.register("Home", {
		surfaceKey = "Home",
		entryKey = "home",
		resource = config.resource
	}, {
		onDispose = function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
		end
	})
	
	return config
end

local _ = function(p1)
	local Text = p1.config:read("text", false)
	
	return if Text then Text.data else nil
end

local function derivedPage(List, Enabled, p1)
	-- upvalues: Frozen (copy), Frozen1 (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy)
	local Frozen2 = table.freeze({
		route = "HomeSortDetail",
		adapter = "sdui",
		name = p1 or "HomeSortDetail",
		data = { request = Frozen },
		sduiPage = {
			surfaceKey = "HomeSortDetail",
			enableTemplateCache = true,
			configKey = if p1 then `{p1}-sort1` else "HomeSortDetail-sort1",
			proto = Frozen1,
			templates = { displayLocation = "DISPLAY_LOCATION_HOME_SORT_DETAIL" },
			derivedFrom = { configKey = "Home", contentIdentifier = "home_page_feed" }
		}
	})
	
	return CreatePageFunction({
		definition = Frozen2,
		adapter = CreateSduiAdapterModule(Frozen2, {
			buildEntry = function(Callback)
				-- upvalues: Enabled (copy)
				if Enabled == false then
					return nil
				end
				if Enabled == "throw" then
					error("buildEntry failed")
				end
				return {
					robloxComponentType = "Detail",
					identifier = "home_sort_detail_feed",
					componentInputDataGetter = function(p2)
						-- upvalues: Callback (copy)
						local CallbackResult = Callback(p2)
						
						return if CallbackResult then { items = CallbackResult.entry_map.sort1 } else {}
					end
				}
			end,
			onEntryFailed = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
	})
end

DescribeFunction("SDUI page derived from another page", function()
	-- upvalues: ItFunction (copy), installHost (copy), registerSource (copy), derivedPage (copy), List (copy), SignalsModule (copy), ExpectFunction (copy), TemplateApiMessages (copy), templatesBytes (copy), GetSduiTemplateStoreModule (copy), Frozen (copy), Frozen1 (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy)
	ItFunction("SHOULD wait Loading for its source, then send the template request and resolve with the derived entry", function()
		-- upvalues: installHost (upval), registerSource (upval), derivedPage (upval), List (upval), SignalsModule (upval), ExpectFunction (upval), TemplateApiMessages (upval), templatesBytes (upval), GetSduiTemplateStoreModule (upval)
		local List1 = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List1 (copy)
			table.insert(List1, {
				request = Request,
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
		
		local RegisterSourceResult = registerSource()
		local t = {}
		local DerivedPageResult = derivedPage(t)
		local DataResult = nil
		table.insert(List, SignalsModule.createEffect(function(p1)
			-- upvalues: DerivedPageResult (copy), DataResult (ref)
			if DerivedPageResult.uiStatus(p1) == "Resolved" and DataResult == nil then
				DataResult = DerivedPageResult.data(false)
			end
		end))
		DerivedPageResult.load()
		ExpectFunction(#List1).toBe(0)
		ExpectFunction(DerivedPageResult.uiStatus(false)).toBe("Loading")
		ExpectFunction(RegisterSourceResult.loads).toEqual({ "mount" })
		RegisterSourceResult.show({ entry_map = { sort1 = "first" } })
		ExpectFunction(#List1).toBe(1)
		ExpectFunction((string.sub(List1[1].request.url, -30))).toBe("/landing-page-api/v1/templates")
		ExpectFunction(TemplateApiMessages.GetTemplatesRequest.decode(buffer.fromstring(List1[1].request.body)).display_locations).toEqual({ "DISPLAY_LOCATION_HOME_SORT_DETAIL" })
		ExpectFunction(DerivedPageResult.uiStatus(false)).toBe("Loading")
		List1[1].complete(templatesBytes())
		assert(DataResult, "the page resolved")
		local HomeSortDetailSort1HomeSortDetailFeed = DataResult.entries["HomeSortDetail-sort1_home_sort_detail_feed"]
		ExpectFunction(HomeSortDetailSort1HomeSortDetailFeed).never.toBeNil()
		ExpectFunction(HomeSortDetailSort1HomeSortDetailFeed.config).never.toBeNil()
		ExpectFunction(GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("HomeSortDetail")).toEqual({ Detail = "detail-1" })
		RegisterSourceResult.setFeed({ entry_map = { sort1 = "second" } })
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(DerivedPageResult.uiStatus(false)).toBe("Resolved")
		ExpectFunction(t).toEqual({})
		DerivedPageResult.refresh({ cause = "pull" })
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(RegisterSourceResult.refreshes).toEqual({ { cause = "pull" } })
	end)
	ItFunction("SHOULD redraw the derived entry from the source's refreshed data, with no send of its own", function()
		-- upvalues: installHost (upval), registerSource (upval), derivedPage (upval), templatesBytes (upval), ExpectFunction (upval)
		local List = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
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
		
		local RegisterSourceResult = registerSource()
		RegisterSourceResult.show({ entry_map = { sort1 = "first" } })
		local t = {}
		local DerivedPageResult = derivedPage(t)
		DerivedPageResult.load()
		List[1].complete(templatesBytes())
		local HomeSortDetailSort1HomeSortDetailFeed = DerivedPageResult.data(false).entries["HomeSortDetail-sort1_home_sort_detail_feed"]
		local Text = HomeSortDetailSort1HomeSortDetailFeed.config:read("text", false)
		ExpectFunction(if Text then Text.data else nil).toBe("first")
		DerivedPageResult.refresh({ cause = "pull" })
		RegisterSourceResult.setFeed({ entry_map = { sort1 = "second" } })
		local Text1 = HomeSortDetailSort1HomeSortDetailFeed.config:read("text", false)
		ExpectFunction(if Text1 then Text1.data else nil).toBe("second")
		ExpectFunction(DerivedPageResult.data(false).entries["HomeSortDetail-sort1_home_sort_detail_feed"]).toBe(HomeSortDetailSort1HomeSortDetailFeed)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(t).toEqual({})
	end)
	ItFunction("SHOULD refresh the source on a store-driven refresh and a tab re-tap, and re-send its own request on retry", function()
		-- upvalues: installHost (upval), registerSource (upval), derivedPage (upval), ExpectFunction (upval), templatesBytes (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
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
		
		local RegisterSourceResult = registerSource()
		RegisterSourceResult.show({ entry_map = { sort1 = "first" } })
		local DerivedPageResult = derivedPage({})
		DerivedPageResult.load()
		List[1].fail()
		ExpectFunction(DerivedPageResult.uiStatus(false)).toBe("Error")
		DerivedPageResult.refresh({ cause = "store" })
		DerivedPageResult.refresh({
			cause = "tab-retap",
			input = { request_intent = "manualRefresh" }
		})
		ExpectFunction(RegisterSourceResult.refreshes).toEqual({
			{ cause = "store" },
			{
				cause = "tab-retap",
				input = { request_intent = "manualRefresh" }
			}
		})
		ExpectFunction(#List).toBe(1)
		DerivedPageResult.refresh({ cause = "retry" })
		ExpectFunction(#List).toBe(2)
		List[2].complete(templatesBytes())
		ExpectFunction(DerivedPageResult.uiStatus(false)).toBe("Resolved")
		ExpectFunction(#RegisterSourceResult.refreshes).toBe(2)
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD show the error state and report the reason when the source fails", function()
		-- upvalues: installHost (upval), registerSource (upval), derivedPage (upval), ExpectFunction (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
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
		
		local RegisterSourceResult = registerSource()
		local t = {}
		local DerivedPageResult = derivedPage(t)
		DerivedPageResult.load()
		RegisterSourceResult.fail()
		ExpectFunction(#List).toBe(0)
		ExpectFunction(DerivedPageResult.uiStatus(false)).toBe("Error")
		ExpectFunction(t).toEqual({ "data" })
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD wait Loading, sending nothing, while no source page is registered", function()
		-- upvalues: installHost (upval), derivedPage (upval), ExpectFunction (upval)
		local List = {}
		
		installHost().transport.request = function(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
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
		
		local t = {}
		local DerivedPageResult = derivedPage(t)
		DerivedPageResult.load()
		ExpectFunction(#List).toBe(0)
		ExpectFunction(DerivedPageResult.uiStatus(false)).toBe("Loading")
		ExpectFunction(t).toEqual({})
	end)
	ItFunction("SHOULD ask a source in Error to retry when the page begins its send", function()
		-- upvalues: installHost (upval), registerSource (upval), derivedPage (upval), ExpectFunction (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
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
		
		local RegisterSourceResult = registerSource()
		RegisterSourceResult.fail()
		derivedPage({}).load()
		ExpectFunction(RegisterSourceResult.refreshes).toEqual({ { cause = "retry" } })
		ExpectFunction(RegisterSourceResult.loads).toEqual({})
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD show the error state and report the reason when the templates or buildEntry fail", function()
		-- upvalues: installHost (upval), registerSource (upval), derivedPage (upval), ExpectFunction (upval), templatesBytes (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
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
		
		registerSource().show({ entry_map = { sort1 = "first" } })
		local t = {}
		local DerivedPageResult = derivedPage(t)
		DerivedPageResult.load()
		List[1].fail()
		ExpectFunction(DerivedPageResult.uiStatus(false)).toBe("Error")
		local HomeSortDetailNoEntry = derivedPage(t, false, "HomeSortDetailNoEntry")
		HomeSortDetailNoEntry.load()
		List[2].complete(templatesBytes())
		ExpectFunction(HomeSortDetailNoEntry.uiStatus(false)).toBe("Error")
		local Throw = derivedPage(t, "throw", "HomeSortDetailThrows")
		Throw.load()
		List[3].complete(templatesBytes())
		ExpectFunction(Throw.uiStatus(false)).toBe("Error")
		ExpectFunction(t).toEqual({ "templates", "entry", "entry" })
		InstallHostResult.takeReportedErrors()
	end)
	ItFunction("SHOULD send only the template request for a page with no data, fail on its error and recover on retry", function()
		-- upvalues: installHost (upval), Frozen (upval), Frozen1 (upval), CreatePageFunction (upval), CreateSduiAdapterModule (upval), ExpectFunction (upval), templatesBytes (upval)
		local InstallHostResult = installHost()
		local List = {}
		
		function InstallHostResult.transport.request(Request, Callback)
			-- upvalues: List (copy)
			table.insert(List, {
				request = Request,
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
		local Frozen2 = table.freeze({
			name = "NoDataTemplates",
			route = "NoDataTemplates",
			adapter = "sdui",
			data = { request = Frozen },
			sduiPage = {
				surfaceKey = "NoDataTemplates",
				configKey = "NoDataTemplates",
				enableTemplateCache = true,
				noData = true,
				proto = Frozen1,
				templates = { displayLocation = "DISPLAY_LOCATION_HOME_SORT_DETAIL" }
			}
		})
		local Page = CreatePageFunction({
			definition = Frozen2,
			adapter = CreateSduiAdapterModule(Frozen2, {
				buildEntry = function(Callback)
					-- upvalues: ExpectFunction (upval)
					ExpectFunction(Callback(false)).toBeNil()
					
					return {
						robloxComponentType = "Detail",
						identifier = "no_data_feed",
						componentInputData = { items = "x" }
					}
				end,
				onEntryFailed = function(p1)
					-- upvalues: List1 (copy)
					table.insert(List1, p1)
				end
			})
		})
		Page.load()
		ExpectFunction(#List).toBe(1)
		List[1].fail()
		ExpectFunction(Page.uiStatus(false)).toBe("Error")
		ExpectFunction(List1).toEqual({ "templates" })
		Page.refresh({ cause = "retry" })
		ExpectFunction(#List).toBe(2)
		List[2].complete(templatesBytes())
		ExpectFunction(Page.uiStatus(false)).toBe("Resolved")
		local DataResult = Page.data(false)
		assert(DataResult, "the page resolved")
		ExpectFunction(DataResult.entries.NoDataTemplates_no_data_feed).never.toBeNil()
		InstallHostResult.takeReportedErrors()
	end)
end)