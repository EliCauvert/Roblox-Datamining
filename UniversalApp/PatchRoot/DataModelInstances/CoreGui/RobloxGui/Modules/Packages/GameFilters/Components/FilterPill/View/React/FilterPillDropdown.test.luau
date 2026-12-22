local Parent = script:FindFirstAncestor("GameFilters").Parent
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateFocusManagerFunction = require(Parent.AppFocus.createFocusManager).createFocusManager
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local LayOutHeadlessModule = require(Parent.Dev.AppFocusDev.layOutHeadless)
local FoundationModule = require(Parent.Foundation)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = nil
Jest.mock(Parent.AppFocus.createControlFocus, function()
	-- upvalues: Jest (copy), Parent (copy), v1 (ref)
	local RequireActualResult = Jest.requireActual(Parent.AppFocus.createControlFocus)
	
	return function()
		-- upvalues: RequireActualResult (copy), v1 (upval)
		return RequireActualResult(v1)
	end
end)
local FilterPillModule = require(Parent.GameFilters.Components.FilterPill)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback = nil
local Object = nil
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Callback (ref), v1 (ref), Object (ref)
	ReactTestingLibraryModule.cleanup()
	
	if Callback then
		Callback()
		Callback = nil
	end
	if v1 then
		v1.destroy()
		v1 = nil
	end
	if Object then
		Object:Destroy()
		Object = nil
	end
end)
local Filter = {
	filterId = "region",
	filterType = "Region",
	filterDisplayName = "Region",
	defaultOptionId = "all",
	selectedOptionId = "us",
	selectedOptionDisplayName = "US",
	filterOptions = {
		{ optionId = "all", optionDisplayName = "All" },
		{ optionId = "us", optionDisplayName = "US" },
		{ optionId = "uk", optionDisplayName = "UK" }
	}
}

