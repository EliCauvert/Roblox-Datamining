local MockSduiPage = script:FindFirstAncestor("MockSduiPage")
local Parent = MockSduiPage.Parent
local Route = require(MockSduiPage.Generated.MockSduiPageDefinition).route
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local ItemActionTelemetryModule = require(Parent.ServerConfiguredEvents.Generated.ItemActionTelemetry)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local HttpService = game:GetService("HttpService")
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local SduiRegistrationModule = require(Parent.SduiBuilder.SduiRegistration)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local ReactResult = require(MockSduiPage.MockSduiPage).react()
local Tbl = require(Parent.RobloxAppHost.pageFixtures)(require(Parent.DevPages.DevPages))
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

local function renderPage(Fixtures, Callback1: () -> ())
	-- upvalues: CreateTestRobloxAppHostModule (copy), Flags (copy), Jest (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), MockSduiPage (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ flags = Flags, fixtures = Fixtures })
	local Request = Jest.spyOn(TestRobloxAppHostModule.transport, "request")
	local LogEvent = Jest.spyOn(TestRobloxAppHostModule.analytics, "logEvent")
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	
	if Callback1 then
		Callback1()
	end
	local CallbackResult = Callback(require(MockSduiPage.MockSduiPage))
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, { Page = CallbackResult.element(ReactResult) })
	})), Request, LogEvent, CallbackResult
end

DescribeFunction("MockSduiPage", function()
	-- upvalues: ItFunction (copy), renderPage (copy), Tbl (copy), ExpectFunction (copy), Callback1 (copy), ItemActionTelemetryModule (copy), Route (copy), HttpService (copy), SduiRegistrationModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), TypedReactModule (copy), FoundationModule (copy), Jest (copy), GetSduiLoggerFunction (copy), ReactTestingLibraryModule (copy), ServiceContractsProtoModule (copy), SduiErrorsModule (copy)
	ItFunction("SHOULD render the template, update the page scope on press and report the action", function()
		-- upvalues: renderPage (upval), Tbl (upval), ExpectFunction (upval), Callback1 (upval), ItemActionTelemetryModule (upval), Route (upval)
		local RenderPageResult, _, RenderPageResult3 = renderPage(Tbl)
		ExpectFunction(RenderPageResult.queryByText("No greeting yet")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("Set greeting")).never.toBeNil()
		Callback1(RenderPageResult.getByText("Set greeting"))
		ExpectFunction(RenderPageResult.queryByText("Hello from the page scope")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("No greeting yet")).toBeNil()
		local List = {}
		
		for _, call in RenderPageResult3.mock.calls do
			if call[1].eventName == ItemActionTelemetryModule.eventNames.itemAction then
				table.insert(List, call[2])
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].eventContext).toBe(Route)
		ExpectFunction(List[1].customFields.actionType).toBe("SetPageScopeField")
		ExpectFunction(List[1].customFields.itemId).toBe("mock-sdui-page-greeting-button")
	end)
	ItFunction("SHOULD render a localSchema type the server sends as experimental_type", function()
		-- upvalues: HttpService (upval), Tbl (upval), renderPage (upval), SduiRegistrationModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		local Data = HttpService:JSONDecode(Tbl["/mock-sdui-page/v1/page"].body)
		table.insert(Data.templates["mock-sdui-page-root-1"].template.view.props.children.itemList.items, {
			inlineComponent = {
				experimentalComponent = {
					experimentalType = "MockLocalWidget",
					shared = { componentType = "UI_COMPONENT_TYPE_EXPERIMENTAL" },
					props = {
						titleText = {
							value = { stringProp = { literal = "Hello from a local type" } }
						}
					}
				}
			}
		})
		local RenderPageResult = renderPage({
			["/mock-sdui-page/v1/page"] = { status = 200, body = HttpService:JSONEncode(Data) }
		}, function()
			-- upvalues: SduiRegistrationModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), TypedReactModule (upval), FoundationModule (upval)
			SduiRegistrationModule.installLocalTypes({ components = { "MockLocalWidget" } })
			GetSduiNodeDefinitionsModule().register("MockLocalWidget", function()
				return {}
			end)
			GetSduiComponentViewsModule().register("MockLocalWidget", function()
				-- upvalues: TypedReactModule (upval), FoundationModule (upval)
				return {
					component = function(p1)
						-- upvalues: TypedReactModule (upval), FoundationModule (upval)
						return TypedReactModule.createElement(FoundationModule.Text, {
							tag = "auto-xy text-body-large content-default",
							Text = p1.titleText
						})
					end
				}
			end)
		end)
		ExpectFunction(RenderPageResult.queryByText("Hello from a local type")).never.toBeNil()
		ExpectFunction(RenderPageResult.queryByText("Set greeting")).never.toBeNil()
	end)
	ItFunction("SHOULD render from the cached template when a response omits it", function()
		-- upvalues: Tbl (upval), renderPage (upval), HttpService (upval), Jest (upval), GetSduiLoggerFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), ServiceContractsProtoModule (upval), SduiErrorsModule (upval)
		local Copy = table.clone(Tbl)
		local RenderPageResult, RenderPageResult2, _, RenderPageResult4 = renderPage(Copy)
		local Data = HttpService:JSONDecode(Tbl["/mock-sdui-page/v1/page"].body)
		Data.templates = nil
		Copy["/mock-sdui-page/v1/page"] = { status = 200, body = HttpService:JSONEncode(Data) }
		local ReportError = Jest.spyOn(GetSduiLoggerFunction(), "reportError")
		ReactTestingLibraryModule.act(function()
			-- upvalues: RenderPageResult4 (copy)
			RenderPageResult4.viewModel.sdui(false).resource.refresh({ cause = "pull" })
		end)
		ExpectFunction(RenderPageResult.queryByText("Set greeting")).never.toBeNil()
		ExpectFunction(#RenderPageResult2.mock.calls).toBe(2)
		local Body = RenderPageResult2.mock.calls[2][1].body
		ExpectFunction(ServiceContractsProtoModule.apppageplatform.home.home_page.HomePageRequest.decode(if typeof(Body) == "string" then buffer.fromstring(Body) else Body).cached_roblox_component_to_template_id).toEqual({ MockSduiPageRoot = "mock-sdui-page-root-1" })
		
		for _, call in ReportError.mock.calls do
			ExpectFunction(call[1]).never.toBe(SduiErrorsModule.SduiErrorType.MissingCachedTemplate)
		end
	end)
end)