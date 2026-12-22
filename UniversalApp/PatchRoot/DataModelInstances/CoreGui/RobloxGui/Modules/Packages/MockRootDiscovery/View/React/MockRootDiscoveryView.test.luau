local Parent = script:FindFirstAncestor("MockRootDiscovery").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local MockRootDiscoveryViewModule = require(script.Parent.MockRootDiscoveryView)
local MakeMockRootDiscoveryViewModelModule = require(script.Parent.makeMockRootDiscoveryViewModel)
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function render(ViewModel)
	-- upvalues: Callback1 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), MockRootDiscoveryViewModule (copy)
	Callback1(nil)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		View = TypedReactModule.createElement(MockRootDiscoveryViewModule, { viewModel = ViewModel })
	}))
end

DescribeFunction("MockRootDiscoveryView", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), MakeMockRootDiscoveryViewModelModule (copy), ConstantGetterModule (copy), render (copy), ExpectFunction (copy), Callback (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("shows the greeting message", function()
		-- upvalues: MakeMockRootDiscoveryViewModelModule (upval), ConstantGetterModule (upval), render (upval), ExpectFunction (upval)
		local MockRootDiscoveryViewModelModule = MakeMockRootDiscoveryViewModelModule()
		MockRootDiscoveryViewModelModule.message = ConstantGetterModule("Hi from the server")
		ExpectFunction(render(MockRootDiscoveryViewModelModule).getByText("Hi from the server")).toBeDefined()
	end)
	ItFunction("shows its blurb and a button per link, and opens the link a button names", function()
		-- upvalues: MakeMockRootDiscoveryViewModelModule (upval), ConstantGetterModule (upval), render (upval), ExpectFunction (upval), Callback (upval)
		local List = {}
		local MockRootDiscoveryViewModelModule = MakeMockRootDiscoveryViewModelModule()
		MockRootDiscoveryViewModelModule.links = ConstantGetterModule({ { name = "MockPageDiscovery", label = "Page Discovery" } })
		
		function MockRootDiscoveryViewModelModule.onOpen(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end
		
		local RenderResult = render(MockRootDiscoveryViewModelModule)
		ExpectFunction(RenderResult.getByTestId("MockRootDiscoveryBlurb")).toBeDefined()
		Callback(RenderResult.getByText("Page Discovery"))
		ExpectFunction(List).toEqual({ "MockPageDiscovery" })
	end)
	ItFunction("shows no message before the greeting loads", function()
		-- upvalues: MakeMockRootDiscoveryViewModelModule (upval), ConstantGetterModule (upval), render (upval), ExpectFunction (upval)
		local MockRootDiscoveryViewModelModule = MakeMockRootDiscoveryViewModelModule()
		MockRootDiscoveryViewModelModule.message = ConstantGetterModule(nil)
		ExpectFunction(render(MockRootDiscoveryViewModelModule).queryByText("Hello there")).toBeNil()
	end)
end)