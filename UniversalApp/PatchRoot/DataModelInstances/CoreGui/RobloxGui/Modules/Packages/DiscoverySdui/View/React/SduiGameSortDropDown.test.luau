local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local GamesPageInteractionTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.GamesPageInteractionTelemetry)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local CreateFocusManagerFunction = require(Parent.AppFocus.createFocusManager).createFocusManager
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local LayOutHeadlessModule = require(Parent.Dev.AppFocusDev.layOutHeadless)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = nil
local v2 = nil
local RenderResult = nil
local Count = 0
local v3 = nil
Jest.mock(Parent.Foundation, function()
	-- upvalues: Jest (copy), Parent (copy), v1 (ref), Count (ref)
	local RequireActualResult = Jest.requireActual(Parent.Foundation)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	local ForwardRefResult = TypedReactModule.forwardRef(function(Tbl, Ref)
		-- upvalues: v1 (upval), Count (upval), TypedReactModule (copy), RequireActualResult (copy)
		v1 = Tbl
		Count += 1
		local Copy = table.clone(Tbl)
		Copy.ref = Ref
		
		return TypedReactModule.createElement(RequireActualResult.Dropdown.Root, Copy)
	end)
	local Copy = table.clone(RequireActualResult)
	Copy.Dropdown = table.clone(RequireActualResult.Dropdown)
	Copy.Dropdown.Root = ForwardRefResult
	
	return Copy
end)
Jest.mock(Parent.AppFocus.createControlFocus, function()
	-- upvalues: Jest (copy), Parent (copy), v2 (ref)
	local RequireActualResult = Jest.requireActual(Parent.AppFocus.createControlFocus)
	
	return function()
		-- upvalues: RequireActualResult (copy), v2 (upval)
		return RequireActualResult(v2)
	end
end)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local SduiGameSortDropDownModule = require(DiscoverySdui.Mappings.SduiGameSortDropDown)
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback = nil
local v4 = nil
local Object = nil

local function _()
	-- upvalues: Object (ref)
	local FoundationOverlay = Instance.new("ScreenGui")
	FoundationOverlay.Name = "FoundationOverlay"
	FoundationOverlay.Parent = game:GetService("CoreGui")
	Object = FoundationOverlay
	
	return FoundationOverlay
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Callback (ref), v1 (ref), Count (ref), v2 (ref), Object (ref)
	ReactTestingLibraryModule.cleanup()
	
	if Callback then
		Callback()
		Callback = nil
	end
	v1 = nil
	Count = 0
	
	if v2 then
		v2.destroy()
		v2 = nil
	end
	if Object then
		Object:Destroy()
		Object = nil
	end
end)
local GameSortDropDownTest = nil

local function render(OverlayGui, Callback2: (any) -> (), Vector, p1)
	-- upvalues: Parent (copy), Callback1 (copy), GameSortDropDownTest (ref), GetSduiClientPageScopeModule (copy), SignalsModule (copy), CreateViewModelParentModule (copy), Callback (ref), SduiGameSortDropDownModule (copy), v4 (ref), v3 (ref), CountNodesModule (copy), RenderResult (ref), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local GameSortDropDownModule = require(Parent.DiscoverySdui.Components.GameSortDropDown)
	local CallbackResult = Callback1(if Vector then { viewport = Vector } else nil)
	
	if Callback2 then
		Callback2(CallbackResult)
	end
	GameSortDropDownTest = GetSduiClientPageScopeModule("GameSortDropDownTest")
	require(Parent.Games.Generated.DataStores.GamesListSortsDataStore).get().update("GamesList", {
		sorts = {
			{
				name = "top-trending",
				displayName = "Top Trending",
				gameSetTypeId = "100",
				gameSetTargetId = "7"
			},
			{
				name = "top-playing-now",
				displayName = "Top Playing",
				gameSetTypeId = "101"
			}
		}
	})
	GameSortDropDownTest.set("selectedSortId", "top-playing-now")
	local config = {
		props = SignalsModule.createSignal(p1 or {}),
		sduiContext = SignalsModule.createSignal({ configKey = "GameSortDropDownTest", appPage = "Games" })
	}
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	Callback = ViewModelParentModule2
	local Child = ViewModelParentModule.createChild(GameSortDropDownModule.definition, SignalsModule.createComputed(function(p2)
		-- upvalues: SduiGameSortDropDownModule (upval), config (copy)
		local InputsResult = SduiGameSortDropDownModule.inputs(config, p2)
		
		if InputsResult == nil then
			error("the mapping always yields inputs")
		end
		return InputsResult
	end))
	v4 = Child(false)
	v3 = CountNodesModule(function()
		-- upvalues: RenderResult (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), OverlayGui (copy), GameSortDropDownModule (copy), Child (copy)
		RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, if OverlayGui then { overlayGui = OverlayGui } else nil, {
			Dropdown = TypedReactModule.createElement(GameSortDropDownModule.react(), { viewModel = Child(false) })
		}))
	end)
	
	return CallbackResult
