local Parent = script:FindFirstAncestor("MockSduiPage").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.AdaptivityDev.createFakeInputStore)()
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local HoverCoordinatorModule = require(Parent.AppFocus.HoverCoordinator)
local PlayIntentTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.PlayIntentTelemetry)
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local BoundTileModule = require(Parent.Tile.Components.BoundTile)
local SignalsModule = require(Parent.Signals)
local Copy = table.clone(AllOnHostFlagsModule(DefaultHostFlagsModule()))
Copy.FFlagLuaAppEnableStratusStreamingTestOnly = false
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function installHost(p1, p2)
	-- upvalues: Copy (copy), Callback (copy), Parent (copy)
	local Copy1 = table.clone(p2 or {})
	Copy1.flags = Copy
	local CallbackResult = Callback(p1, Copy1)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	
	return CallbackResult
end

local v2 = nil
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function gameTileConfig(List)
	-- upvalues: Jest (copy)
	local Props = {
		universeId = "4924922222",
		placeId = "13822889",
		titleText = "Brookhaven",
		ratingText = "92%",
		playerCount = 12345
	}
	
	for i, value in List do
		Props[i] = value
	end
	return {
		__isClientBinding = true,
		componentType = "GameTile",
		props = Props,
		analyticsContext = { setLocalAnalyticsData = Jest.fn() }
	}
end

local function createSduiContext()
	-- upvalues: Jest (copy)
	return {
		appPage = "Home",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
end

local function tree(List1, SduiContext)
	-- upvalues: TypedReactModule (copy), CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), ChildNodeFunction (copy), SduiNodeModule (copy), FoundationModule (copy)
	local config = {
		Layout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}
	
	for LayoutOrder, Config in List1 do
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		config[`Tile{LayoutOrder}`] = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(150, 250),
			LayoutOrder = LayoutOrder
		}, {
			Node = TypedReactModule.createElement(SduiNodeModule, {
				node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
					config = Config,
					sduiContext = SduiContext,
					extraLocalProps = { layoutOrder = LayoutOrder },
					debugName = `Tile{LayoutOrder}`
				})))(false)
			})
		})
	end
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromOffset(800, 300) }, config)
	})
end

local LocaleTables = { ["en-us"] = {} }

for _, value in {
	"Common.VisitGame.Label.Play",
	"Feature.ExperienceDetails.PlayButtonText.Play"
} do
	LocaleTables["en-us"][value] = value
end
local function render(p1, SduiContext)
	-- upvalues: v2 (ref), installHost (copy), LocaleTables (copy), ReactTestingLibraryModule (copy), tree (copy)
	v2 = installHost({ viewport = Vector2.new(800, 600) }, { localeTables = LocaleTables })
	
	return ReactTestingLibraryModule.render(tree(p1, SduiContext))
end

