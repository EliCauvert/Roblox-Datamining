local Parent = script:FindFirstAncestor("MockListPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Count = 0
JestGlobalsModule.jest.mock(script.Parent.RowFrame, function()
	-- upvalues: Count (ref)
	return function()
		-- upvalues: Count (upval)
		Count += 1
		
		return nil
	end
end)
local CarouselRowModule = require(script.Parent.CarouselRow)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
ItFunction("renders an unchanged row 0 times when its parent re-renders", function()
	-- upvalues: TypedReactModule (copy), CarouselRowModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), Count (ref)
	local Item = {
		key = "row-1",
		kind = "carousel",
		view = { impressions = {}, carousel = {} }
	}
	local v1 = (function()
		-- upvalues: Item (copy)
		return { item = Item, viewModel = {}, resource = {} }
	end)()
	
	local function Parent(_)
		-- upvalues: TypedReactModule (upval), CarouselRowModule (upval), v1 (copy)
		return TypedReactModule.createElement(CarouselRowModule, v1)
	end
	
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(Parent, { tick = 1 }))
	ExpectFunction(Count).toBe(1)
	RenderResult.rerender(TypedReactModule.createElement(Parent, { tick = 2 }))
	ExpectFunction(Count).toBe(1)
end)