local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CollectionService = game:GetService("CollectionService")
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local TwoByOneTileTypeModule = require(script.Parent.twoByOneTileType)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CreateVideoPlaybackCoordinatorModule = require(Parent.VideoAutoplay.createVideoPlaybackCoordinator)
local VideoAutoplayTagsModule = require(Parent.VideoAutoplay.VideoAutoplayTags)
local DiscoveryAnalyticsRequestsModule = require(Parent.DiscoveryAnalytics.Generated.DiscoveryAnalyticsRequests)
local GameTileOverflowMenuTelemetryModule = require(Parent.GameTile.Generated.GameTileOverflowMenuTelemetry)
local SponsoredTwoByOneTileModule = require(Components.SponsoredTwoByOneTile)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallHostFunction = v1.installHost
local LaunchesFunction = v1.launches
local EventsFunction = v1.events
local EventNames = require(Parent.SponsoredTile.Generated.TwoByOneTileTelemetry).eventNames
local Frozen = table.freeze({})

local function tileInputs(Overrides)
	-- upvalues: Jest (copy), TwoByOneTileTypeModule (copy), Frozen (copy)
	local config = {
		contentType = "Game",
		universeId = "100",
		rootPlaceId = "200",
		collectionId = "sort-1",
		appPage = "Home",
		nativeAdData = "ad-1",
		titleText = "Sponsored Game",
		ctaText = "Play now",
		hasOverflowMenu = true,
		hasHiddenState = true,
		onOpenGameDetails = Jest.fn(),
		triggerFeedback = Jest.fn(),
		gamePlayIntent = function()
			-- upvalues: TwoByOneTileTypeModule (upval)
			return {
				eventContext = "ExperienceTile",
				placeId = "200",
				rootPlaceId = "200",
				sortIndex = "1",
				sortEntryIndex = "1",
				gameSetTypeId = "sort-1",
				pageName = "Home",
				nativeAdData = "ad-1",
				tileType = TwoByOneTileTypeModule
			}
		end
	}
	local Overrides1 = Overrides or {}
	for i, value in Overrides1 do
		config[i] = if value == Frozen then nil else value
	end
	return config
end

local function _(p1, p2)
	-- upvalues: CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(p2)
	table.insert(v1.disposers, ViewModelParentModule2)
	
	return ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
		-- upvalues: p1 (copy)
		return p1
	end)()
end

local function createInShell(p1, p2)
	-- upvalues: v1 (copy), Parent (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateViewModelParentModule (copy), SponsoredTwoByOneTileModule (copy)
	local InstallHostWithDisplayResult, InstallHostWithDisplayResult2 = v1.installHostWithDisplay(nil)
	InstallHostWithDisplayResult.respond(function()
		return { ok = true, status = 200, body = "", headers = {} }
	end)
	require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("100", { isPlayable = true })
	require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("100", { rootPlaceId = "200", maxPlayers = 10 })
	local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = InstallHostWithDisplayResult2
	})
	table.insert(v1.disposers, function()
		-- upvalues: AppShellModule (copy), InstallHostWithDisplayResult2 (copy)
		AppShellModule.destroy()
		InstallHostWithDisplayResult2.destroy()
	end)
	local config = { tethered = AppShellModule.tethered }
	local P4 = p2 or {}
	for i, value in P4 do
		config[i] = value
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(config)
	table.insert(v1.disposers, ViewModelParentModule2)
	
	return ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
		-- upvalues: p1 (copy)
		return p1
	end)(), InstallHostWithDisplayResult
end

local function createLive(p3)
	-- upvalues: SignalsModule (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), tileInputs (copy)
	local Signal, Signal2 = SignalsModule.createSignal(p3)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(v1.disposers, ViewModelParentModule2)
	
	return ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function(p4)
		-- upvalues: Signal (copy)
		return Signal(p4)
	end)(), function(p4)
		-- upvalues: Signal2 (copy), tileInputs (upval)
		Signal2((tileInputs(p4)))
	end
end