end

local function openMenu()
	-- upvalues: CreateFakeEngineInterfaceModule (copy), CreateFakeInputStoreModule (copy), render (copy), Object (ref), v2 (ref), CreateFocusManagerFunction (copy), RenderResult (ref), LayOutHeadlessModule (copy), DeliverSignalsModule (copy), ExpectFunction (copy), Callback2 (copy)
	local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setPreferredInput("Directional")
	FakeInputStoreModule.setLastInputMode("Focus")
	local FoundationOverlay = Instance.new("ScreenGui")
	FoundationOverlay.Name = "FoundationOverlay"
	FoundationOverlay.Parent = game:GetService("CoreGui")
	Object = FoundationOverlay
	local RenderResult1 = render(FoundationOverlay, function(p1)
		-- upvalues: v2 (upval), CreateFocusManagerFunction (upval), FakeEngineInterfaceModule (copy), CreateFakeEngineInterfaceModule (upval), FakeInputStoreModule (copy)
		v2 = CreateFocusManagerFunction({
			coreGui = FakeEngineInterfaceModule,
			playerGui = CreateFakeEngineInterfaceModule(),
			inputStore = FakeInputStoreModule,
			clock = p1.clock,
			onExperienceLeave = p1.lifecycle.onExperienceLeave
		})
	end)
	local v5 = v2
	local Object1 = Object
	
	local function control()
		-- upvalues: RenderResult (upval)
		return (RenderResult.getByTestId("--game-sort-dropdown--control"))
	end
	
	local ScreenGui = RenderResult.getByTestId("--game-sort-dropdown--control"):FindFirstAncestorWhichIsA("ScreenGui")
	LayOutHeadlessModule(ScreenGui)
	v5.openScope({
		autoFocus = true,
		root = ScreenGui,
		targets = function()
			-- upvalues: RenderResult (upval)
			return {
				(RenderResult.getByTestId("--game-sort-dropdown--control"))
			}
		end
	})
	DeliverSignalsModule()
	RenderResult1.advance(0.1)
	ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe((RenderResult.getByTestId("--game-sort-dropdown--control")))
	Callback2((RenderResult.getByTestId("--game-sort-dropdown--control")))
	DeliverSignalsModule()
	LayOutHeadlessModule(Object1)
	DeliverSignalsModule()
	RenderResult1.advance(0.1)
	
	return RenderResult1, v5, FakeEngineInterfaceModule, Object1, control
end

