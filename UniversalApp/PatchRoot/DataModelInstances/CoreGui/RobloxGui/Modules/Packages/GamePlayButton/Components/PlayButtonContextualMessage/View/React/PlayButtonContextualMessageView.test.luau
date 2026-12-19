local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsReactModule = require(Parent.SignalsReact)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local PlayButtonContextualMessageModule = require(GamePlayButton.Components.PlayButtonContextualMessage)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function mountMessage()
	-- upvalues: CreateViewModelParentModule (copy), List (copy), SignalsReactModule (copy), TypedReactModule (copy), CountNodesModule (copy), PlayButtonContextualMessageModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	local Subscriptions = 0
	local UseSignalStateFunction = SignalsReactModule.useSignalState
	
	function SignalsReactModule.useSignalState(...)
		-- upvalues: TypedReactModule (upval), Subscriptions (ref), UseSignalStateFunction (copy)
		local UseRefResult = TypedReactModule.useRef(false)
		
		if not UseRefResult.current then
			UseRefResult.current = true
			Subscriptions += 1
		end
		return UseSignalStateFunction(...)
	end
	
	local config = { signals = 0, computeds = 0, effects = 0 }
	local Success, Result = pcall(function()
		-- upvalues: config (ref), CountNodesModule (upval), ViewModelParentModule (copy), PlayButtonContextualMessageModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
		config = CountNodesModule(function()
			-- upvalues: ViewModelParentModule (upval), PlayButtonContextualMessageModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Message = TypedReactModule.createElement(PlayButtonContextualMessageModule.react(), {
					viewModel = ViewModelParentModule.createChild(PlayButtonContextualMessageModule.definition, function()
						return {
							universeId = "1",
							fetchDelaySec = 0,
							pageContext = "Home"
						}
					end)()
				})
			}))
		end)
	end)
	SignalsReactModule.useSignalState = UseSignalStateFunction
	
	if not Success then
		error(Result, 0)
	end
	return {
		subscriptions = Subscriptions,
		computeds = config.computeds,
		effects = config.effects
	}
end

ItFunction("SHOULD cost no more subscriptions (22) and effects (42) per mounted message than lua-apps' hooks", function()
	-- upvalues: Callback (copy), Parent (copy), mountMessage (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	Callback(nil, {})
	require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", { isPlayable = false, playabilityStatus = "GameUnapproved" })
	require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10", maxPlayers = 10 })
	mountMessage()
	ReactTestingLibraryModule.cleanup()
	local MountMessageResult = mountMessage()
	ExpectFunction(MountMessageResult.subscriptions).toBeGreaterThan(0)
	ExpectFunction(MountMessageResult.subscriptions).toBeLessThanOrEqual(22)
	ExpectFunction(MountMessageResult.effects).toBeLessThanOrEqual(42)
	ExpectFunction(MountMessageResult.computeds).toBeLessThanOrEqual(5)
	ExpectFunction(MountMessageResult.effects).toBeLessThanOrEqual(8)
end)