local function installHostWithPlayableGame()
	-- upvalues: InstallHostFunction (copy), Parent (copy)
	local InstallHostResult = InstallHostFunction()
	InstallHostResult.respond(function()
		return { ok = true, status = 200, body = "", headers = {} }
	end)
	require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("100", { isPlayable = true })
	require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("100", { rootPlaceId = "200", maxPlayers = 10 })
	
	return InstallHostResult
end

local function fakeEvent()
	local List = {}
	
	return {
		Connect = function(_, Value)
			-- upvalues: List (copy)
			table.insert(List, Value)
			
			return {
				Disconnect = function()
					-- upvalues: List (upval), Value (copy)
					table.remove(List, table.find(List, Value))
				end
			}
		end,
		Fire = function(_, ...)
			-- upvalues: List (copy)
			for _, value in table.clone(List) do
				value(...)
			end
		end
	}
end

local function fakeTouchTarget()
	-- upvalues: fakeEvent (copy)
	local FakeEventResult = fakeEvent()
	local config = {
		TouchLongPress = fakeEvent(),
		GuiState = Enum.GuiState.Idle,
		GetPropertyChangedSignal = function()
			-- upvalues: FakeEventResult (copy)
			return FakeEventResult
		end
	}
	
	function config.release()
		-- upvalues: config (copy), FakeEventResult (copy)
		config.GuiState = Enum.GuiState.Idle
		FakeEventResult:Fire()
	end
	
	return config
end

local function transportUrls(p3)
	local List = {}
	
	for _, call in p3.calls do
		if call.hostInterface == "transport" then
			table.insert(List, call.arguments[1].url)
		end
	end
	return List
end

local function sponsoredClickUrls(p4): number
	-- upvalues: DiscoveryAnalyticsRequestsModule (copy), transportUrls (copy)
	local Path = DiscoveryAnalyticsRequestsModule.definitions.RecordSponsoredGameClick.path
	local Count = 0
	
	for _, value in transportUrls(p4) do
		if string.sub(value, -#Path) == Path then
			Count += 1
		end
	end
	return Count
end

local _ = function(p5): number
	local Count = 0
	
	for _, call in p5.calls do
		if call.hostInterface == "session" then
			Count += 1
		end
	end
	return Count
end

local function counterNames(p6)
	local EventNames = {}
	
	for _, value in p6.recorded.telemetry do
		if value.method == "LogCounter" then
			table.insert(EventNames, value.config.eventName)
		end
	end
	return EventNames
end

DescribeFunction("SponsoredTwoByOneTile destination", function()
	-- upvalues: ItFunction (copy), installHostWithPlayableGame (copy), tileInputs (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), ExpectFunction (copy), createLive (copy), Parent (copy), TelemetrySinkCheckModule (copy), LaunchesFunction (copy)
	ItFunction("SHOULD draw nothing when the tile has nowhere to lead", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), ExpectFunction (upval)
		for _, value in {
			{
				name = "a game with universe 0",
				overrides = { universeId = "0" }
			},
			{
				name = "a game with no universe",
				overrides = { universeId = "" }
			},
			{
				name = "an AdLink with no URL",
				overrides = { contentType = "AdLink", clickoutUrl = "" }
			},
			{
				name = "an unknown content type",
				overrides = { contentType = "Video" }
			}
		} do
			local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
			local TileInputsResult = tileInputs(value.overrides)
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
			table.insert(v1.disposers, ViewModelParentModule2)
			ExpectFunction(ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
				-- upvalues: TileInputsResult (copy)
				return TileInputsResult
			end)().isShown(false)).toBe(false)
			ExpectFunction(InstallHostWithPlayableGameResult.takeReportedErrors()).toEqual({})
		end
	end)
	ItFunction("SHOULD join the new game after the universe changes", function()
		-- upvalues: installHostWithPlayableGame (upval), createLive (upval), tileInputs (upval), Parent (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval), LaunchesFunction (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		local Live, Live2 = createLive((tileInputs()))
		require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("101", { isPlayable = true })
		require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("101", { rootPlaceId = "201", maxPlayers = 10 })
		Live2({ universeId = "101", rootPlaceId = "201" })
		TelemetrySinkCheckModule.markInput()
		Live.onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(LaunchesFunction(InstallHostWithPlayableGameResult)[1][1]).toBe((tonumber("201")))
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(1)
	end)
	ItFunction("SHOULD draw a game with a universe and an AdLink with a URL", function()
		-- upvalues: installHostWithPlayableGame (upval), ExpectFunction (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval)
		installHostWithPlayableGame()
		local TileInputsResult = tileInputs()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		ExpectFunction(ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)().isShown(false)).toBe(true)
		local TileInputsResult1 = tileInputs({
			contentType = "AdLink",
			universeId = "",
			clickoutUrl = "https://example.com/offer"
		})
		local ViewModelParentModule1, ViewModelParentModule2_1 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2_1)
		ExpectFunction(ViewModelParentModule1.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult1 (copy)
			return TileInputsResult1
		end)().isShown(false)).toBe(true)
	end)
