local Parent = script:FindFirstAncestor("SduiPage").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local GcProbeModule = require(Parent.Dev.HostDev.TestHelpers.gcProbe)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local TemplateLocaleModule = require(Parent.SduiBuilder.templateLocale)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local HomePage = ServiceContractsProtoModule.apppageplatform.home.home_page
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local Frozen = table.freeze({
	name = "SduiRebuildPage",
	route = "Home",
	adapter = "sdui",
	data = {
		request = table.freeze({
			name = "GetRebuildPage",
			method = "POST",
			base = "apis",
			path = "/sdui-rebuild/v1",
			bodyField = "message",
			encoding = "protobuf"
		})
	},
	sduiPage = {
		surfaceKey = "RebuildSurface",
		enableTemplateCache = true,
		proto = {
			package = "apppageplatform.home.home_page",
			response = "HomePageResponse",
			request = "HomePageRequest"
		}
	}
})

local function textTemplate()
	return {
		text = {
			shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
			props = {
				text = {
					translation = {
						namespace = "Feature.Rebuild",
						key = "Title",
						map_key = "k1"
					}
				}
			}
		}
	}
end

local function responseBytes(p1, K1, Request_id)
	-- upvalues: textTemplate (copy), HomePage (copy)
	return HomePage.HomePageResponse.jsonDecode({
		request_id = Request_id,
		page_entries = {
			{
				page_entry = { roblox_component = "Title", identifier = "" },
				input_data = {
					sandbox_content = { entry_map = { alpha = { title = "a1" } } }
				}
			}
		},
		templates = {
			[p1] = { roblox_component = "Title", template = textTemplate() }
		},
		localized_literals = { k1 = K1 }
	}):encode()
end

local function _()
	-- upvalues: ServiceContractsProtoModule (copy), textTemplate (copy)
	return ServiceContractsProtoModule.apppageplatform.shared.ui_component_schema.UiComponentSchema.jsonDecode((textTemplate()))
end

local function setup(Frozen1, Key, p1)
	-- upvalues: Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), Jest (copy), GetSduiLoggerFunction (copy), Frozen (copy), CreatePageFunction (copy), CreateSduiAdapterModule (copy), SignalsModule (copy)
	local Host = if p1 then p1.host else Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	local Sends = if p1 then p1.sends else {}
	
	if p1 == nil then
		InstallTestEnvironmentModule()
		Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
		
		function Host.transport:request(Callback)
			-- upvalues: Sends (copy)
			table.insert(Sends, function(Body)
				-- upvalues: Callback (copy)
				Callback({ isOk = true, status = 200, body = Body, headers = {} })
			end)
			
			return function() end
		end
	end
	local Frozen1_1 = Frozen1 or Frozen
	local Page = CreatePageFunction({
		definition = Frozen1_1,
		adapter = CreateSduiAdapterModule(Frozen1_1),
		key = Key
	})
	local Count = 0
	local v1 = nil
	
	return {
		host = Host,
		page = Page,
		sends = Sends,
		writes = function()
			-- upvalues: Count (ref)
			return Count
		end,
		config = function()
			-- upvalues: Page (copy)
			local _, Value = next(Page.data(false).entries)
			
			return Value.config
		end,
		stop = SignalsModule.createEffect(function(p2)
			-- upvalues: Page (copy), v1 (ref), Count (ref)
			local DataResult = Page.data(p2)
			
			if DataResult ~= nil and DataResult ~= v1 then
				v1 = DataResult
				Count += 1
			end
		end)
	}
end

local function liveLiteral(SurfaceKey, K1)
	-- upvalues: GetSduiTemplateStoreModule (copy), TemplateLocaleModule (copy)
	GetSduiTemplateStoreModule().applyLive({
		isCompleteMapping = false,
		surfaceKey = SurfaceKey,
		locale = TemplateLocaleModule.current(),
		literals = { k1 = K1 }
	})
end

