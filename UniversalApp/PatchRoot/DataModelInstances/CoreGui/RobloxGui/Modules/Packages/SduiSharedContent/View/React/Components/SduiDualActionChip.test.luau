local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiDualActionChipModule = require(Parent.SduiSharedContent.View.React.Components.SduiDualActionChip)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(p1)
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiDualActionChipModule (copy)
	Callback({ flags = DefaultHostFlagsModule() })
	p1.testId = "chip"
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Subject = TypedReactModule.createElement(SduiDualActionChipModule, p1)
	}))
end

local function _(p1, Text)
	return p1.getByTestId("chip-" .. Text).Parent
end

DescribeFunction("SduiDualActionChip", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), Callback1 (copy)
	ItFunction("SHOULD draw nothing without any icon name, even with text", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local Follow = render({ text = "Follow" })
		ExpectFunction(Follow.queryByText("Follow")).toBeNil()
		ExpectFunction(Follow.queryByTestId("chip")).toBeNil()
	end)
	ItFunction("SHOULD show the leading icon and the text when only the leading icon is named", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local Follow = render({ leadingIconName = "star", text = "Follow" })
		ExpectFunction(Follow.getByText("star")).never.toBeNil()
		ExpectFunction(Follow.getByText("Follow")).never.toBeNil()
		ExpectFunction(Follow.queryByTestId("chip-trailing")).toBeNil()
	end)
	ItFunction("SHOULD show the trailing icon and no text when only the trailing icon is named", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local Follow = render({ trailingIconName = "chevron-down", text = "Follow" })
		ExpectFunction(Follow.getByText("chevron-down")).never.toBeNil()
		ExpectFunction(Follow.queryByText("Follow")).toBeNil()
		ExpectFunction(Follow.queryByTestId("chip-leading")).toBeNil()
	end)
	ItFunction("SHOULD show both icons when both are named", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local Follow = render({
			leadingIconName = "star",
			trailingIconName = "chevron-down",
			text = "Follow"
		})
		ExpectFunction(Follow.getByText("star")).never.toBeNil()
		ExpectFunction(Follow.getByText("chevron-down")).never.toBeNil()
		ExpectFunction(Follow.getByText("Follow")).never.toBeNil()
	end)
	ItFunction("SHOULD do nothing when a half without a callback is pressed", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render({
			leadingIconName = "star",
			trailingIconName = "chevron-down"
		})
		Callback1(RenderResult.getByTestId("chip-leading").Parent)
		Callback1(RenderResult.getByTestId("chip-trailing").Parent)
		ExpectFunction(RenderResult.getByText("star")).never.toBeNil()
	end)
	ItFunction("SHOULD make each half its own selection target, with none for the pill around them", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render({
			leadingIconName = "star",
			trailingIconName = "chevron-down"
		})
		ExpectFunction(RenderResult.getByTestId("chip-leading").Parent.Selectable).toBe(true)
		ExpectFunction(RenderResult.getByTestId("chip-trailing").Parent.Selectable).toBe(true)
		ExpectFunction(RenderResult.getByTestId("chip-leading").Parent.Parent.Selectable).toBe(false)
	end)
end)