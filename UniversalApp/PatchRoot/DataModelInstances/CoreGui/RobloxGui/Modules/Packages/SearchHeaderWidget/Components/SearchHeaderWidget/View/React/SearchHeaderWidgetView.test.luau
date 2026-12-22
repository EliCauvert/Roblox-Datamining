local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local SearchHeaderWidgetSampleModule = require(Parent.Dev.SearchHeaderWidgetDev.SearchHeaderWidgetSample)
local SearchHeaderWidgetModule = require(Components.SearchHeaderWidget)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(p1)
	-- upvalues: SearchHeaderWidgetSampleModule (copy), ConstantGetterModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SearchHeaderWidgetModule (copy)
	local SearchHeaderWidgetSampleModuleResult = SearchHeaderWidgetSampleModule()
	SearchHeaderWidgetSampleModuleResult.isWide = ConstantGetterModule(p1)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		View = TypedReactModule.createElement(SearchHeaderWidgetModule.react(), { viewModel = SearchHeaderWidgetSampleModuleResult })
	}))
end

ItFunction("draws the search input when wide and the icon button otherwise", function()
	-- upvalues: render (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	local RenderResult = render(true)
	ExpectFunction(RenderResult.queryByTestId("--topbar-search-input--input--textbox")).never.toBeNil()
	ExpectFunction(RenderResult.queryByTestId("--topbar-button-search")).toBeNil()
	ReactTestingLibraryModule.cleanup()
	local RenderResult1 = render(false)
	ExpectFunction(RenderResult1.queryByTestId("--topbar-button-search")).never.toBeNil()
	ExpectFunction(RenderResult1.queryByTestId("--topbar-search-input--input--textbox")).toBeNil()
end)