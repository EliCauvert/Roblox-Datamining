local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CountSubscriptionsModule = require(Parent.Dev.PageRuntimeDev.View.React.countSubscriptions)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CreateVideoPlaybackCoordinatorModule = require(Parent.VideoAutoplay.createVideoPlaybackCoordinator)
local SponsoredTwoByOneTileModule = require(Components.SponsoredTwoByOneTile)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)["sponsored-tile:modules/ads/sponsored-tiles/src/TwoByOneTile.lua"]

local function createFeedPlayback()
	-- upvalues: CreateVideoPlaybackCoordinatorModule (copy), SignalsModule (copy)
	local config = {
		instance = nil,
		shouldUseDwell = false,
		isUserIntentWinner = nil
	}
	
	local function ignore() end
	
	return {
		videoPlaybackCoordinator = CreateVideoPlaybackCoordinatorModule(),
		viewportVideoAutoplayController = {
			onCandidateRegistered = ignore,
			resetIfActiveInstance = ignore,
			isUserIntentWithSelectiveAutoplay = function(): boolean
				return false
			end,
			setCandidateUserIntent = ignore,
			requestWinnerPlayback = ignore,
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

local function canDevicePlay(): boolean
	return false
end

local function tileInputs(p1: number, Playback)
	-- upvalues: canDevicePlay (copy)
	return {
		contentType = "Game",
		collectionId = "sort-1",
		appPage = "Home",
		titleText = "Sponsored Game",
		ctaText = "Play now",
		hasOverflowMenu = true,
		hasHiddenState = true,
		universeId = tostring(p1),
		rootPlaceId = tostring(p1 + 1000),
		nativeAdData = `ad-{p1}`,
		triggerFeedback = function() end,
		gamePlayIntent = function()
			return {}
		end,
		video = {
			itemIndex = nil,
			dwellSec = 0,
			isUserIntentCandidate = false,
			analytics = nil,
			videoKey = `tile-{p1}`,
			playback = Playback,
			canDevicePlay = canDevicePlay
		}
	}
end

local function measure(p1, p2)
	-- upvalues: v1 (copy), CreateViewModelParentModule (copy), createFeedPlayback (copy), SponsoredTwoByOneTileModule (copy), tileInputs (copy), CountOwnNodesModule (copy), ExpectFunction (copy), Parent (copy)
	v1.installHost()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(v1.disposers, ViewModelParentModule2)
	local FeedPlayback = createFeedPlayback()
	ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
		-- upvalues: tileInputs (upval), FeedPlayback (copy)
		return (tileInputs(0, FeedPlayback))
	end)()
	local config = { signals = 0, computeds = 0, effects = 0 }
	local v2 = nil
	
	for i = 1, p1 do
		local TileInputsResult = tileInputs(i, FeedPlayback)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p3)
			-- upvalues: SponsoredTwoByOneTileModule (upval), ViewModelParentModule (copy), TileInputsResult (copy), p2 (copy), v2 (ref), ExpectFunction (upval), Parent (upval)
			local Copy = table.clone(SponsoredTwoByOneTileModule.definition)
			
			if p3 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (upval), Copy (copy), TileInputsResult (upval), p3 (copy), p2 (upval), v2 (upval), ExpectFunction (upval), Parent (upval)
				local v3 = ViewModelParentModule.createChild(Copy, function()
					-- upvalues: TileInputsResult (upval)
					return TileInputsResult
				end)()
				
				if p3 then return end
				if p2 == "hovered" then
					if v2 ~= nil then
						v2.onMouseLeave()
					end
					v3.onMouseEnter()
					ExpectFunction(v3.isHovered(false)).toBe(true)
					v3.overflowMenu(false)
					v2 = v3
					
					return
				elseif p2 == "hidden" then
					require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("sort-1").setGameHidden(TileInputsResult.universeId, true)
					v3.isHidden(false)
				end
			end
		end)
		config.signals += CountOwnNodesModuleResult.signals
		config.computeds += CountOwnNodesModuleResult.computeds
		config.effects += CountOwnNodesModuleResult.effects
	end
	return config
end

local function _(p3, p4, p5)
	return {
		signals = (p3.signals - p4.signals) / p5,
		computeds = (p3.computeds - p4.computeds) / p5,
		effects = (p3.effects - p4.effects) / p5
	}
end