DescribeFunction("SduiGameTile", function()
	-- upvalues: ItFunction (copy), render (copy), gameTileConfig (copy), createSduiContext (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), HoverCoordinatorModule (copy), Parent (copy), Jest (copy), Callback1 (copy), v2 (ref), TypedReactModule (copy), FoundationModule (copy), installHost (copy), CreateViewModelParentModule (copy), BoundTileModule (copy), SignalsModule (copy), DeliverSignalsModule (copy), PlayIntentTelemetryModule (copy)
	ItFunction("SHOULD hover one tile at a time through HoverCoordinator and show its age rating", function()
		-- upvalues: render (upval), gameTileConfig (upval), createSduiContext (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), HoverCoordinatorModule (upval)
		local RenderResult = render({
			gameTileConfig({
				enableLegacyHoverState = true,
				ageRatingText = "Maturity: Mild"
			}),
			(gameTileConfig({}))
		}, (createSduiContext()))
		local SduiGameTileAllByTestId = RenderResult.getAllByTestId("--sdui-game-tile")
		ExpectFunction(#SduiGameTileAllByTestId).toBe(2)
		ExpectFunction(RenderResult.queryByText("Maturity: Mild")).toBeNil()
		ReactTestingLibraryModule.fireEvent.mouseEnter(SduiGameTileAllByTestId[1])
		ExpectFunction(HoverCoordinatorModule.get().getHoveredKey(false)).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Maturity: Mild")).never.toBeNil()
		ReactTestingLibraryModule.fireEvent.mouseEnter(SduiGameTileAllByTestId[2])
		ExpectFunction(RenderResult.queryByText("Maturity: Mild")).toBeNil()
	end)
	ItFunction("SHOULD show the rating and the player count abbreviated in the user's locale", function()
		-- upvalues: Parent (upval), render (upval), gameTileConfig (upval), createSduiContext (upval), ExpectFunction (upval)
		local NumberLocalizationModule = require(Parent.Localization.NumberLocalization)
		local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
		local RenderResult = render({
			gameTileConfig({}),
			(gameTileConfig({ playerCount = -1, ratingText = "88%" }))
		}, (createSduiContext()))
		local LocaleId = GetLocalizationStoreFunction().getLocaleId(false)
		ExpectFunction(RenderResult.getByText("92%")).toBeDefined()
		ExpectFunction(RenderResult.getByText(NumberLocalizationModule.abbreviate(12345, LocaleId))).toBeDefined()
		ExpectFunction(RenderResult.getByText("88%")).toBeDefined()
		ExpectFunction(RenderResult.getByText("--")).toBeDefined()
	end)
	ItFunction("SHOULD draw footerTrailingComponent with the footer only on the tile that gets it", function()
		-- upvalues: gameTileConfig (upval), Jest (upval), render (upval), createSduiContext (upval), ExpectFunction (upval)
		local GameTileConfigResult = gameTileConfig({})
		GameTileConfigResult.nestedComponentConfigs = {
			footerTrailingComponent = {
				__isClientBinding = true,
				componentType = "Badge",
				props = { text = "Trailing" },
				analyticsContext = { setLocalAnalyticsData = Jest.fn() }
			}
		}
		local RenderResult = render({ GameTileConfigResult, (gameTileConfig({})) }, (createSduiContext()))
		ExpectFunction(#RenderResult.getAllByText("Trailing")).toBe(1)
		ExpectFunction(#RenderResult.getAllByText("92%")).toBe(2)
	end)
	ItFunction("SHOULD report GameTileActivated and run OpenGameDetails for the game on press", function()
		-- upvalues: createSduiContext (upval), render (upval), gameTileConfig (upval), Callback1 (upval), ExpectFunction (upval), v2 (upval)
		local SduiContext = createSduiContext()
		Callback1(render({ (gameTileConfig({})) }, SduiContext).getByTestId("--sdui-game-tile"))
		local ReportCounter = SduiContext.dependencies.logger.reportCounter
		ExpectFunction(ReportCounter).toHaveBeenCalledWith("GameTileActivated", { name = "Pointer" }, true)
		ExpectFunction(ReportCounter).toHaveBeenCalledWith("GameTileActivatedExecuteCallback", { name = "Pointer" }, true)
		ExpectFunction(#v2.recorded.navigations).toBe(1)
		ExpectFunction(v2.recorded.navigations[1].route).toBe("ExperienceDetail")
		ExpectFunction(v2.recorded.navigations[1].routeParameters.universeId).toBe("4924922222")
		ExpectFunction(SduiContext.dependencies.logger.reportError).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report FailedToExecuteAction when onActivated errors", function()
		-- upvalues: createSduiContext (upval), render (upval), gameTileConfig (upval), Callback1 (upval), ExpectFunction (upval), v2 (upval)
		local SduiContext = createSduiContext()
		Callback1(render({
			(gameTileConfig({
				onActivated = function()
					error("boom")
				end
			}))
		}, SduiContext).getByTestId("--sdui-game-tile"))
		local ReportError = SduiContext.dependencies.logger.reportError
		ExpectFunction(ReportError).toHaveBeenCalledTimes(1)
		local Call = ReportError.mock.calls[1]
		ExpectFunction(Call[1]).toBe("FailedToExecuteAction")
		ExpectFunction(Call[2].componentType).toBe("GameTile")
		ExpectFunction(Call[2].name).toBe("Pointer")
		ExpectFunction((string.find(Call[2].message, "Error executing GameTile.onActivated error: '", 1, true))).toBe(1)
		ExpectFunction((string.find(Call[2].message, "boom", 1, true))).never.toBeNil()
		ExpectFunction(Call[3]).toBe("Home")
		ExpectFunction(v2.recorded.navigations).toEqual({})
	end)
	
	local function _()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval)
		return TypedReactModule.createElement(FoundationModule.Text, { Text = "focus-nav", tag = "auto-xy" })
	end
	
	ItFunction("SHOULD render the server's focusNavigationActionsComponent in the Tile", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), BoundTileModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		installHost({ viewport = Vector2.new(800, 600) })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ExpectFunction(ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Tile = TypedReactModule.createElement(BoundTileModule.react(), {
				viewModel = ViewModelParentModule.createChild(BoundTileModule.definition, (SignalsModule.createSignal({ titleText = "Tile" })))(),
				focusNavigationActionsComponent = TypedReactModule.createElement(FoundationModule.Text, { Text = "focus-nav", tag = "auto-xy" })
			})
		})).queryByText("focus-nav")).never.toBeNil()
		ReactTestingLibraryModule.cleanup()
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD render the server's focusNavigationActionsComponent once the GameTile is selected", function()
		-- upvalues: Jest (upval), render (upval), gameTileConfig (upval), createSduiContext (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval)
		local RenderResult = render({
			(gameTileConfig({
				focusNavigationActionsComponent = {
					__isClientBinding = true,
					componentType = "Text",
					props = { text = "focus-nav" },
					analyticsContext = { setLocalAnalyticsData = Jest.fn() }
				}
			}))
		}, (createSduiContext()))
		ExpectFunction(RenderResult.queryByText("focus-nav")).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: RenderResult (copy)
			game:GetService("GuiService").SelectedObject = RenderResult.getByTestId("--sdui-game-tile")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(RenderResult.queryByText("focus-nav")).never.toBeNil()
	end)
	ItFunction("SHOULD mount one PlayButton while hovered and launch once from its press", function()
		-- upvalues: createSduiContext (upval), render (upval), gameTileConfig (upval), Parent (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Callback1 (upval), v2 (upval), PlayIntentTelemetryModule (upval)
		local RenderResult = render({ (gameTileConfig({})) }, (createSduiContext()))
		require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("4924922222", { rootPlaceId = "13822889" })
		local SduiGameTileByTestId = RenderResult.getByTestId("--sdui-game-tile")
		
		local function _()
			-- upvalues: RenderResult (copy)
			return RenderResult.queryAllByText("Common.VisitGame.Label.Play")
		end
		
		ExpectFunction(#RenderResult.queryAllByText("Common.VisitGame.Label.Play")).toBe(0)
		ReactTestingLibraryModule.fireEvent.mouseEnter(SduiGameTileByTestId)
		ExpectFunction(#RenderResult.queryAllByText("Common.VisitGame.Label.Play")).toBe(1)
		ReactTestingLibraryModule.fireEvent.mouseLeave(SduiGameTileByTestId)
		ExpectFunction(#RenderResult.queryAllByText("Common.VisitGame.Label.Play")).toBe(0)
		ReactTestingLibraryModule.fireEvent.mouseEnter(SduiGameTileByTestId)
		Callback1(RenderResult.queryAllByText("Common.VisitGame.Label.Play")[1])
		local Arguments = {}
		
		for _, call in v2.calls do
			if call.hostInterface == "launch" then
				table.insert(Arguments, call.arguments[1])
			end
		end
		ExpectFunction(Arguments).toEqual({ 13822889 })
		local Count = 0
		
		for _, value in v2.recorded.telemetry do
			if value.config.eventName == PlayIntentTelemetryModule.eventNames.gamePlayIntent then
				Count += 1
				ExpectFunction(value.data.eventContext).toBe("ExperienceTile")
			end
		end
		ExpectFunction(Count).toBe(1)
		ExpectFunction(#RenderResult.queryAllByText("Common.VisitGame.Label.Play")).toBe(0)
	end)
end)