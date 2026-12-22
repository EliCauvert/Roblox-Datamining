local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local YOffset = 600
Jest.mock(Parent.SduiRenderer.View.React.SduiNode, function()
	-- upvalues: Jest (copy), Parent (copy), YOffset (ref)
	local RequireActualResult = Jest.requireActual(Parent.TypedReact.TypedReact)
	
	return function()
		-- upvalues: RequireActualResult (copy), YOffset (upval)
		return RequireActualResult.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, YOffset),
			BackgroundTransparency = 1,
			[RequireActualResult.Tag] = "rows"
		})
	end
end)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local SearchAutocompleteViewModule = require(script.Parent.SearchAutocompleteView)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function mount(p1, p2)
	-- upvalues: YOffset (ref), ConstantGetterModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SearchAutocompleteViewModule (copy), WaitForLayoutModule (copy)
	YOffset = p1
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(300, 900)
		}, {
			List = TypedReactModule.createElement(SearchAutocompleteViewModule, {
				viewModel = {
					node = ConstantGetterModule({}),
					maxHeight = ConstantGetterModule(p2)
				}
			})
		})
	}))
	local SearchAutocompleteByTestId = RenderResult.getByTestId("search-autocomplete")
	WaitForLayoutModule(SearchAutocompleteByTestId:FindFirstAncestorOfClass("ScreenGui") or SearchAutocompleteByTestId.Parent)
	
	return RenderResult, SearchAutocompleteByTestId
end

DescribeFunction("SearchAutocompleteView", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), mount (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD stop the list at maxHeight when the rows are taller", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local _, MountResult2 = mount(600, 200)
		ExpectFunction(MountResult2.AbsoluteSize.Y).toBe(200)
		ExpectFunction(MountResult2.Parent.AbsoluteSize.Y).toBe(200)
	end)
	ItFunction("SHOULD leave the list as tall as its rows when they fit under maxHeight", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local _, MountResult2 = mount(120, 200)
		ExpectFunction(MountResult2.AbsoluteSize.Y > 0).toBe(true)
		ExpectFunction(MountResult2.AbsoluteSize.Y <= 130).toBe(true)
		ExpectFunction(MountResult2.Parent.AbsoluteSize.Y <= 130).toBe(true)
	end)
	ItFunction("SHOULD leave the list as tall as its rows when the page passes no maxHeight", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local _, MountResult2 = mount(600, nil)
		ExpectFunction(MountResult2.AbsoluteSize.Y >= 600).toBe(true)
		ExpectFunction(MountResult2.AbsoluteSize.Y <= 630).toBe(true)
	end)
	ItFunction("SHOULD make the inner scroller non-selectable so focus lands on a row", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local _, MountResult2 = mount(600, 200)
		ExpectFunction(MountResult2:FindFirstChild("ScrollingFrame").Selectable).toBe(false)
	end)
end)