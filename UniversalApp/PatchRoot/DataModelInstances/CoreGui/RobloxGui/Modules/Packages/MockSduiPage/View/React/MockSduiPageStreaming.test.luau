local MockSduiPage = script:FindFirstAncestor("MockSduiPage")
local Parent = MockSduiPage.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local EncodeStreamFrameModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.encodeStreamFrame)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)

local function _()
	-- upvalues: InstallAppSduiModule (copy)
	return InstallAppSduiModule()
end

local CreateSduiEntryViewModelModule = require(Parent.SduiPage.createSduiEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local HttpService = game:GetService("HttpService")
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule = require(Parent.RobloxAppHost.pageFixtures)
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiPageLazyModule = require(Parent.SduiPage.View.React.SduiPageLazy)
local MockSduiPageDefinitionModule = require(MockSduiPage.Generated.MockSduiPageDefinition)
local Page = {
	viewModel = require(MockSduiPage.MockSduiPageViewModel),
	data = require(MockSduiPage.MockSduiPagePageExtensions)
}
local HomePageResponse = require(Parent.ServiceContractsProto).apppageplatform.home.home_page.HomePageResponse
local Path = MockSduiPageDefinitionModule.data.request.path
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), Jest (copy)
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function streamedDefinition()
	-- upvalues: MockSduiPageDefinitionModule (copy)
	local Copy = table.clone(MockSduiPageDefinitionModule.sduiPage)
	Copy.allowNoConfigsBuilt = true
	local Copy1 = table.clone(MockSduiPageDefinitionModule.data.request)
	Copy1.responseEncoding = nil
	Copy1.isStreaming = true
	
	return table.freeze({
		name = "MockSduiPageStreaming",
		route = MockSduiPageDefinitionModule.route,
		adapter = MockSduiPageDefinitionModule.adapter,
		title = MockSduiPageDefinitionModule.title,
		data = { request = Copy1 },
		sduiPage = Copy
	})
end

DescribeFunction("MockSduiPage streaming", function()
	-- upvalues: ItFunction (copy), HomePageResponse (copy), HttpService (copy), PageFixturesModule (copy), Parent (copy), Path (copy), EncodeStreamFrameModule (copy), CreateTestRobloxAppHostModule (copy), Flags (copy), Jest (copy), SetRuntimeHostFunction (copy), InstallAppSduiModule (copy), streamedDefinition (copy), Callback (copy), CreateSduiEntryViewModelModule (copy), TestFieldReadersModule (copy), Page (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiPageLazyModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD stream the response in chunks and render the template once the stream finalizes", function()
		-- upvalues: HomePageResponse (upval), HttpService (upval), PageFixturesModule (upval), Parent (upval), Path (upval), EncodeStreamFrameModule (upval), CreateTestRobloxAppHostModule (upval), Flags (upval), Jest (upval), SetRuntimeHostFunction (upval), InstallAppSduiModule (upval), streamedDefinition (upval), Callback (upval), CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiPageLazyModule (upval), ExpectFunction (upval)
		local Text = EncodeStreamFrameModule(buffer.tostring(HomePageResponse.jsonDecode(HttpService:JSONDecode(PageFixturesModule(require(Parent.DevPages.DevPages))[Path].body)):encode())) .. EncodeStreamFrameModule(buffer.tostring(HomePageResponse.jsonDecode({ localized_literals = { ["Streaming.Only"] = "frame" } }):encode()))
		local EndIndex = #Text // 2
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			flags = Flags,
			fixtures = { [Path] = { status = 200, body = Text } },
			fixtureChunks = {
				[Path] = {
					string.sub(Text, 1, EndIndex),
					(string.sub(Text, EndIndex + 1))
				}
			}
		})
		local Request = Jest.spyOn(TestRobloxAppHostModule.transport, "request")
		SetRuntimeHostFunction(TestRobloxAppHostModule)
		require(Parent.AppSdui.View.React.registerAppSdui)()
		local _ = InstallAppSduiModule()
		local StreamedDefinitionResult = streamedDefinition()
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
				Page = Callback({
					createEntryViewModel = function(Entry, ShellContext)
						-- upvalues: CreateSduiEntryViewModelModule (upval), TestFieldReadersModule (upval), StreamedDefinitionResult (copy), Page (upval)
						return CreateSduiEntryViewModelModule({
							fieldReaders = TestFieldReadersModule,
							definition = StreamedDefinitionResult,
							page = Page,
							entry = Entry,
							shellContext = ShellContext
						})
					end
				}).element(SduiPageLazyModule, { definition = StreamedDefinitionResult, page = Page })
			})
		}))
		ExpectFunction(#Request.mock.calls).toBe(1)
		ExpectFunction((typeof(Request.mock.calls[1][1].onMessage))).toBe("function")
		ExpectFunction(RenderResult.queryByText("No greeting yet")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Set greeting")).never.toBeNil()
	end)
end)