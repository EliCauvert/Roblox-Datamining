local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local OtterModule = require(Parent.Otter)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local ViewSwitcherModule = require(Parent.ViewSwitcher.Components.ViewSwitcher)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Subtabs = {
	{ id = "Home", text = "For You" },
	{ id = "Games", text = "Charts" },
	{ id = "Campaign", text = "Join" }
}

local function render(XOffset, p1, Container)
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), SignalsModule (copy), Subtabs (copy), ViewSwitcherModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	Callback()
	local ViewModelParentModule = CreateViewModelParentModule({})
	
	local function rowWidth()
		-- upvalues: XOffset (copy)
		return XOffset
	end
	
	local Signal, Signal2 = SignalsModule.createSignal({
		subtabs = Subtabs,
		activeId = p1.activeId,
		onActivated = p1.onActivated,
		width = rowWidth
	})
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(XOffset, 200)
		}, {
			Switcher = TypedReactModule.createElement(ViewSwitcherModule.react(), {
				viewModel = ViewModelParentModule.createChild(ViewSwitcherModule.definition, Signal)(false)
			})
		})
	}), if Container then { container = Container } else nil), function(ActiveId)
		-- upvalues: ReactTestingLibraryModule (upval), Signal2 (copy), Subtabs (upval), p1 (copy), rowWidth (copy)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (upval), Subtabs (upval), ActiveId (copy), p1 (upval), rowWidth (upval)
			Signal2({
				subtabs = Subtabs,
				activeId = ActiveId,
				onActivated = p1.onActivated,
				width = rowWidth
			})
		end)
	end
end

local function press(p1, p2)
	-- upvalues: Callback1 (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	local Interactive = p1.getByTestId(p2):FindFirstChild("Interactive")
	Callback1(function()
		-- upvalues: ExpectFunction (upval), Interactive (copy)
		ExpectFunction(Interactive.AbsoluteSize.Y > 0).toBe(true)
	end)
	p1.getByTestId("--view-switcher--scroll-container"):FindFirstChild("Scroll").ClipsDescendants = false
	local NewAbsolutePosition = Interactive.AbsolutePosition + Interactive.AbsoluteSize / 2
	local VirtualInputManager = game:GetService("VirtualInputManager")
	ReactTestingLibraryModule.act(function()
		-- upvalues: VirtualInputManager (copy), NewAbsolutePosition (copy)
		VirtualInputManager:SendMouseButtonEvent(NewAbsolutePosition.X, NewAbsolutePosition.Y, 0, true, nil, 1)
		VirtualInputManager:SendMouseButtonEvent(NewAbsolutePosition.X, NewAbsolutePosition.Y, 0, false, nil, 1)
		VirtualInputManager:WaitForInputEventsProcessed()
	end)
end

local function pressed() end

local function _(p1)
	return p1.getByTestId("--view-switcher--animated-border").AbsolutePosition.X
end

local List = {}
DescribeFunction("ViewSwitcher", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), List (copy), ItFunction (copy), render (copy), pressed (copy), Subtabs (copy), ExpectFunction (copy), press (copy), Callback1 (copy), WaitUntilModule (copy), OtterModule (copy), FindLayoutShiftModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval), List (upval)
		ReactTestingLibraryModule.cleanup()
		
		for _, value in List do
			value:Destroy()
		end
		table.clear(List)
	end)
	ItFunction("draws one tab per view with its label", function()
		-- upvalues: render (upval), pressed (upval), Subtabs (upval), ExpectFunction (upval)
		local RenderResult = render(400, { activeId = "Home", onActivated = pressed })
		
		for _, subtab in Subtabs do
			ExpectFunction(RenderResult.getByText(subtab.text)).toBeDefined()
			ExpectFunction(RenderResult.getByTestId(`--view-switcher--item-{subtab.id}`)).toBeDefined()
		end
	end)
	ItFunction("calls onActivated with the pressed view's id, also for the active view", function()
		-- upvalues: render (upval), press (upval), ExpectFunction (upval)
		local List = {}
		local RenderResult = render(400, {
			activeId = "Home",
			onActivated = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		press(RenderResult, "--view-switcher--item-Games")
		press(RenderResult, "--view-switcher--item-Home")
		ExpectFunction(List).toEqual({ "Games", "Home" })
	end)
	ItFunction("moves the underline when activeId changes without a press", function()
		-- upvalues: render (upval), pressed (upval), Callback1 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), WaitUntilModule (upval), OtterModule (upval)
		local RenderResult, RenderResult2 = render(400, { activeId = "Home", onActivated = pressed })
		local X = 0
		Callback1(function()
			-- upvalues: X (ref), RenderResult (copy), ExpectFunction (upval)
			X = RenderResult.getByTestId("--view-switcher--animated-border").AbsolutePosition.X
			ExpectFunction(RenderResult.getByTestId("--view-switcher--animated-border")).toBeDefined()
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2("Campaign")
		end)
		WaitUntilModule(function(): boolean
			-- upvalues: RenderResult (copy), X (ref)
			return X < RenderResult.getByTestId("--view-switcher--animated-border").AbsolutePosition.X
		end, "the underline moves", nil, function()
			-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			task.wait()
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy), X (ref)
			ExpectFunction(X < RenderResult.getByTestId("--view-switcher--animated-border").AbsolutePosition.X).toBe(true)
		end)
	end)
	ItFunction("fills a container of 600 or less and fits a wider one", function()
		-- upvalues: render (upval), pressed (upval), Callback1 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local RenderResult = render(600, { activeId = "Home", onActivated = pressed })
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval)
			ExpectFunction(RenderResult.getByTestId("--view-switcher--list").AbsoluteSize.X).toBe(600)
		end)
		ReactTestingLibraryModule.cleanup()
		local RenderResult1 = render(900, { activeId = "Home", onActivated = pressed })
		Callback1(function()
			-- upvalues: RenderResult1 (copy), ExpectFunction (upval)
			ExpectFunction(RenderResult1.getByTestId("--view-switcher--list").AbsoluteSize.X < 900).toBe(true)
		end)
	end)
	ItFunction("draws its tabs where they end up on the first frame, at every width", function()
		-- upvalues: List (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), render (upval), pressed (upval), ReactTestingLibraryModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, ScreenGui)
		ExpectFunction(FindLayoutShiftModule(function(XOffset)
			-- upvalues: ScreenGui (copy), render (upval), pressed (upval)
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(XOffset, 200)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			render(XOffset, { activeId = "Home", onActivated = pressed }, Frame)
			
			return Frame
		end, {
			widths = { 500, 1200 },
			act = ReactTestingLibraryModule.act
		})).toEqual({})
	end)
end)