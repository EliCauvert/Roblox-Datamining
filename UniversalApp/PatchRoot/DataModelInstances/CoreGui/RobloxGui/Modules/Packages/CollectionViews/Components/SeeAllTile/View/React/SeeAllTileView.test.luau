local Parent = script:FindFirstAncestor("CollectionViews").Parent
local FoundationModule = require(Parent.Foundation)
local FindOverflowModule = require(Parent.Dev.LayoutCoreDev.findOverflow)
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local ReactResult = require(Parent.CollectionViews.Components.SeeAllTile).react()
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function renderTile(p1)
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	Callback({
		localeTables = {
			["en-us"] = { ["Feature.Home.ActionSeeAll"] = "See all" }
		}
	})
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, { Tile = TypedReactModule.createElement(ReactResult, p1) }))
end

DescribeFunction("SeeAllTile", function()
	-- upvalues: ItFunction (copy), Jest (copy), renderTile (copy), ExpectFunction (copy), Callback1 (copy), SetTestPreferredTextSizeModule (copy), WaitForLayoutModule (copy), FindOverflowModule (copy)
	ItFunction("SHOULD show the title and call onActivated when pressed", function()
		-- upvalues: Jest (upval), renderTile (upval), ExpectFunction (upval), Callback1 (upval)
		local FnResult = Jest.fn()
		local RenderTileResult = renderTile({ testId = "tile", onActivated = FnResult })
		ExpectFunction(RenderTileResult.queryByText("See all")).never.toBeNil()
		Callback1(RenderTileResult.getByTestId("tile"))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD show a given title instead of the localized default", function()
		-- upvalues: renderTile (upval), ExpectFunction (upval)
		local More = renderTile({
			title = "More",
			onActivated = function() end
		})
		ExpectFunction(More.queryByText("More")).never.toBeNil()
		ExpectFunction(More.queryByText("See all")).toBeNil()
	end)
	ItFunction("SHOULD draw the arrow when no icon is given", function()
		-- upvalues: renderTile (upval), ExpectFunction (upval)
		local RenderTileResult = renderTile({ onActivated = function() end })
		ExpectFunction(RenderTileResult.queryByTestId("SeeAllTileArrow")).never.toBeNil()
		ExpectFunction(RenderTileResult.queryByTestId("SeeAllTileImage")).toBeNil()
	end)
	ItFunction("SHOULD draw a given image-set icon", function()
		-- upvalues: renderTile (upval), ExpectFunction (upval)
		ExpectFunction(renderTile({
			onActivated = function() end,
			icon = {
				Image = "rbxasset://set.png",
				imageRect = { offset = Vector2.new(4, 8), size = Vector2.new(36, 36) }
			}
		}).queryByTestId("SeeAllTileImage")).never.toBeNil()
	end)
	ItFunction("SHOULD fit its title at the largest preferred text size", function()
		-- upvalues: SetTestPreferredTextSizeModule (upval), renderTile (upval), WaitForLayoutModule (upval), FindOverflowModule (upval), ExpectFunction (upval)
		local SetTestPreferredTextSizeModuleResult: () -> () = SetTestPreferredTextSizeModule(Enum.PreferredTextSize.Largest)
		local SeeAllByText = renderTile({
			onActivated = function() end,
			size = UDim2.fromOffset(150, 200)
		}).getByText("See all")
		WaitForLayoutModule(SeeAllByText.Parent)
		local OverflowModule = FindOverflowModule(SeeAllByText.Parent)
		SetTestPreferredTextSizeModuleResult()
		ExpectFunction(OverflowModule).toEqual({})
	end)
end)