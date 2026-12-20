local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FoundationModule = require(Parent.Foundation)
local OtterModule = require(Parent.Otter)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local SignalsModule = require(Parent.Signals)
local CreateFocusManagerModule = require(Parent.AppFocus.createFocusManager)
local CreateStickyShortcutBarModule = require(script.Parent.createStickyShortcutBar)
local CreateStickyShortcutBarViewModelModule = require(script.Parent.Parent.Parent.createStickyShortcutBarViewModel)
local DefaultEventMapModule = require(Parent.AppFocus.defaultEventMap)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Jest (copy)
	ReactTestingLibraryModule.cleanup()
	Jest.restoreAllMocks()
end)
ItFunction("draws Back's key and the other live actions' keys for the input", function()
	-- upvalues: Callback (copy), DefaultEventMapModule (copy), SignalsModule (copy), Jest (copy), CreateFocusManagerModule (copy), v1 (copy), CreateStickyShortcutBarModule (copy), CreateStickyShortcutBarViewModelModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy)
	Callback()
	local Copy = table.clone(DefaultEventMapModule)
	Copy[Enum.KeyCode.ButtonA] = "HoldToPlay"
	local Signal, Signal2 = SignalsModule.createSignal(Copy)
	Jest.spyOn(CreateFocusManagerModule, "getFocusManager").mockReturnValue({ getActiveEventMap = Signal })
	local InstallResult = v1.install()
	InstallResult.setPreferredInput("Pointer")
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Bar = TypedReactModule.createElement((CreateStickyShortcutBarModule(CreateStickyShortcutBarViewModelModule())))
	}))
	ExpectFunction(RenderResult.queryByText("square-text-esc")).never.toBe(nil)
	ExpectFunction(RenderResult.queryByText("/")).never.toBe(nil)
	ExpectFunction(RenderResult.queryByText("Page Up")).never.toBe(nil)
	ExpectFunction(RenderResult.queryByText("xbox-b")).toBe(nil)
	ExpectFunction(RenderResult.queryByText("xbox-a")).toBe(nil)
	ReactTestingLibraryModule.act(function()
		-- upvalues: InstallResult (copy)
		InstallResult.setPreferredInput("Directional")
	end)
	ExpectFunction(RenderResult.queryByText("xbox-b")).never.toBe(nil)
	ExpectFunction(RenderResult.queryByText("xbox-a")).never.toBe(nil)
	ExpectFunction(RenderResult.queryByText("xbox-y")).never.toBe(nil)
	ExpectFunction(RenderResult.queryByText("square-text-esc")).toBe(nil)
	ExpectFunction(RenderResult.queryByText("Page Up")).toBe(nil)
	ReactTestingLibraryModule.act(function()
		-- upvalues: Signal2 (copy)
		Signal2({ [Enum.KeyCode.ButtonY] = "Search" })
	end)
	ExpectFunction(RenderResult.queryByText("xbox-b")).toBe(nil)
	ExpectFunction(RenderResult.queryByText("xbox-y")).never.toBe(nil)
end)
ItFunction("draws a hold item's key cap in a ring that fills with the hold's progress, and a plain item with none", function()
	-- upvalues: Callback (copy), SignalsModule (copy), CreateStickyShortcutBarModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy)
	Callback()
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local config = {
		event = "HoldToPlay",
		labelKey = "Common.VisitGame.Label.Play",
		keyCodes = { Enum.KeyCode.ButtonA }
	}
	local config1 = {
		event = "Search",
		labelKey = "CommonUI.Features.Label.ControllerBar.Search",
		keyCodes = { Enum.KeyCode.ButtonY }
	}
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Bar = TypedReactModule.createElement((CreateStickyShortcutBarModule({
			items = SignalsModule.createComputed(function()
				-- upvalues: config (copy), config1 (copy)
				return { back = nil, right = { config, config1 } }
			end),
			press = function() end,
			holdProgress = function(p1)
				-- upvalues: Signal (copy)
				return if p1 == "HoldToPlay" then Signal else nil
			end
		})))
	}))
	ExpectFunction(RenderResult.getByTestId("ShortcutBarRing_HoldToPlay")).never.toBe(nil)
	ExpectFunction(RenderResult.queryByTestId("ShortcutBarRing_Search")).toBe(nil)
	ExpectFunction(RenderResult.queryByText("xbox-a")).never.toBe(nil)
	local ShortcutBarProgressHoldToPlayEndCapByTestId = RenderResult.getByTestId("ShortcutBarProgress_HoldToPlay--end-cap")
	ExpectFunction(ShortcutBarProgressHoldToPlayEndCapByTestId.Visible).toBe(false)
	ReactTestingLibraryModule.act(function()
		-- upvalues: Signal2 (copy)
		Signal2(0.25)
	end)
	ExpectFunction(ShortcutBarProgressHoldToPlayEndCapByTestId.Visible).toBe(true)
	ExpectFunction(ShortcutBarProgressHoldToPlayEndCapByTestId.Rotation).toBe(90)
