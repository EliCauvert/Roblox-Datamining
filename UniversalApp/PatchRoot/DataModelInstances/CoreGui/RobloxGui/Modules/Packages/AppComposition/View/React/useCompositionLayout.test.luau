local Parent = script:FindFirstAncestor("AppComposition").Parent
local UseCompositionLayoutModule = require(Parent.AppComposition.View.React.useCompositionLayout)
local UseContentRegionGeometryModule = require(Parent.AppComposition.View.React.useContentRegionGeometry)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local RenderFunction = ReactTestingLibraryModule.render
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function withFoundation(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, p1)
end

DescribeFunction("useCompositionLayout", function()
	-- upvalues: ItFunction (copy), Callback (copy), UseCompositionLayoutModule (copy), TypedReactModule (copy), RenderFunction (copy), withFoundation (copy), ExpectFunction (copy), ActFunction (copy)
	ItFunction("re-renders with the new layout when the viewport crosses a breakpoint", function()
		-- upvalues: Callback (upval), UseCompositionLayoutModule (upval), TypedReactModule (upval), RenderFunction (upval), withFoundation (upval), ExpectFunction (upval), ActFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(500, 800) })
		local RenderResult = RenderFunction(withFoundation({
			Columns = TypedReactModule.createElement(function()
				-- upvalues: UseCompositionLayoutModule (upval), TypedReactModule (upval)
				return TypedReactModule.createElement("TextLabel", { Text = `columns {UseCompositionLayoutModule().columns}` })
			end)
		}))
		ExpectFunction(RenderResult.getByText("columns 6")).toBeDefined()
		ActFunction(function()
			-- upvalues: CallbackResult2 (copy)
			CallbackResult2.setViewportSize(Vector2.new(1300, 800))
		end)
		ExpectFunction(RenderResult.getByText("columns 12")).toBeDefined()
	end)
end)
DescribeFunction("useContentRegionGeometry", function()
	-- upvalues: Callback (copy), UseContentRegionGeometryModule (copy), TypedReactModule (copy), FoundationModule (copy), RenderFunction (copy), withFoundation (copy), ItFunction (copy), ExpectFunction (copy)
	local function renderRegion(p1, Vector)
		-- upvalues: Callback (upval), UseContentRegionGeometryModule (upval), TypedReactModule (upval), FoundationModule (upval), RenderFunction (upval), withFoundation (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector })
		local Count = 0
		
		return RenderFunction(withFoundation({
			Region = TypedReactModule.createElement(function()
				-- upvalues: Count (ref), UseContentRegionGeometryModule (upval), p1 (copy), TypedReactModule (upval), FoundationModule (upval)
				Count += 1
				local Copy = table.clone((UseContentRegionGeometryModule(p1)))
				Copy.testId = "Region"
				
				return TypedReactModule.createElement(FoundationModule.View, Copy)
			end)
		})), function()
			-- upvalues: Count (ref)
			return Count
		end, CallbackResult2
	end
	
	ItFunction("applies the margin and Discovery max width as bindings, without re-rendering", function()
		-- upvalues: renderRegion (copy), ExpectFunction (upval)
		local Discovery, Discovery2, Discovery3 = renderRegion("discovery", Vector2.new(500, 800))
		local RegionByTestId = Discovery.getByTestId("Region")
		local RegionPaddingByTestId = Discovery.getByTestId("Region--padding")
		local RegionSizeConstraintByTestId = Discovery.getByTestId("Region--size-constraint")
		ExpectFunction(RegionByTestId.AnchorPoint).toEqual(Vector2.new(0.5, 0))
		ExpectFunction(RegionByTestId.Position).toEqual(UDim2.fromScale(0.5, 0))
		local Offset: number = RegionPaddingByTestId.PaddingLeft.Offset
		ExpectFunction(RegionPaddingByTestId.PaddingRight.Offset).toBe(Offset)
		ExpectFunction(RegionSizeConstraintByTestId.MaxSize.X).toBe(1920 + 2 * Offset)
		local DiscoveryResult = Discovery2()
		Discovery3.setViewportSize(Vector2.new(2000, 800))
		local Offset1: number = RegionPaddingByTestId.PaddingLeft.Offset
		ExpectFunction(Offset1).never.toBe(Offset)
		ExpectFunction(RegionSizeConstraintByTestId.MaxSize.X).toBe(1920 + 2 * Offset1)
		ExpectFunction(Discovery2()).toBe(DiscoveryResult)
	end)
	ItFunction("uses the Detail max width for detail", function()
		-- upvalues: renderRegion (copy), ExpectFunction (upval)
		local Detail = renderRegion("detail", Vector2.new(1300, 800))
		ExpectFunction(Detail.getByTestId("Region--size-constraint").MaxSize.X).toBe(848 + 2 * Detail.getByTestId("Region--padding").PaddingLeft.Offset)
	end)
	ItFunction("applies nothing for none", function()
		-- upvalues: renderRegion (copy), ExpectFunction (upval)
		local None = renderRegion("none", Vector2.new(1300, 800))
		ExpectFunction(None.getByTestId("Region").AnchorPoint).toEqual(Vector2.new(0, 0))
		ExpectFunction(None.queryByTestId("Region--padding")).toBeNil()
		ExpectFunction(None.queryByTestId("Region--size-constraint")).toBeNil()
	end)
end)