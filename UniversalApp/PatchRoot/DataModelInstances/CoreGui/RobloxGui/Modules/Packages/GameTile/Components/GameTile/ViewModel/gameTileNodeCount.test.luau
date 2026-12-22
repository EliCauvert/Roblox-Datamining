local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GameTileModule = require(Parent.GameTile.Components.GameTile)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GameTileModulesDiscoveryServerDrivenUiSrcContentSduiGameTileLua = ParityCostsModule["game-tile:modules/discovery/server-driven-ui/src/Content/SduiGameTile.lua"]
local GameTileModulesDiscoveryGameTileSrcUseGameTileOverflowMenuFocusNavigationLua = ParityCostsModule["game-tile:modules/discovery/game-tile/src/useGameTileOverflowMenuFocusNavigation.lua"]
local GameTileModulesServerDrivenUiSduiSharedContentSrcComponentsSduiTileOverflowMenuLua = ParityCostsModule["game-tile:modules/server-driven-ui/sdui-shared-content/src/Components/SduiTileOverflowMenu.lua"]
local GamePlayButtonModulesDiscoveryGamePlayButtonSrcUsePlayButtonStateLua = ParityCostsModule["game-play-button:modules/discovery/game-play-button/src/usePlayButtonState.lua"]
local GameTileModulesDiscoveryGamePlayButtonSrcUsePlayButtonStateLua = ParityCostsModule["game-tile:modules/discovery/game-play-button/src/usePlayButtonState.lua"]

local function _(p1, p2)
	p1.signals += p2.signals
	p1.computeds += p2.computeds
	p1.effects += p2.effects
end

local _ = function(p1, p2)
	return { p1.signals / p2, p1.computeds / p2, p1.effects / p2 }
end

local function hoverInputs(p1)
	-- upvalues: v1 (copy)
	local Text = tostring(p1)
	
	return v1.tileInputs({
		universeId = Text,
		hoverPlayButtonInputs = function()
			-- upvalues: Text (copy)
			return { fetchDelaySec = 0, universeId = Text }
		end
	})
end

local function measure(p1)
	-- upvalues: v1 (copy), Parent (copy), CreateViewModelParentModule (copy), GameTileModule (copy), hoverInputs (copy), CountOwnNodesModule (copy), CountNodesModule (copy)
	v1.installHost()
	
	if p1 then
		local List = {}
		
		for i = 1, 50 do
			table.insert(List, {
				userPresenceType = "InGame",
				userId = i,
				universeId = tostring(i)
			})
		end
		require(Parent.Friends.Generated.StateStores.FriendshipsStateStore).get().applyPresences(List, {})
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(v1.disposers, ViewModelParentModule2)
	local v2 = ViewModelParentModule.createChild(GameTileModule.definition, function()
		-- upvalues: hoverInputs (upval)
		return hoverInputs(1)
	end)()
	v2.onMouseEnter()
	v2.onMouseLeave()
	local config = { signals = 0, computeds = 0, effects = 0 }
	local config1 = { signals = 0, computeds = 0, effects = 0 }
	local NewSignals = 0
	
	for i1 = 1, 50 do
		local HoverInputsResult = hoverInputs(i1)
		local v3 = nil
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p2)
			-- upvalues: GameTileModule (upval), ViewModelParentModule (copy), HoverInputsResult (copy), v3 (ref)
			local Copy = table.clone(GameTileModule.definition)
			
			if p2 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (upval), Copy (copy), HoverInputsResult (upval), p2 (copy), v3 (upval)
				local v4 = ViewModelParentModule.createChild(Copy, function()
					-- upvalues: HoverInputsResult (upval)
					return HoverInputsResult
				end)()
				
				if not p2 then
					v3 = v4
				end
			end
		end)
		config.signals += CountOwnNodesModuleResult.signals
		config.computeds += CountOwnNodesModuleResult.computeds
		config.effects += CountOwnNodesModuleResult.effects
		
		if p1 then
			local v4 = v3
			v4.activeFriendsFooter(false)
			v4.footerTexts(false)
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: v4 (copy)
				v4.activeFriendsFooter(false)
				v4.footerTexts(false)
			end)
			NewSignals += CountNodesModuleResult.signals + CountNodesModuleResult.computeds + CountNodesModuleResult.effects
		end
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v3 (ref)
			v3.onMouseEnter()
		end)
		config1.signals += CountNodesModuleResult.signals
		config1.computeds += CountNodesModuleResult.computeds
		config1.effects += CountNodesModuleResult.effects
		v3.onMouseLeave()
	end
	return {
		config.signals / 50,
		config.computeds / 50,
		config.effects / 50
	}, {
		config1.signals / 50,
		config1.computeds / 50,
		config1.effects / 50
	}, NewSignals
end

