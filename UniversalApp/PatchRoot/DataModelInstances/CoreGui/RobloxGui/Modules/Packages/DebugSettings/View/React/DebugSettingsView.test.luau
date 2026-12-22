local DebugSettings = script:FindFirstAncestor("DebugSettings")
local Parent = DebugSettings.Parent
local LayOutHeadlessModule = require(Parent.Dev.AppFocusDev.layOutHeadless)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local MockReturnValueResult = Jest.fn().mockReturnValue(true)
Jest.mock(Parent.DesignTokens.SystemTheme, function()
	-- upvalues: MockReturnValueResult (copy)
	return {
		get = function()
			-- upvalues: MockReturnValueResult (upval)
			return {
				isAvailable = function(): boolean
					return true
				end,
				systemTheme = function(): string
					return "systemDark"
				end,
				setTheme = MockReturnValueResult,
				onSetTheme = function()
					return function() end
				end
			}
		end
	}
end)
local config = { current = nil }
Jest.mock(Parent.Foundation, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.Foundation)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	return (setmetatable({
		Slider = function(Current)
			-- upvalues: config (upval), TypedReactModule (copy), RequireActualResult (copy)
			config.current = Current
			
			return TypedReactModule.createElement(RequireActualResult.View, {
				testId = Current.testId,
				Size = UDim2.fromOffset(100, 20)
			})
		end
	}, { __index = RequireActualResult }))
end)
local List = {}
Jest.mock(Parent.AppFocus.createControlFocus, function()
	-- upvalues: Parent (copy), List (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy), List (upval)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		table.insert(List, function()
			-- upvalues: Signal2 (copy), Signal (copy)
			Signal2(Signal(false) + 1)
		end)
		
		return {
			onMenuScroller = function() end,
			onControlRef = function() end,
			instanceKey = Signal,
			onCaptureStarted = function() end,
			onCaptureEnded = function() end,
			destroy = function() end
		}
	end
end)
local List1 = {}

local function v16(SavedHundredths)
	return {
		autoHundredths = 100,
		selectedIndex = 2,
		defaultIndex = 2,
		values = { 75, 100, 125 },
		enabled = { true, true, true },
		savedHundredths = SavedHundredths
	}
end

local function v17(_) end

Jest.mock(Parent.Adaptivity.Display.createUIScaleOptions, function()
	-- upvalues: Parent (copy), v16 (copy), v17 (ref), List1 (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy), v16 (upval), v17 (upval), List1 (upval)
		local Signal, Signal2 = SignalsModule.createSignal((v16(0)))
		v17 = Signal2
		
		return {
			getOptions = Signal,
			connect = function()
				return function() end
			end,
			selectMode = function(p1)
				-- upvalues: List1 (upval), Signal2 (copy), v16 (upval)
				table.insert(List1, `mode:{p1}`)
				Signal2((v16(if p1 == "Manual" then 100 else 0)))
			end,
			selectOption = function(p1)
				-- upvalues: List1 (upval)
				table.insert(List1, `option:{p1}`)
			end
		}
	end
end)
local DebugSettingsViewModelModule = require(DebugSettings.DebugSettingsViewModel)

local function testContext()
	return {
		scope = { onDispose = function() end },
		whileAttached = function() end
	}
end

local DebugSettingsViewModule = require(DebugSettings.View.React.DebugSettingsView)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Tbl = {}
local Object = nil
AfterEachFunction(function()
	-- upvalues: List1 (copy), Object (ref), ReactTestingLibraryModule (copy), Tbl (copy), MockReturnValueResult (copy)
	table.clear(List1)
	
	if Object then
		Object:Destroy()
		Object = nil
	end
	ReactTestingLibraryModule.cleanup()
	
	for _, value in Tbl do
		value()
	end
	table.clear(Tbl)
	MockReturnValueResult.mockClear()
end)

