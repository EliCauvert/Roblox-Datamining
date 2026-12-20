local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
JestGlobalsModule.jest.mock(Parent.PageRuntime.shouldShowScrollbar, function()
	return function(): boolean
		return true
	end
end)
local FoundationModule = require(Parent.Foundation)
local PageScrollerModule = require(Parent.PageRuntime.View.React.PageScroller)
local PageScrollStoreModule = require(Parent.PageRuntime.PageScrollStore)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local ExpectFunction = JestGlobalsModule.expect

local function renderScroller(ScrollBarThickness)
	-- upvalues: v1 (copy), PageScrollStoreModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageScrollerModule (copy)
	v1.install()
	local PageScrollStoreModuleResult = PageScrollStoreModule()
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Scroller = TypedReactModule.createElement(PageScrollerModule, {
			topPadding = 0,
			bottomPadding = 0,
			scrollStore = PageScrollStoreModuleResult,
			geometry = {
				padding = nil,
				sizeConstraint = nil,
				AnchorPoint = Vector2.zero,
				Position = UDim2.new()
			},
			scrollBarThickness = ScrollBarThickness
		})
	}))
	
	return (PageScrollStoreModuleResult.getScrollingFrame(false))
end

DescribeFunction("PageScroller scrollBarThickness", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), renderScroller (copy)
	ItFunction("draws the platform-derived thickness when none is given", function()
		-- upvalues: ExpectFunction (upval), renderScroller (upval)
		ExpectFunction(renderScroller(nil).ScrollBarThickness).toBe(4)
	end)
	ItFunction("forwards a given thickness (0 hides the bar)", function()
		-- upvalues: ExpectFunction (upval), renderScroller (upval)
		ExpectFunction(renderScroller(0).ScrollBarThickness).toBe(0)
	end)
end)