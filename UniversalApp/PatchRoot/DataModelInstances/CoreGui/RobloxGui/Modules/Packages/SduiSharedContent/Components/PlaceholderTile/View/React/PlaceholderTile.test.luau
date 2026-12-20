local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ReactResult = require(Parent.SduiSharedContent.Components.PlaceholderTile).react()
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function _(p1)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, { Tile = TypedReactModule.createElement(ReactResult, p1) }))
end

local function findLine(RenderResult, ChildName)
	return RenderResult.container:FindFirstChild(ChildName, true)
end

DescribeFunction("PlaceholderTile", function()
	-- upvalues: ItFunction (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), ExpectFunction (copy), findLine (copy)
	ItFunction("SHOULD render one title line by default and no subtitle line", function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval), ExpectFunction (upval), findLine (upval)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, { Tile = TypedReactModule.createElement(ReactResult, {}) }))
		local TitleLine1 = RenderResult.container:FindFirstChild("TitleLine1", true)
		ExpectFunction(TitleLine1).never.toBeNil()
		ExpectFunction(TitleLine1.Size.X.Scale).toBeCloseTo(0.7)
		ExpectFunction(findLine(RenderResult, "TitleLine2")).toBeNil()
		ExpectFunction(findLine(RenderResult, "SubtitleLine")).toBeNil()
	end)
	ItFunction("SHOULD render titleLineCount title lines and the subtitle line with showSubtitle", function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval), ExpectFunction (upval)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Tile = TypedReactModule.createElement(ReactResult, {
				titleLineCount = 2,
				showSubtitle = true,
				titleLineWidthFraction = 0.4
			})
		}))
		ExpectFunction(RenderResult.container:FindFirstChild("TitleLine2", true).Size.X.Scale).toBeCloseTo(0.4)
		ExpectFunction(RenderResult.container:FindFirstChild("SubtitleLine", true).Size.X.Scale).toBeCloseTo(0.55)
	end)
end)