DescribeFunction("a sponsored 2x1 tile's reactive nodes", function()
	-- upvalues: ItFunction (copy), measure (copy), ExpectFunction (copy), AssertWithinCostModule (copy), SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua (copy)
	ItFunction("SHOULD cost the same per tile for 1, 3 and 6 tiles, within lua-apps' nodes", function()
		-- upvalues: measure (upval), ExpectFunction (upval), AssertWithinCostModule (upval), SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua (upval)
		local MeasureResult = measure(1)
		local MeasureResult1 = measure(3)
		local MeasureResult2 = measure(6)
		local config = {
			signals = (MeasureResult2.signals - MeasureResult.signals) / 5,
			computeds = (MeasureResult2.computeds - MeasureResult.computeds) / 5,
			effects = (MeasureResult2.effects - MeasureResult.effects) / 5
		}
		ExpectFunction({
			signals = (MeasureResult1.signals - MeasureResult.signals) / 2,
			computeds = (MeasureResult1.computeds - MeasureResult.computeds) / 2,
			effects = (MeasureResult1.effects - MeasureResult.effects) / 2
		}).toEqual(config)
		AssertWithinCostModule(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.mount, { computeds = config.computeds, effects = config.effects })
	end)
	
	for _, value in { "hovered", "hidden" } do
		ItFunction(`SHOULD create no more computeds or effects while {value} than lua-apps' tile`, function()
			-- upvalues: measure (upval), value (copy), AssertWithinCostModule (upval), SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua (upval)
			local MeasureResult = measure(6, value)
			local MeasureResult1 = measure(1, value)
			local config = {
				signals = (MeasureResult.signals - MeasureResult1.signals) / 5,
				computeds = (MeasureResult.computeds - MeasureResult1.computeds) / 5,
				effects = (MeasureResult.effects - MeasureResult1.effects) / 5
			}
			AssertWithinCostModule(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.mount, { computeds = config.computeds, effects = config.effects })
		end)
	end
end)

local function mountTile()
	-- upvalues: v1 (copy), CreateViewModelParentModule (copy), createFeedPlayback (copy), SponsoredTwoByOneTileModule (copy), tileInputs (copy), TypedReactModule (copy), MeasureMountModule (copy), CountSubscriptionsModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	v1.installHost()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(v1.disposers, ViewModelParentModule2)
	local FeedPlayback = createFeedPlayback()
	ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
		-- upvalues: tileInputs (upval), FeedPlayback (copy)
		return (tileInputs(0, FeedPlayback))
	end)()
	local ViewModel = ViewModelParentModule.createChild(SponsoredTwoByOneTileModule.definition, function()
		-- upvalues: tileInputs (upval), FeedPlayback (copy)
		return (tileInputs(1, FeedPlayback))
	end)()
	local ReactResult = SponsoredTwoByOneTileModule.react()
	local EventProps = 0
	local CreateElementFunction = TypedReactModule.createElement
	
	function TypedReactModule.createElement(FoundationProvider, Button, ...)
		-- upvalues: EventProps (ref), CreateElementFunction (copy)
		if FoundationProvider == "TextButton" and type(Button) == "table" and Button.AutoButtonColor == false then
			for i in Button do
				if type(i) == "table" then
					EventProps += 1
				end
			end
		end
		return CreateElementFunction(FoundationProvider, Button, ...)
	end
	
	local MountReads = 0
	local v3 = nil
	local Success, Result = pcall(function()
		-- upvalues: v3 (ref), MeasureMountModule (upval), MountReads (ref), CountSubscriptionsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (copy), ViewModel (copy)
		v3 = MeasureMountModule(function()
			-- upvalues: MountReads (upval), CountSubscriptionsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval), ViewModel (upval)
			MountReads += CountSubscriptionsModule(function()
				-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval), ViewModel (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
					Tile = TypedReactModule.createElement(ReactResult, { viewModel = ViewModel })
				}))
			end)
		end)
	end)
	TypedReactModule.createElement = CreateElementFunction
	
	if not Success then
		error(Result, 0)
	end
	table.insert(v1.disposers, v3.stop)
	
	return {
		viewModel = ViewModel,
		eventProps = EventProps,
		renders = function()
			-- upvalues: v3 (ref)
			return v3.renders.SponsoredTwoByOneTileView
		end,
		change = function(p3)
			-- upvalues: v3 (ref), CountSubscriptionsModule (upval), ReactTestingLibraryModule (upval)
			return v3.renders.SponsoredTwoByOneTileView - v3.renders.SponsoredTwoByOneTileView, (CountSubscriptionsModule(function()
				-- upvalues: ReactTestingLibraryModule (upval), p3 (copy)
				ReactTestingLibraryModule.act(p3)
			end))
		end,
		mountReads = MountReads
	}
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local _ = function(p3)
	return (p3.signals or 0) + (p3.effects or 0) + (p3.subscriptions or 0)
end