local function render(Enabled)
	-- upvalues: Callback (copy), Parent (copy), DebugSettingsViewModelModule (copy), testContext (copy), Object (ref), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), DebugSettingsViewModule (copy), WaitForLayoutModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	
	if Enabled == false then
		require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore).get().setIsNavBarAvailable(false)
	end
	local DebugSettingsViewModelModuleResult = DebugSettingsViewModelModule((testContext()))
	local FoundationOverlay = Instance.new("ScreenGui")
	FoundationOverlay.Name = "FoundationOverlay"
	FoundationOverlay.Parent = game:GetService("CoreGui")
	Object = FoundationOverlay
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = FoundationOverlay }, {
		View = TypedReactModule.createElement(DebugSettingsViewModule, { viewModel = DebugSettingsViewModelModuleResult })
	}))
	WaitForLayoutModule(RenderResult.container)
	
	return RenderResult, DebugSettingsViewModelModuleResult
end

DescribeFunction("DebugSettingsView", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), MockReturnValueResult (copy), Callback1 (copy), Parent (copy), DeliverSignalsModule (copy), LayOutHeadlessModule (copy), Object (ref), SetTestPreferredTextSizeModule (copy), config (copy), List (copy), WaitForLayoutModule (copy), List1 (copy), v17 (ref)
	ItFunction("draws the theme picker, the color-mode segments and the visualizer toggle", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render()
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--theme")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--color-mode")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--impressions-visualizer")).never.toBeNil()
		
		for _, value in { "Light", "Dark", "System" } do
			ExpectFunction(RenderResult.queryByTestId(`--debug-settings--color-mode--segment-{value}`)).never.toBeNil()
		end
	end)
	ItFunction("asks the engine for the choice when a color-mode segment is pressed", function()
		-- upvalues: render (upval), MockReturnValueResult (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render()
		MockReturnValueResult.mockClear()
		Callback1(RenderResult.getByTestId("--debug-settings--color-mode--segment-Dark"))
		ExpectFunction(MockReturnValueResult).toHaveBeenCalledTimes(1)
		ExpectFunction(MockReturnValueResult).toHaveBeenCalledWith("dark")
	end)
	ItFunction("sets the visualizer switch when the toggle is pressed", function()
		-- upvalues: render (upval), ExpectFunction (upval), Callback1 (upval)
		local RenderResult, RenderResult2 = render()
		ExpectFunction(RenderResult2.isImpressionsVisualizerEnabled(false)).toBe(false)
		Callback1(RenderResult.getByTestId("--debug-settings--impressions-visualizer"))
		ExpectFunction(RenderResult2.isImpressionsVisualizerEnabled(false)).toBe(true)
	end)
	ItFunction("flips the chrome experiments and picks the three-way scroll-away option", function()
		-- upvalues: render (upval), Parent (upval), ExpectFunction (upval), Callback1 (upval), DeliverSignalsModule (upval), LayOutHeadlessModule (upval), Object (upval)
		local RenderResult = render()
		local GetResult = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore).get()
		local IsRailExpandEnabled = GetResult.getIsRailExpandEnabled(false)
		local IsFloatingBarEnabled = GetResult.getIsFloatingBarEnabled(false)
		local IsContainedEnabled = GetResult.getIsContainedEnabled(false)
		ExpectFunction(GetResult.getScrollAwayOverride(false)).toBe(nil)
		Callback1(RenderResult.getByTestId("--debug-settings--rail-expand"))
		Callback1(RenderResult.getByTestId("--debug-settings--floating-bar"))
		Callback1(RenderResult.getByTestId("--debug-settings--contained"))
		ExpectFunction(GetResult.getIsRailExpandEnabled(false)).toBe(not IsRailExpandEnabled)
		ExpectFunction(GetResult.getIsFloatingBarEnabled(false)).toBe(not IsFloatingBarEnabled)
		ExpectFunction(GetResult.getIsContainedEnabled(false)).toBe(not IsContainedEnabled)
		Callback1(RenderResult.getByTestId("--debug-settings--scroll-away--control"))
		DeliverSignalsModule()
		LayOutHeadlessModule(Object)
		DeliverSignalsModule()
		local Off = Object:FindFirstChild("off", true)
		ExpectFunction(Off).never.toBeNil()
		local Content = Off:FindFirstAncestor("Content")
		Content.Active = false
		Content.ZIndex = Off.ZIndex - 1
		Callback1(Off)
		ExpectFunction(GetResult.getScrollAwayOverride(false)).toBe(false)
	end)
	ItFunction("flips the Plus-subscriber and kids-account overrides when their toggles are pressed", function()
		-- upvalues: render (upval), ExpectFunction (upval), Callback1 (upval)
		local RenderResult, RenderResult2 = render()
		ExpectFunction(RenderResult2.isPlusSubscriberOverride(false)).toBe(false)
		Callback1(RenderResult.getByTestId("--debug-settings--plus-subscriber"))
		ExpectFunction(RenderResult2.isPlusSubscriberOverride(false)).toBe(true)
		ExpectFunction(RenderResult2.isKidsAccountOverride(false)).toBe(false)
		Callback1(RenderResult.getByTestId("--debug-settings--kids-account"))
		ExpectFunction(RenderResult2.isKidsAccountOverride(false)).toBe(true)
	end)
	ItFunction("flips Content under insets when its toggle is pressed", function()
		-- upvalues: render (upval), Parent (upval), ExpectFunction (upval), Callback1 (upval)
		local RenderResult = render()
		local GetResult = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore).get()
		ExpectFunction(GetResult.getIsContentUnderInsetsEnabled(false)).toBe(false)
		Callback1(RenderResult.getByTestId("--debug-settings--content-under-insets"))
		ExpectFunction(GetResult.getIsContentUnderInsetsEnabled(false)).toBe(true)
	end)
	ItFunction("flips Long Nav Names when its toggle is pressed", function()
		-- upvalues: render (upval), Parent (upval), ExpectFunction (upval), Callback1 (upval)
		local RenderResult = render()
		local GetResult = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore).get()
		ExpectFunction(GetResult.getIsLongNavNamesEnabled(false)).toBe(false)
		Callback1(RenderResult.getByTestId("--debug-settings--long-nav-names"))
		ExpectFunction(GetResult.getIsLongNavNamesEnabled(false)).toBe(true)
	end)
	ItFunction("draws the text size slider with its heading, description, Default and Largest labels", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render()
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--text-size")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Feature.Accessibility.Heading.PreferredTextSize")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Feature.Accessibility.Description.PreferredTextSize")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Feature.Accessibility.PreferredTextSize.Default")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Feature.Accessibility.PreferredTextSize.Largest")).never.toBeNil()
	end)
	ItFunction("writes the engine's preferred text size when the slider moves", function()
		-- upvalues: SetTestPreferredTextSizeModule (upval), render (upval), config (upval), ExpectFunction (upval)
		local SetTestPreferredTextSizeModuleResult: () -> () = SetTestPreferredTextSizeModule(Enum.PreferredTextSize:GetEnumItems()[1])
		render()
		local Current = config.current
		ExpectFunction(Current.value).toBe(0)
		Current.onValueChanged(2)
		ExpectFunction(UserSettings():GetService("UserGameSettings").PreferredTextSize).toBe(Enum.PreferredTextSize:GetEnumItems()[3])
		SetTestPreferredTextSizeModuleResult()
	end)
	ItFunction("draws the text size slider where the root has no nav bar", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render(false).queryByTestId("--debug-settings--text-size")).never.toBeNil()
	end)
	ItFunction("hides the nav bar experiments where the root has no nav bar", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render(false)
		
		for _, value in {
			"rail-expand",
			"floating-bar",
			"contained",
			"long-nav-names",
			"scroll-away"
		} do
			ExpectFunction(RenderResult.queryByTestId(`--debug-settings--{value}`)).toBeNil()
		end
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--impressions-visualizer")).never.toBeNil()
	end)
	ItFunction("remounts only the Dropdown whose Back bumped its instance key", function()
		-- upvalues: render (upval), ExpectFunction (upval), List (upval), DeliverSignalsModule (upval), WaitForLayoutModule (upval)
		local RenderResult = render()
		local DebugSettingsThemeControlByTestId = RenderResult.getByTestId("--debug-settings--theme--control")
		local DebugSettingsScrollAwayControlByTestId = RenderResult.getByTestId("--debug-settings--scroll-away--control")
		ExpectFunction(DebugSettingsThemeControlByTestId).never.toBe(DebugSettingsScrollAwayControlByTestId)
		List[#List - 3]()
		DeliverSignalsModule()
		WaitForLayoutModule(RenderResult.container)
		ExpectFunction(RenderResult.getByTestId("--debug-settings--theme--control")).never.toBe(DebugSettingsThemeControlByTestId)
		ExpectFunction(RenderResult.getByTestId("--debug-settings--scroll-away--control")).toBe(DebugSettingsScrollAwayControlByTestId)
		local DebugSettingsThemeControlByTestId1 = RenderResult.getByTestId("--debug-settings--theme--control")
		List[#List - 2]()
		DeliverSignalsModule()
		WaitForLayoutModule(RenderResult.container)
		ExpectFunction(RenderResult.getByTestId("--debug-settings--theme--control")).toBe(DebugSettingsThemeControlByTestId1)
		ExpectFunction(RenderResult.getByTestId("--debug-settings--scroll-away--control")).never.toBe(DebugSettingsScrollAwayControlByTestId)
	end)
	ItFunction("draws the UI scale mode from the first frame and asks for Manual when it is pressed", function()
		-- upvalues: render (upval), ExpectFunction (upval), Callback1 (upval), List1 (upval)
		local RenderResult = render(false)
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--ui-scale-mode")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--ui-scale")).toBeNil()
		Callback1(RenderResult.getByTestId("--debug-settings--ui-scale-mode--segment-Manual"))
		ExpectFunction(List1).toEqual({ "mode:Manual" })
	end)
	ItFunction("shows the scale steps dropdown in Manual and removes it when Auto is pressed again", function()
		-- upvalues: render (upval), Callback1 (upval), DeliverSignalsModule (upval), WaitForLayoutModule (upval), ExpectFunction (upval), List1 (upval)
		local RenderResult = render(false)
		Callback1(RenderResult.getByTestId("--debug-settings--ui-scale-mode--segment-Manual"))
		DeliverSignalsModule()
		WaitForLayoutModule(RenderResult.container)
		ExpectFunction(List1).toEqual({ "mode:Manual" })
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--ui-scale--control")).never.toBeNil()
		Callback1(RenderResult.getByTestId("--debug-settings--ui-scale-mode--segment-Auto"))
		DeliverSignalsModule()
		WaitForLayoutModule(RenderResult.container)
		ExpectFunction(List1).toEqual({ "mode:Manual", "mode:Auto" })
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--ui-scale--control")).toBeNil()
	end)
	ItFunction("draws no UI scale controls where the engine has no options", function()
		-- upvalues: render (upval), v17 (upval), DeliverSignalsModule (upval), WaitForLayoutModule (upval), ExpectFunction (upval)
		local RenderResult = render()
		v17(nil)
		DeliverSignalsModule()
		WaitForLayoutModule(RenderResult.container)
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--ui-scale-mode")).toBeNil()
		ExpectFunction(RenderResult.queryByTestId("--debug-settings--ui-scale")).toBeNil()
	end)
	ItFunction("sets the preview key when a theme is picked", function()
		-- upvalues: render (upval), Callback1 (upval), DeliverSignalsModule (upval), LayOutHeadlessModule (upval), Object (upval), Parent (upval), ExpectFunction (upval)
		Callback1(render().getByTestId("--debug-settings--theme--control"))
		DeliverSignalsModule()
		LayOutHeadlessModule(Object)
		DeliverSignalsModule()
		local GetResult = require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get()
		local Classic = Object:FindFirstChild("Classic", true)
		ExpectFunction(Classic).never.toBeNil()
		local Content = Classic:FindFirstAncestor("Content")
		Content.Active = false
		Content.ZIndex = Classic.ZIndex - 1
		
		for _, child in Classic.Parent:GetChildren() do
			if child ~= Classic then
				child.Interactable = false
			end
		end
		Callback1(Classic)
		ExpectFunction(GetResult.getPreviewKey(false)).toBe("Classic")
	end)
end)