end)
ItFunction("scales the key caps to 0.8 and the ring to 0.92 while a hold runs, and back on release", function()
	-- upvalues: Callback (copy), SignalsModule (copy), CreateStickyShortcutBarModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), OtterModule (copy), ExpectFunction (copy)
	Callback()
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local config = {
		event = "HoldToPlay",
		labelKey = "Common.VisitGame.Label.Play",
		keyCodes = { Enum.KeyCode.ButtonA }
	}
	local ShortcutBarRingHoldToPlayByTestId = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Bar = TypedReactModule.createElement((CreateStickyShortcutBarModule({
			items = SignalsModule.createComputed(function()
				-- upvalues: config (copy)
				return { back = nil, right = { config } }
			end),
			press = function() end,
			holdProgress = function()
				-- upvalues: Signal (copy)
				return Signal
			end
		})))
	})).getByTestId("ShortcutBarRing_HoldToPlay")
	local IconScale = ShortcutBarRingHoldToPlayByTestId:FindFirstChild("IconScale", true)
	local RingScale = ShortcutBarRingHoldToPlayByTestId:FindFirstChild("RingScale", true)
	
	local function _(p1)
		-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
		ReactTestingLibraryModule.act(function()
			-- upvalues: p1 (copy), OtterModule (upval)
			for _ = 1, math.ceil(p1 * 60) do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
	end
	
	ExpectFunction(IconScale.Scale).toBe(1)
	ExpectFunction(RingScale.Scale).toBe(1)
	ReactTestingLibraryModule.act(function()
		-- upvalues: Signal2 (copy)
		Signal2(0.1)
	end)
	local v2 = 0.1
	ReactTestingLibraryModule.act(function()
		-- upvalues: v2 (copy), OtterModule (upval)
		for _ = 1, math.ceil(v2 * 60) do
			OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
		end
	end)
	ExpectFunction(IconScale.Scale < 1).toBe(true)
	ExpectFunction(IconScale.Scale > 0.8).toBe(true)
	local v3 = 0.5
	ReactTestingLibraryModule.act(function()
		-- upvalues: v3 (copy), OtterModule (upval)
		for _ = 1, math.ceil(v3 * 60) do
			OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
		end
	end)
	ExpectFunction(math.abs(IconScale.Scale - 0.8) < 0.001).toBe(true)
	ExpectFunction(math.abs(RingScale.Scale - 0.92) < 0.001).toBe(true)
	ReactTestingLibraryModule.act(function()
		-- upvalues: Signal2 (copy)
		Signal2(0)
	end)
	local v4 = 0.5
	ReactTestingLibraryModule.act(function()
		-- upvalues: v4 (copy), OtterModule (upval)
		for _ = 1, math.ceil(v4 * 60) do
			OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
		end
	end)
	ExpectFunction(math.abs(IconScale.Scale - 1) < 0.001).toBe(true)
	ExpectFunction(math.abs(RingScale.Scale - 1) < 0.001).toBe(true)
end)
ItFunction("centres Back vertically in the bar, level with the right-hand items", function()
	-- upvalues: Callback (copy), CreateStickyShortcutBarModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), WaitForLayoutModule (copy), ExpectFunction (copy)
	Callback()
	local Back = {
		event = "NavigateBack",
		labelKey = "CommonUI.Controls.Action.Back",
		keyCodes = { Enum.KeyCode.ButtonB }
	}
	local config = {
		event = "Search",
		labelKey = "CommonUI.Features.Label.ControllerBar.Search",
		keyCodes = { Enum.KeyCode.Slash }
	}
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Bar = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(800, 80) }, {
			Bar = TypedReactModule.createElement((CreateStickyShortcutBarModule({
				items = SignalsModule.createComputed(function()
					-- upvalues: Back (copy), config (copy)
					return { back = Back, right = { config } }
				end),
				press = function() end,
				holdProgress = function()
					return nil
				end
			})))
		})
	}))
	local StickyShortcutBarByTestId = RenderResult.getByTestId("StickyShortcutBar")
	WaitForLayoutModule(StickyShortcutBarByTestId)
	local ShortcutBarItemNavigateBackByTestId = RenderResult.getByTestId("ShortcutBarItem_NavigateBack")
	local ShortcutBarItemSearchByTestId = RenderResult.getByTestId("ShortcutBarItem_Search")
	
	local function _(Frame: Frame)
		return Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y / 2
	end
	
	ExpectFunction(StickyShortcutBarByTestId.AbsoluteSize.Y > 0).toBe(true)
	ExpectFunction(ShortcutBarItemNavigateBackByTestId.AbsolutePosition.Y + ShortcutBarItemNavigateBackByTestId.AbsoluteSize.Y / 2).toBeCloseTo(StickyShortcutBarByTestId.AbsolutePosition.Y + StickyShortcutBarByTestId.AbsoluteSize.Y / 2, 0)
	ExpectFunction(ShortcutBarItemNavigateBackByTestId.AbsolutePosition.Y + ShortcutBarItemNavigateBackByTestId.AbsoluteSize.Y / 2).toBeCloseTo(ShortcutBarItemSearchByTestId.AbsolutePosition.Y + ShortcutBarItemSearchByTestId.AbsoluteSize.Y / 2, 0)
end)
ItFunction("presses an item on a click, and never selects it", function()
	-- upvalues: Callback (copy), CreateStickyShortcutBarModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy), Callback1 (copy)
	Callback()
	local Events = {}
	local config = {
		event = "Search",
		labelKey = "CommonUI.Features.Label.ControllerBar.Search",
		keyCodes = { Enum.KeyCode.Slash }
	}
	local ShortcutBarItemSearchByTestId = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Bar = TypedReactModule.createElement((CreateStickyShortcutBarModule({
			items = SignalsModule.createComputed(function()
				-- upvalues: config (copy)
				return { back = nil, right = { config } }
			end),
			press = function(p2)
				-- upvalues: Events (copy)
				table.insert(Events, p2.event)
			end,
			holdProgress = function()
				return nil
			end
		})))
	})).getByTestId("ShortcutBarItem_Search")
	ExpectFunction(ShortcutBarItemSearchByTestId.Selectable).toBe(false)
	Callback1(ShortcutBarItemSearchByTestId)
	ExpectFunction(Events).toEqual({ "Search" })
end)