DescribeFunction("a sponsored 2x1 tile's totals and renders", function()
	-- upvalues: ItFunction (copy), measure (copy), mountTile (copy), AssertWithinCostModule (copy), SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua (copy), ExpectFunction (copy), Parent (copy)
	local function totalCeiling(TalCeiling)
		local LuaApps = TalCeiling.luaApps
		local LuaApps1 = {
			subscriptions = (LuaApps.signals or 0) + (LuaApps.effects or 0) + (LuaApps.subscriptions or 0)
		}
		local Ours = TalCeiling.ours
		
		return {
			label = `{TalCeiling.label} total`,
			luaApps = LuaApps1,
			ours = {
				subscriptions = (Ours.signals or 0) + (Ours.effects or 0) + (Ours.subscriptions or 0)
			}
		}
	end
	
	ItFunction("SHOULD hold signals + effects + subscriptions at rest within lua-apps' total", function()
		-- upvalues: measure (upval), mountTile (upval), AssertWithinCostModule (upval), totalCeiling (copy), SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua (upval), ExpectFunction (upval)
		local MeasureResult = measure(6)
		local MeasureResult1 = measure(1)
		local config = {
			signals = (MeasureResult.signals - MeasureResult1.signals) / 5,
			computeds = (MeasureResult.computeds - MeasureResult1.computeds) / 5,
			effects = (MeasureResult.effects - MeasureResult1.effects) / 5
		}
		local MountTileResult = mountTile()
		local NewSignals = config.signals + config.effects + MountTileResult.mountReads + MountTileResult.eventProps + 2
		AssertWithinCostModule(totalCeiling(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.mount), { subscriptions = NewSignals })
		local Ours = SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.mount.ours
		ExpectFunction(NewSignals).toBe((Ours.signals or 0) + (Ours.effects or 0) + (Ours.subscriptions or 0))
	end)
	ItFunction("SHOULD hold the total while hovered within lua-apps' total", function()
		-- upvalues: measure (upval), mountTile (upval), AssertWithinCostModule (upval), totalCeiling (copy), SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua (upval), ExpectFunction (upval)
		local Hovered = measure(6, "hovered")
		local Hovered1 = measure(1, "hovered")
		local config = {
			signals = (Hovered.signals - Hovered1.signals) / 5,
			computeds = (Hovered.computeds - Hovered1.computeds) / 5,
			effects = (Hovered.effects - Hovered1.effects) / 5
		}
		local MountTileResult = mountTile()
		local _, ChangeResult2 = MountTileResult.change(function()
			-- upvalues: MountTileResult (copy)
			MountTileResult.viewModel.onMouseEnter()
		end)
		local NewSignals = config.signals + config.effects + MountTileResult.mountReads + ChangeResult2 + MountTileResult.eventProps + 2
		AssertWithinCostModule(totalCeiling(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.hover), { subscriptions = NewSignals })
		local Ours = SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.hover.ours
		ExpectFunction(NewSignals).toBe((Ours.signals or 0) + (Ours.effects or 0) + (Ours.subscriptions or 0))
	end)
	ItFunction("SHOULD draw the tile View once on mount, and once for each hover, selection and hide", function()
		-- upvalues: mountTile (upval), AssertWithinCostModule (upval), SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua (upval), ExpectFunction (upval), Parent (upval)
		local MountTileResult = mountTile()
		AssertWithinCostModule(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.mount, { renders = MountTileResult.renders() })
		ExpectFunction(MountTileResult.renders()).toBe(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.mount.ours.renders)
		
		local function _(p3, p4)
			-- upvalues: MountTileResult (copy), AssertWithinCostModule (upval)
			local ChangeResult = MountTileResult.change(p4)
			AssertWithinCostModule(p3, { renders = ChangeResult })
			
			return ChangeResult
		end
		
		local ChangeResult = MountTileResult.change(function()
			-- upvalues: MountTileResult (copy)
			MountTileResult.viewModel.onMouseEnter()
		end)
		AssertWithinCostModule(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.hover, { renders = ChangeResult })
		ExpectFunction(ChangeResult).toBe(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.hover.ours.renders)
		local ChangeResult1 = MountTileResult.change(function()
			-- upvalues: MountTileResult (copy)
			MountTileResult.viewModel.onMouseLeave()
		end)
		AssertWithinCostModule(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.hover, { renders = ChangeResult1 })
		ExpectFunction(ChangeResult1).toBe(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.hover.ours.renders)
		local ChangeResult2 = MountTileResult.change(function()
			-- upvalues: MountTileResult (copy)
			MountTileResult.viewModel.onSelectionGained()
		end)
		AssertWithinCostModule(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.selection, { renders = ChangeResult2 })
		ExpectFunction(ChangeResult2).toBe(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.selection.ours.renders)
		local ChangeResult3 = MountTileResult.change(function()
			-- upvalues: MountTileResult (copy)
			MountTileResult.viewModel.onSelectionLost()
		end)
		AssertWithinCostModule(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.selection, { renders = ChangeResult3 })
		ExpectFunction(ChangeResult3).toBe(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.selection.ours.renders)
		local ChangeResult4 = MountTileResult.change(function()
			-- upvalues: Parent (upval)
			require(Parent.Games.Generated.StateStores.GameTileHiddenStateStore).get("sort-1").setGameHidden("1", true)
		end)
		AssertWithinCostModule(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.selection, { renders = ChangeResult4 })
		ExpectFunction(ChangeResult4).toBe(SponsoredTileModulesAdsSponsoredTilesSrcTwoByOneTileLua.selection.ours.renders)
	end)
end)