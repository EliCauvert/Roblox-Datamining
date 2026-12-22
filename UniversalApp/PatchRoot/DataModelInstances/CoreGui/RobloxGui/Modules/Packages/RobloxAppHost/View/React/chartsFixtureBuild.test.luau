local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)

local function _()
	-- upvalues: InstallAppSduiModule (copy)
	return InstallAppSduiModule()
end

local FoundationModule = require(Parent.Foundation)
local EncodeProtoFixtureModule = require(Parent.RobloxAppHost.encodeProtoFixture)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsModule = require(Parent.Signals)
local List = {
	"Badge", "FocusNavActions", "SectionHeader", "SlotOverlay", "VerticalFeed",
	"Link", "OpenTooltip", "RefreshFromApi"
}
local list = {
	"FilterPillsCarousel",
	"PlaceholderWrapper",
	"SongTile",
	"CustomAnalyticsEvent",
	"filterImpressions"
}
local list1 = { "ApplyChartsFilter" }
local list2 = {
	"OpenChartsSortDetail",
	"RefreshChartsSortDetail",
	"GameSortDropDown",
	"OptionSelectorCollection"
}
local Frozen = table.freeze({
	name = "Charts",
	route = "Games",
	layout = { content = "scroll", composition = "none" },
	sduiPage = {
		surfaceKey = "Charts",
		proto = {
			package = "apppageplatform.charts.charts_page",
			response = "GetChartsPageResponse"
		}
	},
	data = {
		request = {
			name = "GetChartsPage",
			method = "POST",
			base = "apis",
			path = "/charts-api/v1/charts-page",
			bodyField = "message",
			encoding = "protobuf"
		}
	}
})
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)

local _ = function(p1)
	-- upvalues: Callback (copy), Flags (copy)
	return Callback(p1, { flags = Flags })
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function captureReports()
	-- upvalues: Jest (copy), GetSduiLoggerFunction (copy)
	local List = {}
	
	local function record(ErrorType, p1)
		-- upvalues: List (copy)
		table.insert(List, {
			errorType = ErrorType,
			payload = if type(p1) == "table" then p1 else {}
		})
	end
	
	Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(record)
	
	return List, record
end

local function unknownTypeOf(p1)
	-- upvalues: SduiErrorsModule (copy)
	if p1.errorType == SduiErrorsModule.SduiErrorType.NoComponentRegistered then
		return p1.payload.componentType
	else
		local Message: string = p1.payload.message
		
		return if type(Message) == "string" then string.match(Message, "Could not find action for actionType: ([%w_]+)") or string.match(Message, "Could not map actionType: ([%w_]+)") else nil
	end
end

DescribeFunction("Charts response fixture", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), Parent (copy), captureReports (copy), InstallAppSduiModule (copy), CreateSduiAdapterModule (copy), Frozen (copy), EncodeProtoFixtureModule (copy), ExpectFunction (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), TypedReactModule (copy), SduiNodeModule (copy), CreatePageFunction (copy), JsonAdapterModule (copy), InstallFunction (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), PageFrameModule (copy), List (copy), unknownTypeOf (copy), list (copy), list1 (copy), list2 (copy)
	ItFunction("SHOULD build and render with no unknown-type diagnostic for cp4's and cp5's types", function()
		-- upvalues: Callback (upval), Flags (upval), Parent (upval), captureReports (upval), InstallAppSduiModule (upval), CreateSduiAdapterModule (upval), Frozen (upval), EncodeProtoFixtureModule (upval), ExpectFunction (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), TypedReactModule (upval), SduiNodeModule (upval), CreatePageFunction (upval), JsonAdapterModule (upval), InstallFunction (upval), Callback1 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), PageFrameModule (upval), List (upval), unknownTypeOf (upval), list (upval), list1 (upval), list2 (upval)
		local _ = Callback({ viewport = Vector2.new(1200, 800) }, { flags = Flags })
		require(Parent.AppSdui.View.React.registerAppSdui)()
		local CaptureReportsResult, CaptureReportsResult2 = captureReports()
		local ChartsDevFixturesModule = require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures)
		local _ = InstallAppSduiModule()
		local SduiAdapterModule = CreateSduiAdapterModule(Frozen, nil)
		local List1 = {}
		
		for _, entry in SduiAdapterModule.apply(SduiAdapterModule.decode(buffer.fromstring((EncodeProtoFixtureModule(Frozen.sduiPage.proto, ChartsDevFixturesModule.response))), Frozen.data.request), nil).entries do
			if entry.config ~= nil then
				table.insert(List1, entry.config)
			end
		end
		ExpectFunction(#List1 > 0).toBe(true)
		local SduiContext = {
			appPage = "Charts",
			dataUpdatedTimestamp = 0,
			dependencies = {
				logger = {
					reportError = CaptureReportsResult2,
					reportCounter = function() end
				}
			}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		
		local function Body()
			-- upvalues: List1 (copy), ChildNodeFunction (upval), ViewModelParentModule (copy), SignalsModule (upval), SduiContext (copy), TypedReactModule (upval), SduiNodeModule (upval)
			local Elements = {}
			
			for i, Config in List1 do
				Elements[`Entry{i}`] = TypedReactModule.createElement(SduiNodeModule, {
					node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
						config = Config,
						sduiContext = SduiContext,
						debugName = `Entry{i}`
					})))(false)
				})
			end
			return TypedReactModule.createElement(TypedReactModule.Fragment, nil, Elements)
		end
		
		local Page = CreatePageFunction({
			definition = table.freeze({ name = "ChartsFixture", layout = Frozen.layout }),
			adapter = JsonAdapterModule
		})
		InstallFunction()
		local CallbackResult = Callback1({
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy)
				return CreateEntryViewModelModule({
					fieldReaders = TestFieldReadersModule,
					entry = Entry,
					shellContext = ShellContext,
					resource = Page,
					create = function()
						return {}
					end
				})
			end
		})
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Host = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(1200, 800) }, {
				Page = TypedReactModule.createElement(PageFrameModule, {
					fieldReaders = TestFieldReadersModule,
					entry = CallbackResult.entry,
					resource = Page,
					body = Body,
					viewModel = CallbackResult.viewModel
				})
			})
		}))
		ExpectFunction(table.find(List, List1[1].componentType)).never.toBeNil()
		local t = {}
		
		for _, value in CaptureReportsResult do
			local UnknownTypeOfResult = unknownTypeOf(value)
			
			if UnknownTypeOfResult ~= nil then
				t[UnknownTypeOfResult] = true
			end
		end
		for _, value1 in List do
			ExpectFunction(t[value1]).toBeNil()
		end
		for _, value2 in list do
			ExpectFunction(t[value2]).toBeNil()
		end
		for _, value3 in list1 do
			ExpectFunction(t[value3]).toBeNil()
		end
		for _, value4 in list2 do
			ExpectFunction(t[value4]).toBeNil()
		end
		ExpectFunction(t).toEqual({})
		ViewModelParentModule2()
	end)
end)