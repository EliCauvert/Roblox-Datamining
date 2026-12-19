local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TileViewModule = require(script.Parent.TileView)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function noop() end

local function render(Content, p1)
	-- upvalues: Callback (copy), TypedFoundationHooksReactModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), TileViewModule (copy), noop (copy)
	Callback()
	local UseTokensResult = nil
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Probe = TypedReactModule.createElement(function()
			-- upvalues: TypedFoundationHooksReactModule (upval), UseTokensResult (ref)
			UseTokensResult = TypedFoundationHooksReactModule.useTokens()
			
			return nil
		end),
		Tile = TypedReactModule.createElement(TileViewModule, {
			tile = {
				insetImage = nil,
				isHovered = false,
				isBottomButtonHovered = false,
				textSizeOffset = 0,
				content = Content,
				shouldShowHoverState = p1 ~= nil,
				rootRef = noop,
				onMouseEnter = noop,
				onMouseLeave = noop,
				onSelectionGained = noop,
				onSelectionLost = noop,
				onGuiStateChanged = noop,
				onActivated = noop,
				onBottomButtonMouseEnter = noop,
				onBottomButtonMouseLeave = noop,
				onGuiObjectChanged = noop
			},
			renderHoverState = if p1 then p1.renderHoverState else nil
		})
	})), UseTokensResult
end

DescribeFunction("TileView background", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy)
	ItFunction("fills a contained tile with no backgroundStyle with Shift_200", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult, RenderResult2 = render({ isContained = true, testId = "ContainedTile" })
		local ContainedTileByTestId = RenderResult.getByTestId("ContainedTile")
		ExpectFunction(ContainedTileByTestId.BackgroundColor3).toBe(RenderResult2.Color.Shift.Shift_200.Color3)
		ExpectFunction(ContainedTileByTestId.BackgroundTransparency).toBeCloseTo(RenderResult2.Color.Shift.Shift_200.Transparency, 5)
	end)
	ItFunction("draws a hovered legacy tile with no backgroundStyle opaque, in the colour its hover overflow is drawn in", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local v1 = nil
		local RenderResult, RenderResult2 = render({ isContained = false, testId = "HoveredTile" }, {
			renderHoverState = function(_, p1, _)
				-- upvalues: v1 (ref)
				v1 = p1
				
				return nil
			end
		})
		local HoveredTileByTestId = RenderResult.getByTestId("HoveredTile")
		ExpectFunction(HoveredTileByTestId.BackgroundColor3).toBe(v1)
		ExpectFunction(HoveredTileByTestId.BackgroundColor3).toBe(RenderResult2.Color.Surface.Surface_100.Color3)
		ExpectFunction(HoveredTileByTestId.BackgroundTransparency).toBe(RenderResult2.Color.Surface.Surface_100.Transparency)
	end)
	ItFunction("keeps Surface_100 on a contained tile showing its legacy hover state", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local v1 = nil
		local RenderResult, RenderResult2 = render({ isContained = true, testId = "ContainedHovered" }, {
			renderHoverState = function(_, p1, _)
				-- upvalues: v1 (ref)
				v1 = p1
				
				return nil
			end
		})
		local ContainedHoveredByTestId = RenderResult.getByTestId("ContainedHovered")
		ExpectFunction(ContainedHoveredByTestId.BackgroundColor3).toBe(v1)
		ExpectFunction(ContainedHoveredByTestId.BackgroundColor3).toBe(RenderResult2.Color.Surface.Surface_100.Color3)
		ExpectFunction(ContainedHoveredByTestId.BackgroundTransparency).toBe(RenderResult2.Color.Surface.Surface_100.Transparency)
	end)
end)