DescribeFunction("SduiGameSortDropDown", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), Count (ref), v3 (ref), v1 (ref), Parent (copy), v4 (ref), RenderResult (ref), Callback (ref), GetCompositionLayoutModule (copy), Callback2 (copy), ReactTestingLibraryModule (copy), GamesPageInteractionTelemetryModule (copy), openMenu (copy), DeliverSignalsModule (copy)
	ItFunction("SHOULD render the dropdown no more at mount than lua-apps' ListPicker (2) with at most 1 subscription", function()
		-- upvalues: render (upval), ExpectFunction (upval), Count (upval), v3 (upval)
		render()
		ExpectFunction(Count).toBeLessThanOrEqual(2)
		ExpectFunction(v3.effects).toBeLessThanOrEqual(1)
	end)
	ItFunction("SHOULD list the store's sorts in order with the page scope's sort selected", function()
		-- upvalues: render (upval), ExpectFunction (upval), v1 (upval)
		render()
		ExpectFunction(v1.items).toEqual({
			{ id = "top-trending", text = "Top Trending" },
			{ id = "top-playing-now", text = "Top Playing" }
		})
		ExpectFunction(v1.value).toBe("top-playing-now")
	end)
	ItFunction("SHOULD estimate its List row at the control's height: the Dropdown's wide, the Chip's at Small or narrower", function()
		-- upvalues: render (upval), Parent (upval), ExpectFunction (upval), v4 (upval), RenderResult (upval), Callback (upval)
		render(nil, nil, Vector2.new(1280, 900))
		local Tokens = require(Parent.DesignTokens.getStore)().getTokens(false)
		ExpectFunction(v4.estimatedListHeight(false)).toBe(Tokens.Size.Size_1000)
		RenderResult.unmount()
		
		if Callback then
			Callback()
			Callback = nil
		end
		render(nil, nil, Vector2.new(500, 900))
		ExpectFunction(v4.estimatedListHeight(false)).toBe(Tokens.Size.Size_800)
	end)
	ItFunction("SHOULD cap the wide menu at half the viewport height", function()
		-- upvalues: render (upval), ExpectFunction (upval), v1 (upval)
		render(nil, nil, Vector2.new(1280, 900))
		ExpectFunction(v1.maxHeight).toBeCloseTo(450, 3)
	end)
	ItFunction("SHOULD clamp the Dropdown's width to the viewport less the shell margins", function()
		-- upvalues: render (upval), GetCompositionLayoutModule (upval), ExpectFunction (upval), v1 (upval), RenderResult (upval), Callback (upval)
		render(nil, nil, Vector2.new(800, 900), { size = UDim2.fromOffset(2000, 40) })
		ExpectFunction(v1.width).toEqual(UDim.new(0, 800 - 2 * GetCompositionLayoutModule().getLayout(false).margin))
		RenderResult.unmount()
		
		if Callback then
			Callback()
			Callback = nil
		end
		render(nil, nil, Vector2.new(800, 900), { size = UDim2.fromOffset(200, 40) })
		ExpectFunction(v1.width).toEqual(UDim.new(0, 200))
	end)
	ItFunction("SHOULD draw a Chip with the selected sort at Small or narrower, and open the sort Sheet from it", function()
		-- upvalues: render (upval), ExpectFunction (upval), v1 (upval), RenderResult (upval), Callback2 (upval)
		local RenderResult1 = render(nil, nil, Vector2.new(500, 900))
		ExpectFunction(v1).toBeNil()
		local GameSortDropdownControlByTestId = RenderResult.getByTestId("--game-sort-dropdown--control")
		ExpectFunction(RenderResult.getByText("Top Playing")).never.toBeNil()
		Callback2(GameSortDropdownControlByTestId)
		Callback2(GameSortDropdownControlByTestId)
		local List = {}
		
		for _, call in RenderResult1.calls do
			if call.method == "showSheet" then
				table.insert(List, call)
			end
		end
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].arguments[1].route).toBe("GameSortMenuPeek")
		local Argument = List[1].arguments[4]
		ExpectFunction(Argument.items(false)).toEqual({
			{ id = "top-trending", text = "Top Trending" },
			{ id = "top-playing-now", text = "Top Playing" }
		})
		ExpectFunction(Argument.selectedSortId(false)).toBe("top-playing-now")
		ExpectFunction(#RenderResult1.recorded.telemetry).toBe(0)
		Argument.onItemChanged("top-trending")
		ExpectFunction(#RenderResult1.recorded.telemetry).toBe(1)
		ExpectFunction(RenderResult1.recorded.navigations[1].route).toBe("GamesList")
		ExpectFunction(RenderResult1.recorded.navigations[1].routeParameters.sortId).toBe("top-trending")
	end)
	ItFunction("SHOULD hand the Sheet getters, so sorts that load after the press reach it", function()
		-- upvalues: render (upval), RenderResult (upval), Callback2 (upval), ReactTestingLibraryModule (upval), Parent (upval), ExpectFunction (upval)
		local RenderResult1 = render(nil, nil, Vector2.new(500, 900))
		Callback2((RenderResult.getByTestId("--game-sort-dropdown--control")))
		local Argument = nil
		
		for _, call in RenderResult1.calls do
			if call.method == "showSheet" then
				Argument = call.arguments[4]
			end
		end
		ReactTestingLibraryModule.act(function()
			-- upvalues: Parent (upval)
			require(Parent.Games.Generated.DataStores.GamesListSortsDataStore).get().update("GamesList", {
				sorts = {
					{
						name = "later",
						displayName = "Later",
						gameSetTypeId = "300"
					}
				}
			})
		end)
		ExpectFunction(Argument.items(false)).toEqual({ { id = "later", text = "Later" } })
	end)
	ItFunction("SHOULD report the filter change and replace the page with the picked sort's GamesList page", function()
		-- upvalues: render (upval), ReactTestingLibraryModule (upval), v1 (upval), ExpectFunction (upval), GamesPageInteractionTelemetryModule (upval)
		local RenderResult = render()
		ReactTestingLibraryModule.act(function()
			-- upvalues: v1 (upval)
			v1.onItemChanged("top-trending")
		end)
		ExpectFunction(RenderResult.recorded.navigations).toEqual({
			{
				method = "replace",
				route = "GamesList",
				routeParameters = { sortId = "top-trending", pageContext = "Games" }
			}
		})
		ExpectFunction(#RenderResult.recorded.telemetry).toBe(1)
		ExpectFunction(RenderResult.recorded.telemetry[1].config.eventName).toBe(GamesPageInteractionTelemetryModule.eventNames.gamesPageInteraction)
		ExpectFunction(RenderResult.recorded.telemetry[1].data).toEqual(ExpectFunction.objectContaining({
			eventContext = "SFMenu",
			customFields = {
				aType = "touch",
				aValue = "100",
				gameSetTargetId = "7",
				pos = 1
			}
		}))
	end)
	ItFunction("SHOULD take focus into the open menu, keep it there, and return to the control on Back", function()
		-- upvalues: openMenu (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval)
		local OpenMenuResult, _, OpenMenuResult3, OpenMenuResult4, OpenMenuResult5 = openMenu()
		local Selection = OpenMenuResult3.getSelection()
		ExpectFunction(Selection).never.toBeNil()
		ExpectFunction(Selection.Name).toBe("top-playing-now")
		ExpectFunction(Selection:IsDescendantOf(OpenMenuResult4)).toBe(true)
		OpenMenuResult.advance(1)
		ExpectFunction(OpenMenuResult3.getSelection()).toBe(Selection)
		ExpectFunction(Selection:FindFirstAncestor("Content").SelectionBehaviorDown).toBe(Enum.SelectionBehavior.Stop)
		ReactTestingLibraryModule.act(function()
			-- upvalues: OpenMenuResult3 (copy), DeliverSignalsModule (upval)
			OpenMenuResult3.press(Enum.KeyCode.ButtonB)
			DeliverSignalsModule()
		end)
		DeliverSignalsModule()
		OpenMenuResult.advance(0.1)
		ExpectFunction(OpenMenuResult4:FindFirstChild("Menu")).toBeNil()
		ExpectFunction(OpenMenuResult3.getSelection()).toBe(OpenMenuResult5())
	end)
	ItFunction("SHOULD keep the selection on the row a D-pad move lands on", function()
		-- upvalues: openMenu (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local OpenMenuResult, _, OpenMenuResult3, OpenMenuResult4 = openMenu()
		OpenMenuResult3.setSelection((OpenMenuResult4:FindFirstChild("top-trending", true)))
		DeliverSignalsModule()
		OpenMenuResult.advance(1)
		ExpectFunction(OpenMenuResult3.getSelection().Name).toBe("top-trending")
	end)
end)