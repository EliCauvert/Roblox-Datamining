local Parent = script:FindFirstAncestor("GameTileDev").Parent.Parent

return function(p1)
	-- upvalues: Parent (copy)
	local Jest = p1.jest
	local v1 = nil
	Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
		-- upvalues: Jest (copy), Parent (upval), v1 (ref)
		local RequireActualResult = Jest.requireActual(Parent.Adaptivity.Input.getInputStore)
		
		return function()
			-- upvalues: v1 (upval), RequireActualResult (copy)
			return v1 or RequireActualResult()
		end
	end)
	local FocusManager = nil
	Jest.mock(Parent.AppFocus.createFocusManager, function()
		-- upvalues: Jest (copy), Parent (upval), FocusManager (ref)
		local RequireActualResult = Jest.requireActual(Parent.AppFocus.createFocusManager)
		local Copy = table.clone(RequireActualResult)
		
		function Copy.getFocusManager()
			-- upvalues: FocusManager (upval), RequireActualResult (copy)
			return FocusManager or RequireActualResult.getFocusManager()
		end
		
		return Copy
	end)
	local CreateFocusManagerFunction = require(Parent.AppFocus.createFocusManager).createFocusManager
	local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
	local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
	local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
	local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
	local GameTileModule = require(Parent.GameTile.Components.GameTile)
	local AfterAllFunction: (any) -> () = p1.afterAll
	local AfterEachFunction: (any) -> () = p1.afterEach
	local List = {}
	AfterEachFunction(function()
		-- upvalues: List (copy), v1 (ref), FocusManager (ref)
		for i = #List, 1, -1 do
			List[i]()
		end
		table.clear(List)
		v1 = nil
		FocusManager = nil
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (copy)
		Jest.restoreAllMocks()
	end)
	local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
	
	local function tileInputs(p2)
		local config = { universeId = "1", placeId = "2", appPage = "Charts" }
		local P2 = p2 or {}
		for i, value in P2 do
			config[i] = value
		end
		return config
	end
	
	local function create(Callback, p3)
		-- upvalues: CreateViewModelParentModule (copy), List (copy), GameTileModule (copy)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(p3)
		table.insert(List, ViewModelParentModule2)
		
		return ViewModelParentModule.createChild(GameTileModule.definition, if type(Callback) == "function" then Callback else function()
			-- upvalues: Callback (copy)
			return Callback
		end)(), ViewModelParentModule2
	end
	
	local function selectedTileOf(Callback1, p3, p4)
		-- upvalues: Callback (copy), List (copy), Parent (upval), CreateFakeInputStoreModule (copy), v1 (ref), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerFunction (copy), FocusManager (ref), tileInputs (copy), create (copy)
		local CallbackResult, CallbackResult2 = Callback(nil, nil)
		table.insert(List, CallbackResult2.destroy)
		require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", { isPlayable = true })
		require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10", maxPlayers = 10 })
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputMode("Focus")
		v1 = FakeInputStoreModule
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		local FocusManager1 = CreateFocusManagerFunction({
			coreGui = FakeEngineInterfaceModule,
			playerGui = CreateFakeEngineInterfaceModule(),
			inputStore = FakeInputStoreModule,
			clock = CallbackResult.clock,
			onExperienceLeave = CallbackResult.lifecycle.onExperienceLeave
		})
		FocusManager = FocusManager1
		local Folder = Instance.new("Folder")
		Folder.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.BackgroundTransparency = 1
		Frame.Parent = Folder
		local Frame1 = Instance.new("Frame")
		Frame1.BackgroundTransparency = 1
		Frame1.Selectable = true
		Frame1.Size = UDim2.fromOffset(10, 10)
		Frame1.Parent = Frame
		table.insert(List, function()
			-- upvalues: FocusManager1 (copy), Folder (copy)
			FocusManager1.destroy()
			Folder:Destroy()
		end)
		FocusManager1.openScope({
			autoFocus = true,
			root = Frame,
			targets = function()
				-- upvalues: Frame1 (copy)
				return { Frame1 }
			end
		}).focus(Frame1)
		
		local function currentInputs(p5)
			-- upvalues: Callback1 (copy), tileInputs (upval)
			local config = {
				holdGamePlayIntent = function()
					return { eventContext = "HoldToPlayLauncher" }
				end
			}
			local CallbackResult = (if type(Callback1) == "function" then Callback1(p5) else Callback1) or {}
			for i, value in CallbackResult do
				config[i] = value
			end
			return (tileInputs(config))
		end
		
		local CreateResult = create(if p4 then currentInputs else currentInputs(), p3)
		CreateResult.onGuiObjectChanged(Frame1)
		CreateResult.onSelectionGained()
		
		return CallbackResult, CreateResult, FakeEngineInterfaceModule
	end
	
	return {
		UNIVERSE_ID = "1",
		ROOT_PLACE_ID = "10",
		disposers = List,
		installHost = function(p5)
			-- upvalues: Callback (copy), List (copy)
			local CallbackResult, CallbackResult2 = Callback(nil, p5)
			table.insert(List, CallbackResult2.destroy)
			
			return CallbackResult
		end,
		installHostWithDisplay = Callback,
		tileInputs = tileInputs,
		create = create,
		launches = function(p5)
			local List = {}
			
			for _, call in p5.calls do
				if call.hostInterface == "launch" then
					table.insert(List, call.arguments)
				end
			end
			return List
		end,
		events = function(p6, EventName)
			local List = {}
			
			for _, value in p6.recorded.telemetry do
				if value.config.eventName == EventName then
					table.insert(List, value)
				end
			end
			return List
		end,
		selectedTile = function(p7, p8)
			-- upvalues: selectedTileOf (copy)
			return selectedTileOf(p7, p8, false)
		end,
		selectedTileLive = function(p7, p8)
			-- upvalues: selectedTileOf (copy)
			return selectedTileOf(p7, p8, true)
		end,
		setFocusManager = function(Value)
			-- upvalues: FocusManager (ref)
			FocusManager = Value
		end
	}
end