end)
DescribeFunction("SponsoredTwoByOneTile presses", function()
	-- upvalues: ItFunction (copy), installHostWithPlayableGame (copy), tileInputs (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), TelemetrySinkCheckModule (copy), ExpectFunction (copy), LaunchesFunction (copy), counterNames (copy), EventNames (copy), Jest (copy), sponsoredClickUrls (copy), EventsFunction (copy), TwoByOneTileTypeModule (copy), transportUrls (copy), fakeTouchTarget (copy), SignalsModule (copy), createInShell (copy), Parent (copy)
	ItFunction("SHOULD join the game on a tile press and count Activated and GameJoinInitiated", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval), LaunchesFunction (upval), counterNames (upval), EventNames (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		local TileInputsResult = tileInputs()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v2 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		TelemetrySinkCheckModule.markInput()
		v2.onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(1)
		ExpectFunction((counterNames(InstallHostWithPlayableGameResult))).toEqual({
			EventNames.TwoByOneTileActivated,
			EventNames.TwoByOneTileGameJoinInitiated
		})
	end)
	ItFunction("SHOULD open game details from the call-to-action of a game tile, and not join", function()
		-- upvalues: installHostWithPlayableGame (upval), Jest (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval), LaunchesFunction (upval), counterNames (upval), EventNames (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		local FnResult = Jest.fn()
		local TileInputsResult = tileInputs({ onOpenGameDetails = FnResult })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v2 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		TelemetrySinkCheckModule.markInput()
		v2.onCtaActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(0)
		ExpectFunction((counterNames(InstallHostWithPlayableGameResult))).toEqual({
			EventNames.TwoByOneTileCtaActivated,
			EventNames.TwoByOneTileViewGameDetailsActivated
		})
	end)
	ItFunction("SHOULD record the click and send adClickout when an AdLink tile or its call-to-action is pressed", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval), sponsoredClickUrls (upval), EventsFunction (upval), EventNames (upval), TwoByOneTileTypeModule (upval), LaunchesFunction (upval), counterNames (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		local TileInputsResult = tileInputs({
			contentType = "AdLink",
			universeId = "",
			clickoutUrl = "https://example.com/offer"
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v2 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		TelemetrySinkCheckModule.markInput()
		v2.onActivated()
		TelemetrySinkCheckModule.markInput()
		v2.onCtaActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction((sponsoredClickUrls(InstallHostWithPlayableGameResult))).toBe(2)
		local EventsResult = EventsFunction(InstallHostWithPlayableGameResult, EventNames.adClickout)
		ExpectFunction(#EventsResult).toBe(2)
		ExpectFunction(EventsResult[1].data.customFields).toEqual({
			encryptedTrackingData = "ad-1",
			clickoutUrl = "https://example.com/offer",
			tileType = TwoByOneTileTypeModule
		})
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(0)
		ExpectFunction((counterNames(InstallHostWithPlayableGameResult))).toEqual({
			EventNames.TwoByOneTileActivated,
			EventNames.TwoByOneTileCtaActivated
		})
	end)
	ItFunction("SHOULD do nothing on a tap of an under-13 AdLink, which has no call-to-action", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), ExpectFunction (upval), transportUrls (upval), EventsFunction (upval), EventNames (upval), counterNames (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		local TileInputsResult = tileInputs({
			contentType = "AdLink",
			universeId = "",
			clickoutUrl = "https://example.com/offer",
			ctaText = ""
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v2 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		v2.onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(v2.content(false).ctaText).toBeNil()
		ExpectFunction(#transportUrls(InstallHostWithPlayableGameResult)).toBe(0)
		ExpectFunction(#EventsFunction(InstallHostWithPlayableGameResult, EventNames.adClickout)).toBe(0)
		ExpectFunction((counterNames(InstallHostWithPlayableGameResult))).toEqual({})
	end)
	ItFunction("SHOULD open the menu on a touch long press, and not press the tile on its release", function()
		-- upvalues: installHostWithPlayableGame (upval), Jest (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), fakeTouchTarget (upval), ExpectFunction (upval), LaunchesFunction (upval), counterNames (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		local FnResult = Jest.fn()
		local TileInputsResult = tileInputs({ triggerFeedback = FnResult })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v2 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		local FakeTouchTargetResult = fakeTouchTarget()
		v2.onGuiObjectChanged(FakeTouchTargetResult)
		FakeTouchTargetResult.TouchLongPress:Fire({}, Enum.UserInputState.Begin)
		v2.onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(FnResult).toHaveBeenCalledWith("TileLongPress", "Press", "Home", { universeId = "100", sortId = "sort-1" })
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(0)
		ExpectFunction((counterNames(InstallHostWithPlayableGameResult))).toEqual({})
	end)
	ItFunction("SHOULD open the menu on a long press after the tile is detached and attached again", function()
		-- upvalues: SignalsModule (upval), createInShell (upval), tileInputs (upval), fakeTouchTarget (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval), LaunchesFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local InShell, InShell2 = createInShell(tileInputs(), { attached = Signal })
		local FakeTouchTargetResult = fakeTouchTarget()
		InShell.onGuiObjectChanged(FakeTouchTargetResult)
		Signal2(false)
		Signal2(true)
		TelemetrySinkCheckModule.markInput()
		FakeTouchTargetResult.TouchLongPress:Fire({}, Enum.UserInputState.Begin)
		InShell.onActivated()
		InShell2.advance(1)
		ExpectFunction(InShell.overflowMenu(false)).never.toBeNil()
		ExpectFunction(#LaunchesFunction(InShell2)).toBe(0)
	end)
	ItFunction("SHOULD open no menu on a long press of a hidden tile, nor leave one open behind it", function()
		-- upvalues: createInShell (upval), tileInputs (upval), fakeTouchTarget (upval), Parent (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval)
		local InShell = createInShell((tileInputs()))
		local FakeTouchTargetResult = fakeTouchTarget()
		local Sort1 = require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("sort-1")
		InShell.onGuiObjectChanged(FakeTouchTargetResult)
		Sort1.setGameHidden("100", true)
		task.wait()
		TelemetrySinkCheckModule.markInput()
		FakeTouchTargetResult.TouchLongPress:Fire({}, Enum.UserInputState.Begin)
		Sort1.setGameHidden("100", false)
		ExpectFunction(InShell.overflowMenu(false)).toBeNil()
	end)
	ItFunction("SHOULD still swallow the press of a long press whose release changes the GuiState before it activates", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), fakeTouchTarget (upval), ExpectFunction (upval), LaunchesFunction (upval), TelemetrySinkCheckModule (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		local TileInputsResult = tileInputs()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v2 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		local FakeTouchTargetResult = fakeTouchTarget()
		v2.onGuiObjectChanged(FakeTouchTargetResult)
		FakeTouchTargetResult.TouchLongPress:Fire({}, Enum.UserInputState.Begin)
		FakeTouchTargetResult.release()
		v2.onGuiStateChanged(FakeTouchTargetResult)
		FakeTouchTargetResult.TouchLongPress:Fire({}, Enum.UserInputState.End)
		v2.onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(0)
		TelemetrySinkCheckModule.markInput()
		v2.onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(1)
	end)
end)
DescribeFunction("SponsoredTwoByOneTile hidden state", function()
	-- upvalues: ItFunction (copy), installHostWithPlayableGame (copy), tileInputs (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), ExpectFunction (copy), Parent (copy)
	ItFunction("SHOULD hide the tile after not interested, close its menu and stop being a viewability candidate", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), ExpectFunction (upval), Parent (upval)
		installHostWithPlayableGame()
		local TileInputsResult = tileInputs()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v2 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		ExpectFunction(v2.isHidden(false)).toBe(false)
		local AdViewabilityResult = v2.adViewability(false)
		ExpectFunction(AdViewabilityResult).never.toBeNil()
		ExpectFunction(if AdViewabilityResult then AdViewabilityResult.encryptedAdTrackingData else nil).toBe(TileInputsResult.nativeAdData)
		v2.onMouseEnter()
		require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("sort-1").setGameHidden("100", true)
		ExpectFunction(v2.isHidden(false)).toBe(true)
		ExpectFunction(v2.overflowMenu(false)).toBeNil()
		ExpectFunction(v2.adViewability(false)).toBeNil()
	end)
	ItFunction("SHOULD never hide a tile that has no hidden-state slot", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), Parent (upval), ExpectFunction (upval)
		installHostWithPlayableGame()
		local TileInputsResult = tileInputs({ hasHiddenState = false })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v2 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("sort-1").setGameHidden("100", true)
		ExpectFunction(v2.isHidden(false)).toBe(false)
	end)
end)
DescribeFunction("SponsoredTwoByOneTile footnote", function()
	-- upvalues: ItFunction (copy), installHostWithPlayableGame (copy), tileInputs (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD show the age rating and footnote of a game, and only the footnote of an AdLink", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), ExpectFunction (upval)
		installHostWithPlayableGame()
		local TileInputsResult = tileInputs({ ageRatingText = "9+", footnoteText = "Paid for by Acme" })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local ContentResult = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)().content(false)
		local TileInputsResult1 = tileInputs({
			contentType = "AdLink",
			universeId = "",
			clickoutUrl = "https://example.com/offer",
			ageRatingText = "9+",
			footnoteText = "Paid for by Acme"
		})
		local ViewModelParentModule1, ViewModelParentModule2_1 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2_1)
		local ContentResult1 = ViewModelParentModule1.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult1 (copy)
			return TileInputsResult1
		end)().content(false)
		ExpectFunction(ContentResult.ageRatingText).toBe("9+")
		ExpectFunction(ContentResult.footnoteText).toBe("Paid for by Acme")
		ExpectFunction(ContentResult1.ageRatingText).toBeNil()
		ExpectFunction(ContentResult1.footnoteText).toBe("Paid for by Acme")
	end)
end)
DescribeFunction("SponsoredTwoByOneTile join", function()
	-- upvalues: ItFunction (copy), installHostWithPlayableGame (copy), Parent (copy), tileInputs (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), TelemetrySinkCheckModule (copy), ExpectFunction (copy), LaunchesFunction (copy), sponsoredClickUrls (copy), Frozen (copy), EventsFunction (copy), EventNames (copy)
	ItFunction("SHOULD start the hover tile game play session only when the press launches the game", function()
		-- upvalues: installHostWithPlayableGame (upval), Parent (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval), LaunchesFunction (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("300", { isPlayable = false })
		local TileInputsResult = tileInputs({ universeId = "300" })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v2 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		TelemetrySinkCheckModule.markInput()
		v2.onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(0)
		local Count = 0
		
		for _, call in InstallHostWithPlayableGameResult.calls do
			if call.hostInterface == "session" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		TelemetrySinkCheckModule.markInput()
		local TileInputsResult1 = tileInputs()
		local ViewModelParentModule1, ViewModelParentModule2_1 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2_1)
		ViewModelParentModule1.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult1 (copy)
			return TileInputsResult1
		end)().onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(1)
		local Count1 = 0
		
		for _, call1 in InstallHostWithPlayableGameResult.calls do
			if call1.hostInterface == "session" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBeGreaterThan(0)
	end)
	ItFunction("SHOULD record exactly one sponsored click when a sponsored tile joins the game", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval), LaunchesFunction (upval), sponsoredClickUrls (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		local TileInputsResult = tileInputs()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v3 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		TelemetrySinkCheckModule.markInput()
		v3.onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction(#LaunchesFunction(InstallHostWithPlayableGameResult)).toBe(1)
		ExpectFunction((sponsoredClickUrls(InstallHostWithPlayableGameResult))).toBe(1)
	end)
	ItFunction("SHOULD record no sponsored click for a tile with no ad", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), Frozen (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), TelemetrySinkCheckModule (upval), ExpectFunction (upval), sponsoredClickUrls (upval), EventsFunction (upval), EventNames (upval)
		local InstallHostWithPlayableGameResult = installHostWithPlayableGame()
		local TileInputsResult = tileInputs({
			contentType = "AdLink",
			universeId = "",
			clickoutUrl = "https://example.com/offer",
			nativeAdData = Frozen
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v3 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		TelemetrySinkCheckModule.markInput()
		v3.onActivated()
		InstallHostWithPlayableGameResult.advance(1)
		ExpectFunction((sponsoredClickUrls(InstallHostWithPlayableGameResult))).toBe(0)
		ExpectFunction(#EventsFunction(InstallHostWithPlayableGameResult, EventNames.adClickout)).toBe(0)
	end)
end)
DescribeFunction("SponsoredTwoByOneTile hover", function()
	-- upvalues: ItFunction (copy), installHostWithPlayableGame (copy), tileInputs (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), ExpectFunction (copy), Parent (copy)
	ItFunction("SHOULD give the hover back when the tile hides, so the next tile's hover shows", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), ExpectFunction (upval), Parent (upval)
		installHostWithPlayableGame()
		local TileInputsResult = tileInputs()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v3 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		local TileInputsResult1 = tileInputs({ universeId = "300" })
		local ViewModelParentModule1, ViewModelParentModule2_1 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2_1)
		local v4 = ViewModelParentModule1.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult1 (copy)
			return TileInputsResult1
		end)()
		v3.onMouseEnter()
		ExpectFunction(v3.isHovered(false)).toBe(true)
		require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("sort-1").setGameHidden("100", true)
		task.wait()
		v4.onMouseEnter()
		ExpectFunction(v3.isHovered(false)).toBe(false)
		ExpectFunction(v4.isHovered(false)).toBe(true)
	end)
end)
DescribeFunction("SponsoredTwoByOneTile overflow menu", function()
	-- upvalues: ItFunction (copy), installHostWithPlayableGame (copy), tileInputs (copy), Frozen (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), ExpectFunction (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), fakeTouchTarget (copy), TelemetrySinkCheckModule (copy), EventsFunction (copy), GameTileOverflowMenuTelemetryModule (copy)
	ItFunction("SHOULD give the menu to a tile with a menu slot but no collection or hidden state", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), Frozen (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), ExpectFunction (upval)
		installHostWithPlayableGame()
		local TileInputsResult = tileInputs({ hasHiddenState = false, collectionId = Frozen })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v3 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		v3.onMouseEnter()
		ExpectFunction(v3.overflowMenu(false)).toEqual(ExpectFunction.objectContaining({ shouldShowAnchor = true, hasOverflowButton = true }))
	end)
	ItFunction("SHOULD send the content type with the menu's open and close events", function()
		-- upvalues: v1 (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), tileInputs (upval), CreateViewModelParentModule (upval), SponsoredTwoByOneTileModule (upval), fakeTouchTarget (upval), TelemetrySinkCheckModule (upval), EventsFunction (upval), GameTileOverflowMenuTelemetryModule (upval), ExpectFunction (upval)
		local InstallHostWithDisplayResult, InstallHostWithDisplayResult2 = v1.installHostWithDisplay(nil)
		local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = InstallHostWithDisplayResult2
		})
		table.insert(v1.disposers, function()
			-- upvalues: AppShellModule (copy), InstallHostWithDisplayResult2 (copy)
			AppShellModule.destroy()
			InstallHostWithDisplayResult2.destroy()
		end)
		local TileInputsResult = tileInputs({
			contentType = "AdLink",
			universeId = "",
			clickoutUrl = "https://example.com/offer"
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = AppShellModule.tethered })
		table.insert(v1.disposers, ViewModelParentModule2)
		local v3 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		local FakeTouchTargetResult = fakeTouchTarget()
		v3.onGuiObjectChanged(FakeTouchTargetResult)
		TelemetrySinkCheckModule.markInput()
		FakeTouchTargetResult.TouchLongPress:Fire({}, Enum.UserInputState.Begin)
		TelemetrySinkCheckModule.markInput()
		AppShellModule.commands.handleBackButton()
		local ActionTypes = {}
		
		for _, value in EventsFunction(InstallHostWithDisplayResult, GameTileOverflowMenuTelemetryModule.eventNames.gameTileOverflowMenuAction) do
			ExpectFunction(value.data.customFields.contentType).toBe("AdLink")
			table.insert(ActionTypes, value.data.customFields.actionType)
		end
		ExpectFunction(ActionTypes).toEqual({
			"GameTileOverflowMenuOpened",
			"GameTileOverflowMenuClosed"
		})
	end)
end)
DescribeFunction("SponsoredTwoByOneTile video candidacy", function()
	-- upvalues: Jest (copy), CreateVideoPlaybackCoordinatorModule (copy), SignalsModule (copy), ItFunction (copy), installHostWithPlayableGame (copy), tileInputs (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), ExpectFunction (copy), CollectionService (copy), VideoAutoplayTagsModule (copy), Parent (copy)
	local function createFeedPlayback()
		-- upvalues: Jest (upval), CreateVideoPlaybackCoordinatorModule (upval), SignalsModule (upval)
		local config = {
			instance = nil,
			shouldUseDwell = false,
			isUserIntentWinner = nil
		}
		
		return {
			videoPlaybackCoordinator = CreateVideoPlaybackCoordinatorModule(),
			viewportVideoAutoplayController = {
				onCandidateRegistered = Jest.fn(),
				resetIfActiveInstance = Jest.fn(),
				isUserIntentWithSelectiveAutoplay = function(): boolean
					return false
				end,
				setCandidateUserIntent = Jest.fn(),
				requestWinnerPlayback = Jest.fn(),
				getWinnerStateForCoordinator = function()
					-- upvalues: config (copy)
					return function()
						-- upvalues: config (upval)
						return config
					end
				end
			},
			isPaused = SignalsModule.createSignal(false)
		}
	end
	
	local function _(Playback)
		return {
			videoKey = "tile",
			itemIndex = 1,
			dwellSec = 0,
			isUserIntentCandidate = false,
			playback = Playback,
			canDevicePlay = function(): boolean
				return true
			end
		}
	end
	
	ItFunction("SHOULD tag a shown tile as a candidate of the feed's election, and not a tile with no destination", function()
		-- upvalues: installHostWithPlayableGame (upval), createFeedPlayback (copy), tileInputs (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), ExpectFunction (upval), CollectionService (upval), VideoAutoplayTagsModule (upval)
		installHostWithPlayableGame()
		local FeedPlayback = createFeedPlayback()
		local TileInputsResult = tileInputs({
			video = {
				videoKey = "tile",
				itemIndex = 1,
				dwellSec = 0,
				isUserIntentCandidate = false,
				playback = FeedPlayback,
				canDevicePlay = function(): boolean
					return true
				end
			}
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v3 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		local TileInputsResult1 = tileInputs({
			universeId = "0",
			video = {
				videoKey = "tile",
				itemIndex = 1,
				dwellSec = 0,
				isUserIntentCandidate = false,
				playback = FeedPlayback,
				canDevicePlay = function(): boolean
					return true
				end
			}
		})
		local ViewModelParentModule1, ViewModelParentModule2_1 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2_1)
		local v4 = ViewModelParentModule1.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult1 (copy)
			return TileInputsResult1
		end)()
		local Frame = Instance.new("Frame")
		local Frame1 = Instance.new("Frame")
		v3.onGuiObjectChanged(Frame)
		v4.onGuiObjectChanged(Frame1)
		ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.candidateTag)).toBe(true)
		ExpectFunction(Frame:GetAttribute(VideoAutoplayTagsModule.videoKeyAttribute)).toBe("tile")
		ExpectFunction(CollectionService:HasTag(Frame1, VideoAutoplayTagsModule.candidateTag)).toBe(false)
		ExpectFunction(FeedPlayback.viewportVideoAutoplayController.onCandidateRegistered).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD stop tagging a tile as a candidate of the feed's election once it is hidden", function()
		-- upvalues: installHostWithPlayableGame (upval), tileInputs (upval), createFeedPlayback (copy), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), ExpectFunction (upval), CollectionService (upval), VideoAutoplayTagsModule (upval), Parent (upval)
		installHostWithPlayableGame()
		local TileInputsResult = tileInputs({
			video = {
				videoKey = "tile",
				itemIndex = 1,
				dwellSec = 0,
				isUserIntentCandidate = false,
				playback = createFeedPlayback(),
				canDevicePlay = function(): boolean
					return true
				end
			}
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule(nil)
		table.insert(v1.disposers, ViewModelParentModule2)
		local v3 = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: TileInputsResult (copy)
			return TileInputsResult
		end)()
		local Frame = Instance.new("Frame")
		v3.onGuiObjectChanged(Frame)
		ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.candidateTag)).toBe(true)
		require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("sort-1").setGameHidden("100", true)
		task.wait()
		ExpectFunction(CollectionService:HasTag(Frame, VideoAutoplayTagsModule.candidateTag)).toBe(false)
	end)