DescribeFunction("a game tile's reactive nodes", function()
	-- upvalues: ItFunction (copy), measure (copy), ExpectFunction (copy), AssertWithinCostModule (copy), GameTileModulesDiscoveryServerDrivenUiSrcContentSduiGameTileLua (copy), GamePlayButtonModulesDiscoveryGamePlayButtonSrcUsePlayButtonStateLua (copy), v1 (copy), CountNodesModule (copy), GameTileModulesDiscoveryGamePlayButtonSrcUsePlayButtonStateLua (copy), CreateViewModelParentModule (copy), hoverInputs (copy), GameTileModule (copy), GameTileModulesServerDrivenUiSduiSharedContentSrcComponentsSduiTileOverflowMenuLua (copy), GameTileModulesDiscoveryGameTileSrcUseGameTileOverflowMenuFocusNavigationLua (copy)
	ItFunction("SHOULD mount within lua-apps' nodes and hover within its PlayButton's", function()
		-- upvalues: measure (upval), ExpectFunction (upval), AssertWithinCostModule (upval), GameTileModulesDiscoveryServerDrivenUiSrcContentSduiGameTileLua (upval), GamePlayButtonModulesDiscoveryGamePlayButtonSrcUsePlayButtonStateLua (upval)
		local MeasureResult, MeasureResult2 = measure(false)
		ExpectFunction(MeasureResult[1]).toBeLessThanOrEqual(5)
		AssertWithinCostModule(GameTileModulesDiscoveryServerDrivenUiSrcContentSduiGameTileLua.mount, { computeds = MeasureResult[2], effects = MeasureResult[3] })
		AssertWithinCostModule(GamePlayButtonModulesDiscoveryGamePlayButtonSrcUsePlayButtonStateLua.mount, { effects = MeasureResult2[3] })
	end)
	ItFunction("SHOULD cost no more nodes with a friend in the game: the friends footer is a plain getter", function()
		-- upvalues: measure (upval), ExpectFunction (upval)
		local MeasureResult, MeasureResult2 = measure(false)
		local MeasureResult1, MeasureResult2_1, MeasureResult3 = measure(true)
		ExpectFunction(MeasureResult1).toEqual(MeasureResult)
		ExpectFunction(MeasureResult2_1).toEqual(MeasureResult2)
		ExpectFunction(MeasureResult3).toBe(0)
	end)
	ItFunction("SHOULD create no node on a selection or its loss", function()
		-- upvalues: v1 (upval), CountNodesModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), GameTileModulesDiscoveryGamePlayButtonSrcUsePlayButtonStateLua (upval)
		local _, SelectedTileResult2 = v1.selectedTile()
		SelectedTileResult2.onSelectionLost()
		SelectedTileResult2.onSelectionGained()
		local config = { signals = 0, computeds = 0, effects = 0 }
		
		for _ = 1, 10 do
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: SelectedTileResult2 (copy)
				SelectedTileResult2.onSelectionLost()
				SelectedTileResult2.onSelectionGained()
			end)
			config.signals += CountNodesModuleResult.signals
			config.computeds += CountNodesModuleResult.computeds
			config.effects += CountNodesModuleResult.effects
		end
		local list = {
			config.signals / 10,
			config.computeds / 10,
			config.effects / 10
		}
		ExpectFunction(list).toEqual({ 0, 0, 0 })
		AssertWithinCostModule(GameTileModulesDiscoveryGamePlayButtonSrcUsePlayButtonStateLua.selection, { effects = list[3] })
	end)
	ItFunction("SHOULD read the overflow menu state of every tile with no node", function()
		-- upvalues: v1 (upval), CreateViewModelParentModule (upval), hoverInputs (upval), GameTileModule (upval), CountNodesModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), GameTileModulesServerDrivenUiSduiSharedContentSrcComponentsSduiTileOverflowMenuLua (upval)
		v1.installHost()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(v1.disposers, ViewModelParentModule2)
		local config = { signals = 0, computeds = 0, effects = 0 }
		
		for i = 1, 50 do
			local HoverInputsResult = hoverInputs(i)
			local v5 = ViewModelParentModule.createChild(GameTileModule.definition, function()
				-- upvalues: HoverInputsResult (copy)
				return HoverInputsResult
			end)()
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: v5 (copy)
				v5.overflowMenu(false)
			end)
			config.signals += CountNodesModuleResult.signals
			config.computeds += CountNodesModuleResult.computeds
			config.effects += CountNodesModuleResult.effects
		end
		ExpectFunction(config).toEqual({ signals = 0, computeds = 0, effects = 0 })
		AssertWithinCostModule(GameTileModulesServerDrivenUiSduiSharedContentSrcComponentsSduiTileOverflowMenuLua.mount, {
			signals = config.signals / 50,
			computeds = config.computeds / 50,
			effects = config.effects / 50
		})
	end)
	ItFunction("SHOULD mount an idle tile with at most the hook's 5 effects and no computed, registering no key", function()
		-- upvalues: v1 (upval), measure (upval), ExpectFunction (upval), AssertWithinCostModule (upval), GameTileModulesDiscoveryGameTileSrcUseGameTileOverflowMenuFocusNavigationLua (upval)
		local Count = 0
		v1.setFocusManager({
			service = {
				registerEventMap = function()
					-- upvalues: Count (ref)
					Count += 1
				end,
				registerEventHandler = function()
					-- upvalues: Count (ref)
					Count += 1
				end
			}
		})
		local MeasureResult = measure(false)
		ExpectFunction(MeasureResult[2]).toBeLessThanOrEqual(0)
		AssertWithinCostModule(GameTileModulesDiscoveryGameTileSrcUseGameTileOverflowMenuFocusNavigationLua.mount, { computeds = MeasureResult[2], effects = MeasureResult[3] })
		ExpectFunction(Count).toBeLessThanOrEqual(1)
	end)
end)