local function runDropdown(p1)
	-- upvalues: CreateFakeEngineInterfaceModule (copy), CreateFakeInputStoreModule (copy), Callback1 (copy), v1 (ref), CreateFocusManagerFunction (copy), Object (ref), Jest (copy), CreateViewModelParentModule (copy), Callback (ref), FilterPillModule (copy), SignalsModule (copy), Filter (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), LayOutHeadlessModule (copy), DeliverSignalsModule (copy), ExpectFunction (copy), Callback2 (copy)
	local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setPreferredInput("Directional")
	FakeInputStoreModule.setLastInputMode("Focus")
	local CallbackResult = Callback1({ viewport = Vector2.new(1200, 800) })
	v1 = CreateFocusManagerFunction({
		coreGui = FakeEngineInterfaceModule,
		playerGui = CreateFakeEngineInterfaceModule(),
		inputStore = FakeInputStoreModule,
		clock = CallbackResult.clock,
		onExperienceLeave = CallbackResult.lifecycle.onExperienceLeave
	})
	local v2 = v1
	local FoundationOverlay = Instance.new("ScreenGui")
	FoundationOverlay.Name = "FoundationOverlay"
	FoundationOverlay.Parent = game:GetService("CoreGui")
	Object = FoundationOverlay
	local ScreenGui = FoundationOverlay
	local OtherButton = Instance.new("TextButton")
	
	if p1 then
		local SafeAreaFrame = Instance.new("Frame")
		SafeAreaFrame.Name = "SafeAreaFrame"
		SafeAreaFrame.Size = UDim2.fromScale(1, 1)
		SafeAreaFrame.Parent = FoundationOverlay
		local OtherOverlay = Instance.new("Frame")
		OtherOverlay.Name = "OtherOverlay"
		OtherOverlay.Parent = SafeAreaFrame
		OtherOverlay.Size = UDim2.fromOffset(100, 100)
		OtherOverlay.Position = UDim2.fromOffset(1000, 0)
		OtherButton.Name = "OtherButton"
		OtherButton.Size = UDim2.fromOffset(100, 100)
		OtherButton.Position = UDim2.fromOffset(1000, 0)
		OtherButton.Selectable = true
		OtherButton.Parent = OtherOverlay
		ScreenGui = SafeAreaFrame
	end
	local FnResult = Jest.fn()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	Callback = ViewModelParentModule2
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = ScreenGui }, {
		Pill = TypedReactModule.createElement(FilterPillModule.react(), {
			viewModel = ViewModelParentModule.createChild(FilterPillModule.definition, SignalsModule.createComputed(function()
				-- upvalues: Filter (upval), Jest (upval), FnResult (copy)
				return {
					impressionsTag = "tag",
					index = 1,
					filter = Filter,
					onFilterApplied = Jest.fn(),
					onChipChanged = Jest.fn(),
					sendFilterClick = FnResult
				}
			end))(false)
		})
	}))
	
	local function _()
		-- upvalues: RenderResult (copy)
		return (RenderResult.getByTestId("--game-filter-pill--control"))
	end
	
	local ScreenGui1 = RenderResult.getByTestId("--game-filter-pill--control"):FindFirstAncestorWhichIsA("ScreenGui")
	LayOutHeadlessModule(ScreenGui1)
	v2.openScope({
		autoFocus = true,
		root = ScreenGui1,
		targets = function()
			-- upvalues: RenderResult (copy)
			return {
				(RenderResult.getByTestId("--game-filter-pill--control"))
			}
		end
	})
	DeliverSignalsModule()
	CallbackResult.advance(0.1)
	ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe((RenderResult.getByTestId("--game-filter-pill--control")))
	Callback2((RenderResult.getByTestId("--game-filter-pill--control")))
	DeliverSignalsModule()
	LayOutHeadlessModule(ScreenGui)
	DeliverSignalsModule()
	CallbackResult.advance(0.1)
	local Selection = FakeEngineInterfaceModule.getSelection()
	ExpectFunction(Selection).never.toBeNil()
	ExpectFunction(Selection.Name).toBe("us")
	ExpectFunction(Selection:IsDescendantOf(ScreenGui)).toBe(true)
	CallbackResult.advance(1)
	ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(Selection)
	FakeEngineInterfaceModule.setSelection((ScreenGui:FindFirstChild("Menu", true):FindFirstChild("uk", true)))
	DeliverSignalsModule()
	CallbackResult.advance(1)
	ExpectFunction(FakeEngineInterfaceModule.getSelection().Name).toBe("uk")
	FakeEngineInterfaceModule.setSelection(Selection)
	
	for _, value in {
		Enum.KeyCode.DPadRight,
		Enum.KeyCode.DPadLeft,
		Enum.KeyCode.DPadUp,
		Enum.KeyCode.DPadDown
	} do
		FakeEngineInterfaceModule.navigate(value)
		ExpectFunction(FakeEngineInterfaceModule.getSelection():IsDescendantOf((ScreenGui:FindFirstChild("Menu", true)))).toBe(true)
	end
	FakeEngineInterfaceModule.setSelection(Selection)
	ExpectFunction(FnResult.mock.calls[1][1]).toBe("openDropdown")
	ReactTestingLibraryModule.act(function()
		-- upvalues: FakeEngineInterfaceModule (copy), DeliverSignalsModule (upval)
		FakeEngineInterfaceModule.press(Enum.KeyCode.ButtonB)
		DeliverSignalsModule()
	end)
	DeliverSignalsModule()
	CallbackResult.advance(0.1)
	ExpectFunction(ScreenGui:FindFirstChild("Menu", true)).toBeNil()
	ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe((RenderResult.getByTestId("--game-filter-pill--control")))
	ExpectFunction(FnResult.mock.calls[2][1]).toBe("closeDropdown")
	ExpectFunction(#FnResult.mock.calls).toBe(2)
end

DescribeFunction("FilterPill Dropdown focus", function()
	-- upvalues: ItFunction (copy), runDropdown (copy)
	ItFunction("SHOULD take focus into the open menu, keep it there, and return to the control on Back", function()
		-- upvalues: runDropdown (upval)
		runDropdown(false)
	end)
	ItFunction("SHOULD take focus into the menu, hold it and close on Back when it is drawn under Foundation's shared overlay frame", function()
		-- upvalues: runDropdown (upval)
		runDropdown(true)
	end)
end)