end)
DescribeFunction("SponsoredTwoByOneTile default focus", function()
	-- upvalues: installHostWithPlayableGame (copy), CreateViewModelParentModule (copy), v1 (copy), SponsoredTwoByOneTileModule (copy), tileInputs (copy), Parent (copy), ItFunction (copy), ExpectFunction (copy)
	local function registrationsOf(p7, p8)
		-- upvalues: installHostWithPlayableGame (upval), CreateViewModelParentModule (upval), v1 (upval), SponsoredTwoByOneTileModule (upval), tileInputs (upval), Parent (upval)
		installHostWithPlayableGame()
		local List = {}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			defaultFocusRef = function(p9)
				-- upvalues: List (copy)
				if p9 ~= nil then
					table.insert(List, p9)
				end
			end
		})
		table.insert(v1.disposers, ViewModelParentModule2)
		local Child = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
			-- upvalues: tileInputs (upval), p7 (copy)
			return (tileInputs(p7))
		end)
		ViewModelParentModule.defaultFocus({ target = Child })
		
		if p8 then
			require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("sort-1").setGameHidden("100", true)
			task.wait()
		end
		local Frame = Instance.new("Frame")
		Child().rootRef(false)(Frame)
		
		return List, Frame
	end
	
	ItFunction("SHOULD register the tile's root as the entry's default focus while it is shown", function()
		-- upvalues: registrationsOf (copy), ExpectFunction (upval)
		local RegistrationsOfResult, RegistrationsOfResult2 = registrationsOf(nil, false)
		ExpectFunction(RegistrationsOfResult).toEqual({ RegistrationsOfResult2 })
	end)
	ItFunction("SHOULD not offer a hidden tile as the default focus", function()
		-- upvalues: registrationsOf (copy), ExpectFunction (upval)
		ExpectFunction((registrationsOf(nil, true))).toEqual({})
	end)
end)