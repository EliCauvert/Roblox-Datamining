local SduiTemplatePreview = script:FindFirstAncestor("SduiTemplatePreview")
local Parent = SduiTemplatePreview.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local FoundationModule = require(Parent.Foundation)
local HttpService = game:GetService("HttpService")
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())

local function serveEmpty()
	-- upvalues: CreateTestRobloxAppHostModule (copy), Flags (copy), HttpService (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy)
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ flags = Flags })
	TestRobloxAppHostModule.transport = {
		request = function(p1, Callback: (any) -> ())
			-- upvalues: HttpService (upval)
			Callback({
				ok = true,
				status = 200,
				body = HttpService:JSONEncode(if string.sub(p1.url, 95) == "/templates?pageSize=100" then { templates = {} } else {}),
				headers = {}
			})
			
			return function() end
		end
	}
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
end

local function _()
	-- upvalues: Callback (copy), SduiTemplatePreview (copy)
	return Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
end

local function renderView(ViewModel)
	-- upvalues: SduiTemplatePreview (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Page = TypedReactModule.createElement(require(SduiTemplatePreview.View.React.SduiTemplatePreviewView), { viewModel = ViewModel })
	}))
end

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
local config = {
	template = "Pick a template above, or write its Hub JSON here.",
	input = "Input",
	entries = "Pick a mock API config above, or write page entries here.",
	hydration = "Hydration",
	mappings = "Environment:",
	errors = "No errors."
}
DescribeFunction("SduiTemplatePreviewView", function()
	-- upvalues: ItFunction (copy), serveEmpty (copy), Callback (copy), SduiTemplatePreview (copy), renderView (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), config (copy)
	ItFunction("SHOULD render the canvas size bar and the template mode's tabs", function()
		-- upvalues: serveEmpty (upval), Callback (upval), SduiTemplatePreview (upval), renderView (upval), ExpectFunction (upval)
		serveEmpty()
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		local RenderViewResult = renderView(ViewModel)
		ExpectFunction(RenderViewResult.queryByText("Canvas size (px, blank fills)")).never.toBeNil()
		ExpectFunction(#RenderViewResult.queryAllByText("Template")).toBe(2)
		ExpectFunction(RenderViewResult.queryByText("Input")).never.toBeNil()
		ExpectFunction(RenderViewResult.queryByText("Errors (0)")).never.toBeNil()
		ExpectFunction(RenderViewResult.queryByText("Page entries")).toBeNil()
	end)
	ItFunction("SHOULD show the pane of each tab in template mode", function()
		-- upvalues: serveEmpty (upval), Callback (upval), SduiTemplatePreview (upval), renderView (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), config (upval)
		serveEmpty()
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		local RenderViewResult = renderView(ViewModel)
		
		for _, value in { "template", "hydration", "mappings", "errors" } do
			ReactTestingLibraryModule.act(function()
				-- upvalues: ViewModel (copy), value (copy)
				ViewModel.onPaneSelected(value)
			end)
			ExpectFunction(#RenderViewResult.queryAllByText(config[value], { exact = false })).toBeGreaterThan(0)
		end
		ReactTestingLibraryModule.act(function()
			-- upvalues: ViewModel (copy)
			ViewModel.onPaneSelected("input")
		end)
		ExpectFunction(ViewModel.pane(false)).toBe("input")
	end)
	ItFunction("SHOULD show the Page entries pane in mock mode", function()
		-- upvalues: serveEmpty (upval), Callback (upval), SduiTemplatePreview (upval), renderView (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		serveEmpty()
		local ViewModel = Callback(require(SduiTemplatePreview.SduiTemplatePreviewPage)).viewModel
		task.wait()
		local RenderViewResult = renderView(ViewModel)
		ReactTestingLibraryModule.act(function()
			-- upvalues: ViewModel (copy)
			ViewModel.onModeSelected("mock")
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: ViewModel (copy)
			ViewModel.onPaneSelected("entries")
		end)
		ExpectFunction(#RenderViewResult.queryAllByText("Page entries")).toBe(1)
		ExpectFunction(#RenderViewResult.queryAllByText("Pick a mock API config above, or write page entries here.", { exact = false })).toBeGreaterThan(0)
	end)
end)