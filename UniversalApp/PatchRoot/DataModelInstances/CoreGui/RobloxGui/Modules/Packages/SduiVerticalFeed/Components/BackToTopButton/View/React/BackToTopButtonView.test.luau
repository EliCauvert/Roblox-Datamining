local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local BackToTopTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.BackToTopTelemetry)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn()
Jest.mock(Parent.SduiVerticalFeed.Components.BackToTopButton.View.React.scrollFeedToTop, function()
	-- upvalues: FnResult (copy)
	return FnResult
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local BackToTopButtonModule = require(Parent.SduiVerticalFeed.Components.BackToTopButton)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: FnResult (copy)
	FnResult.mockClear()
end)
local Callback = nil
AfterEachFunction(function()
	-- upvalues: Callback (ref), ReactTestingLibraryModule (copy)
	if Callback then
		Callback()
		Callback = nil
	end
	ReactTestingLibraryModule.cleanup()
end)

local function renderButton(Current)
	-- upvalues: Callback1 (copy), CreateViewModelParentModule (copy), Callback (ref), BackToTopButtonModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local CallbackResult = Callback1(nil, {
		localeTables = {
			["en-us"] = { ["Feature.GamePage.Action.BackToTop"] = "Back to top" }
		}
	})
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	Callback = ViewModelParentModule2
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Button = TypedReactModule.createElement(BackToTopButtonModule.react(), {
			viewModel = ViewModelParentModule.createChild(BackToTopButtonModule.definition, function()
				-- upvalues: Current (copy)
				return {
					pageContext = "Home",
					scrollingFrameRef = { current = Current }
				}
			end)()
		})
	})), CallbackResult
end

DescribeFunction("BackToTopButton", function()
	-- upvalues: ItFunction (copy), renderButton (copy), Callback2 (copy), ExpectFunction (copy), FnResult (copy), BackToTopTelemetryModule (copy)
	ItFunction("SHOULD scroll the frame to the top and send backToTopClick when pressed", function()
		-- upvalues: renderButton (upval), Callback2 (upval), ExpectFunction (upval), FnResult (upval), BackToTopTelemetryModule (upval)
		local ScrollFrame = Instance.new("ScrollingFrame")
		local RenderButtonResult, RenderButtonResult2 = renderButton(ScrollFrame)
		Callback2(RenderButtonResult.getByTestId("BackToTopButton"))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult.mock.calls[1][1]).toBe(ScrollFrame)
		ExpectFunction(#RenderButtonResult2.recorded.telemetry).toBe(1)
		ExpectFunction(RenderButtonResult2.recorded.telemetry[1].config.eventName).toBe(BackToTopTelemetryModule.eventNames.backToTopClick)
		ExpectFunction(RenderButtonResult2.recorded.telemetry[1].data.eventContext).toBe("Home")
	end)
	ItFunction("SHOULD do nothing when the scrolling frame is not set", function()
		-- upvalues: renderButton (upval), Callback2 (upval), ExpectFunction (upval), FnResult (upval)
		local RenderButtonResult, RenderButtonResult2 = renderButton(nil)
		Callback2(RenderButtonResult.getByTestId("BackToTopButton"))
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(RenderButtonResult2.recorded.telemetry).toEqual({})
	end)
end)