local Frozen1 = table.freeze({
	name = "SduiRebuildPagedPage",
	route = "Home",
	adapter = "sdui",
	data = {
		request = table.freeze({
			name = "GetRebuildPagedPage",
			method = "POST",
			base = "apis",
			path = "/sdui-rebuild-paged/v1",
			bodyField = "message",
			encoding = "protobuf",
			pagination = {
				requestField = "session_id",
				token = { path = "request_id" }
			}
		})
	},
	sduiPage = Frozen.sduiPage
})
DescribeFunction("SDUI live rebuild", function()
	-- upvalues: ItFunction (copy), setup (copy), responseBytes (copy), ExpectFunction (copy), liveLiteral (copy), GetSduiTemplateStoreModule (copy), TemplateLocaleModule (copy), ServiceContractsProtoModule (copy), textTemplate (copy), Frozen (copy), Frozen1 (copy), CreateSduiAdapterModule (copy), SignalsModule (copy), SignalsExperimentalModule (copy), HomePage (copy), Parent (copy), Jest (copy), GcProbeModule (copy)
	ItFunction("SHOULD rebuild a shown page once, with no send, when another surface's response changes a literal it shows", function()
		-- upvalues: setup (upval), responseBytes (upval), ExpectFunction (upval), liveLiteral (upval)
		local SetupResult = setup()
		SetupResult.page.load()
		SetupResult.sends[1](responseBytes("title-v1", "Old"))
		ExpectFunction(SetupResult.writes()).toBe(1)
		local ConfigResult = SetupResult.config()
		liveLiteral("OtherSurface", "Old")
		ExpectFunction(SetupResult.writes()).toBe(1)
		liveLiteral("OtherSurface", "New")
		ExpectFunction(SetupResult.writes()).toBe(2)
		ExpectFunction(SetupResult.config()).never.toBe(ConfigResult)
		ExpectFunction(#SetupResult.sends).toBe(1)
		SetupResult.stop()
	end)
	ItFunction("SHOULD rebuild a shown page once, with no send, when a live mapping names another template", function()
		-- upvalues: setup (upval), responseBytes (upval), ExpectFunction (upval), GetSduiTemplateStoreModule (upval), TemplateLocaleModule (upval), ServiceContractsProtoModule (upval), textTemplate (upval)
		local SetupResult = setup()
		SetupResult.page.load()
		SetupResult.sends[1](responseBytes("title-v1", "Old"))
		ExpectFunction(SetupResult.writes()).toBe(1)
		GetSduiTemplateStoreModule().applyLive({
			surfaceKey = "RebuildSurface",
			isCompleteMapping = true,
			locale = TemplateLocaleModule.current(),
			mapping = { Title = "title-v1" }
		})
		ExpectFunction(SetupResult.writes()).toBe(1)
		GetSduiTemplateStoreModule().applyLive({
			surfaceKey = "RebuildSurface",
			isCompleteMapping = true,
			locale = TemplateLocaleModule.current(),
			templates = {
				["title-v2"] = ServiceContractsProtoModule.apppageplatform.shared.ui_component_schema.UiComponentSchema.jsonDecode((textTemplate()))
			},
			mapping = { Title = "title-v2" }
		})
		ExpectFunction(SetupResult.writes()).toBe(2)
		ExpectFunction(#SetupResult.sends).toBe(1)
		SetupResult.stop()
	end)
	ItFunction("SHOULD not rebuild again a page its own response already rebuilt", function()
		-- upvalues: setup (upval), responseBytes (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.page.load()
		SetupResult.sends[1](responseBytes("title-v1", "Old"))
		ExpectFunction(SetupResult.writes()).toBe(1)
		SetupResult.page.refresh({ cause = "pull" })
		SetupResult.sends[2](responseBytes("title-v1", "New"))
		ExpectFunction(SetupResult.writes()).toBe(2)
		ExpectFunction(#SetupResult.sends).toBe(2)
		SetupResult.stop()
	end)
	ItFunction("SHOULD rebuild a second key of the same surface when the first key's response changes a shared literal", function()
		-- upvalues: setup (upval), Frozen (upval), responseBytes (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Second = setup(Frozen, "second", SetupResult)
		SetupResult.page.load()
		Second.page.load()
		SetupResult.sends[1](responseBytes("title-v1", "Old"))
		SetupResult.sends[2](responseBytes("title-v1", "Old"))
		ExpectFunction(SetupResult.writes()).toBe(1)
		ExpectFunction(Second.writes()).toBe(1)
		local ConfigResult = Second.config()
		SetupResult.page.refresh({ cause = "pull" })
		SetupResult.sends[3](responseBytes("title-v1", "New"))
		ExpectFunction(SetupResult.writes()).toBe(2)
		ExpectFunction(Second.writes()).toBe(2)
		ExpectFunction(Second.config()).never.toBe(ConfigResult)
		ExpectFunction(#SetupResult.sends).toBe(3)
		SetupResult.stop()
		Second.stop()
	end)
	ItFunction("SHOULD rebuild, in the write of the next page itself, the trees its new mapping replaced", function()
		-- upvalues: setup (upval), Frozen1 (upval), CreateSduiAdapterModule (upval), SignalsModule (upval), responseBytes (upval), ExpectFunction (upval), SignalsExperimentalModule (upval)
		local SetupResult = setup(Frozen1)
		local SduiAdapterModule = CreateSduiAdapterModule(Frozen1)
		local Request = Frozen1.data.request
		local ApplyResult = nil
		local Count = 0
		local RevisionResult = SduiAdapterModule.rebuild.revision(false)
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: SduiAdapterModule (copy), RevisionResult (ref), ApplyResult (ref), Count (ref)
			local RevisionResult1 = SduiAdapterModule.rebuild.revision(p1)
			
			if RevisionResult1 == RevisionResult then return end
			RevisionResult = RevisionResult1
			local ApplyResult1 = if ApplyResult == nil then nil else SduiAdapterModule.rebuild.apply(ApplyResult)
			
			if ApplyResult1 ~= nil then
				Count += 1
				ApplyResult = ApplyResult1
			end
		end)
		
		local function _(p1)
			local _, Value = next(p1.entries)
			
			return Value.config
		end
		
		ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(responseBytes("title-v1", "Old", "token-2"), Request), nil, nil)
		local _, Value = next(ApplyResult.entries)
		local Config = Value.config
		local ApplyResult1 = SduiAdapterModule.apply(SduiAdapterModule.decode(responseBytes("title-v2", "New"), Request), ApplyResult, SduiAdapterModule.nextPage(ApplyResult, {}))
		local _, Value1 = next(ApplyResult1.entries)
		ExpectFunction(Value1.config).never.toBe(Config)
		ExpectFunction(Count).toBe(0)
		ApplyResult = ApplyResult1
		SignalsExperimentalModule.batch(function()
			-- upvalues: ApplyResult (ref), SduiAdapterModule (copy), responseBytes (upval), Request (copy)
			ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(responseBytes("title-v3", "Newest"), Request), ApplyResult, nil)
		end)
		ExpectFunction(Count).toBe(0)
		Effect()
		SetupResult.stop()
	end)
	
	local function entryBytes(Identifier, K1, Request_id)
		-- upvalues: textTemplate (upval), HomePage (upval)
		return HomePage.HomePageResponse.jsonDecode({
			request_id = Request_id,
			page_entries = {
				{
					page_entry = { roblox_component = "Title", identifier = Identifier },
					input_data = {
						sandbox_content = { entry_map = { alpha = { title = Identifier } } }
					}
				}
			},
			templates = {
				title = { roblox_component = "Title", template = textTemplate() }
			},
			localized_literals = { k1 = K1 }
		}):encode()
	end
	
	ItFunction("SHOULD rebuild an entry a later full response left out, from the response that built it", function()
		-- upvalues: setup (upval), CreateSduiAdapterModule (upval), Frozen (upval), entryBytes (copy), ExpectFunction (upval), liveLiteral (upval)
		local SetupResult = setup()
		local SduiAdapterModule = CreateSduiAdapterModule(Frozen)
		local Request = Frozen.data.request
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(entryBytes("b", "Old"), Request), SduiAdapterModule.apply(SduiAdapterModule.decode(entryBytes("a", "Old"), Request), nil, nil), nil)
		local Config = ApplyResult.entries.RebuildSurface_a.config
		local Config1 = ApplyResult.entries.RebuildSurface_b.config
		ExpectFunction(Config).never.toBeNil()
		liveLiteral("OtherSurface", "New")
		local ApplyResult1 = SduiAdapterModule.rebuild.apply(ApplyResult)
		ExpectFunction(ApplyResult1).never.toBeNil()
		ExpectFunction(ApplyResult1.entries.RebuildSurface_a.config).never.toBe(Config)
		ExpectFunction(ApplyResult1.entries.RebuildSurface_b.config).never.toBe(Config1)
		SetupResult.stop()
	end)
	ItFunction("SHOULD rebuild once per shown entry however many next pages were loaded", function()
		-- upvalues: setup (upval), Frozen1 (upval), CreateSduiAdapterModule (upval), entryBytes (copy), Parent (upval), Jest (upval), liveLiteral (upval), ExpectFunction (upval)
		local SetupResult = setup(Frozen1)
		local SduiAdapterModule = CreateSduiAdapterModule(Frozen1)
		local Request = Frozen1.data.request
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(entryBytes("", "Old", "t2"), Request), nil, nil)
		
		for i = 2, 4 do
			ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(entryBytes("", "Old", `t{i + 1}`), Request), ApplyResult, SduiAdapterModule.nextPage(ApplyResult, {}))
		end
		local ParsePageEntriesFromResponse = Jest.spyOn(require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers(), "parsePageEntriesFromResponse")
		ParsePageEntriesFromResponse.mockClear()
		liveLiteral("OtherSurface", "New")
		ExpectFunction(SduiAdapterModule.rebuild.apply(ApplyResult)).never.toBeNil()
		ExpectFunction(#ParsePageEntriesFromResponse.mock.calls).toBe(1)
		ParsePageEntriesFromResponse.mockRestore()
		SetupResult.stop()
	end)
	
	local function nextPageBytes(Identifier, Request_id)
		-- upvalues: HomePage (upval)
		return HomePage.HomePageResponse.jsonDecode({
			request_id = Request_id,
			page_entries = {
				{
					page_entry = { roblox_component = "Title", identifier = Identifier },
					input_data = {
						sandbox_content = { entry_map = { beta = { title = Identifier } } }
					}
				}
			}
		}):encode()
	end
	
	ItFunction("SHOULD rebuild an entry from the response that built it, not from a next page that built nothing", function()
		-- upvalues: Frozen1 (upval), Frozen (upval), setup (upval), CreateSduiAdapterModule (upval), entryBytes (copy), nextPageBytes (copy), liveLiteral (upval), ExpectFunction (upval)
		local Frozen2 = table.freeze({
			name = "SduiRebuildUncachedPage",
			route = "Home",
			adapter = "sdui",
			data = Frozen1.data,
			sduiPage = table.freeze({
				surfaceKey = "RebuildSurface",
				enableTemplateCache = false,
				proto = Frozen.sduiPage.proto
			})
		})
		local SetupResult = setup(Frozen2)
		local SduiAdapterModule = CreateSduiAdapterModule(Frozen2)
		local Request = Frozen2.data.request
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(entryBytes("", "Old", "t2"), Request), nil, nil)
		local ApplyResult1 = SduiAdapterModule.apply(SduiAdapterModule.decode(nextPageBytes("", "t3"), Request), ApplyResult, SduiAdapterModule.nextPage(ApplyResult, {}))
		local Config = ApplyResult1.entries.RebuildSurface.config
		liveLiteral("OtherSurface", "New")
		local ApplyResult2 = SduiAdapterModule.rebuild.apply(ApplyResult1)
		ExpectFunction(ApplyResult2).never.toBeNil()
		ExpectFunction(ApplyResult2.entries.RebuildSurface.config).never.toBe(Config)
		SetupResult.stop()
	end)
	ItFunction("SHOULD rebuild, in a full response's own write, a kept entry its live data changed", function()
		-- upvalues: setup (upval), CreateSduiAdapterModule (upval), Frozen (upval), entryBytes (copy), SignalsExperimentalModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local SduiAdapterModule = CreateSduiAdapterModule(Frozen)
		local Request = Frozen.data.request
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(entryBytes("a", "Old"), Request), nil, nil)
		local Config = ApplyResult.entries.RebuildSurface_a.config
		local ApplyResult1 = nil
		SignalsExperimentalModule.batch(function()
			-- upvalues: ApplyResult1 (ref), SduiAdapterModule (copy), entryBytes (upval), Request (copy), ApplyResult (copy)
			ApplyResult1 = SduiAdapterModule.apply(SduiAdapterModule.decode(entryBytes("b", "New"), Request), ApplyResult, nil)
		end)
		ExpectFunction(ApplyResult1.entries.RebuildSurface_a.config).never.toBe(Config)
		ExpectFunction(SduiAdapterModule.rebuild.apply(ApplyResult1)).toBeNil()
		SetupResult.stop()
	end)
	ItFunction("SHOULD hold no response once the page data built from it is gone (an identity reset)", function()
		-- upvalues: setup (upval), CreateSduiAdapterModule (upval), Frozen (upval), entryBytes (copy), GcProbeModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local SduiAdapterModule = CreateSduiAdapterModule(Frozen)
		local Request = Frozen.data.request
		local DecodeResult = SduiAdapterModule.decode(entryBytes("a", "Old"), Request)
		local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(entryBytes("b", "Old"), Request), SduiAdapterModule.apply(DecodeResult, nil, nil), nil)
		local WatchResult = GcProbeModule.watch(DecodeResult)
		ExpectFunction(ApplyResult.entries.RebuildSurface_a).never.toBeNil()
		GcProbeModule.collect()
		ExpectFunction(WatchResult.isAlive()).toBe(false)
		ExpectFunction(SduiAdapterModule).never.toBeNil()
		SetupResult.stop()
	end)
end)