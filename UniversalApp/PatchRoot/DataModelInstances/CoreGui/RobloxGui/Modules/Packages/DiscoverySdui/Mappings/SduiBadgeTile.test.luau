local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SignalsModule = require(Parent.Signals)
local BoundTileViewModelModule = require(Parent.Tile.Components.BoundTile.ViewModel.BoundTileViewModel)
local SduiBadgeTileModule = require(DiscoverySdui.Mappings.SduiBadgeTile)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function createScope()
	-- upvalues: List (copy), SignalsModule (copy)
	return {
		effect = function(p1)
			-- upvalues: List (upval), SignalsModule (upval)
			table.insert(List, SignalsModule.createEffect(p1))
		end,
		onDispose = function(p1)
			-- upvalues: List (upval)
			table.insert(List, p1)
		end
	}
end

local function mountTile(p1)
	-- upvalues: SduiBadgeTileModule (copy), BoundTileViewModelModule (copy), createScope (copy)
	local config = {
		titleText = "Badge",
		imagePadding = SduiBadgeTileModule.imagePadding(p1, function() end),
		imageCornerRadius = SduiBadgeTileModule.imageCornerRadius(p1, function() end),
		isContained = SduiBadgeTileModule.isContained(p1, function() end),
		onActivated = function() end
	}
	BoundTileViewModelModule({
		scope = createScope(),
		inputs = function(_)
			-- upvalues: config (copy)
			return config
		end,
		defaultFocusRef = function()
			return nil
		end,
		peekInputs = function()
			-- upvalues: config (copy)
			return config
		end,
		whileAttached = function(Callback: (any) -> ())
			-- upvalues: createScope (upval)
			Callback((createScope()))
		end
	}).tile(false).onGuiObjectChanged(Instance.new("Frame"))
end

local function _(p1)
	return {
		props = function(_)
			-- upvalues: p1 (copy)
			return p1
		end
	}
end

local function untracked(_)
	return function() end
end

local _ = function()
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
end

DescribeFunction("SduiBadgeTile", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateTestDisplayStoreModule (copy), ExpectFunction (copy), SduiBadgeTileModule (copy), untracked (copy), CountNodesModule (copy), mountTile (copy), ParityCostsModule (copy), AssertWithinCostModule (copy)
	ItFunction("SHOULD default the image padding to the Medium padding token, the corners to round and the image to contained", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval), SduiBadgeTileModule (upval), untracked (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local t = {}
		local config = {
			props = function(_)
				-- upvalues: t (copy)
				return t
			end
		}
		ExpectFunction(SduiBadgeTileModule.imagePadding(config, untracked)).toBeGreaterThan(0)
		ExpectFunction(SduiBadgeTileModule.imageCornerRadius(config, untracked)).toBeGreaterThan(100)
		ExpectFunction(SduiBadgeTileModule.isContained(config, untracked)).toBe(true)
	end)
	ItFunction("SHOULD keep every value the server sets, a false isContained included", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval), SduiBadgeTileModule (upval), untracked (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local config = {
			imagePadding = 3,
			imageCornerRadius = 7,
			isContained = false
		}
		local config1 = {
			props = function(_)
				-- upvalues: config (copy)
				return config
			end
		}
		ExpectFunction(SduiBadgeTileModule.imagePadding(config1, untracked)).toBe(3)
		ExpectFunction(SduiBadgeTileModule.imageCornerRadius(config1, untracked)).toBe(7)
		ExpectFunction(SduiBadgeTileModule.isContained(config1, untracked)).toBe(false)
	end)
	ItFunction("SHOULD cost no more own reactive nodes per tile than lua-apps' SduiTile at mount", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CountNodesModule (upval), mountTile (upval), ExpectFunction (upval), ParityCostsModule (upval), AssertWithinCostModule (upval)
		Callback({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		local t = {}
		local config = {
			props = function(_)
				-- upvalues: t (copy)
				return t
			end
		}
		CountNodesModule(function()
			-- upvalues: mountTile (upval), config (copy)
			mountTile(config)
		end)
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: mountTile (upval), config (copy)
			mountTile(config)
			mountTile(config)
			mountTile(config)
			mountTile(config)
			mountTile(config)
			mountTile(config)
		end)
		ExpectFunction(CountNodesModuleResult.signals / 6).toEqual(ParityCostsModule["discovery-sdui:modules/discovery/server-driven-ui/src/Content/SduiBadgeTile.lua"].mount.luaApps.signals)
		print(`BadgeTile own nodes per tile: {CountNodesModuleResult.signals / 6} signals, {CountNodesModuleResult.computeds / 6} computeds, {CountNodesModuleResult.effects / 6} effects`)
		local config1 = { imagePadding = 3 }
		local config2 = {
			props = function(_)
				-- upvalues: config1 (copy)
				return config1
			end
		}
		CountNodesModule(function()
			-- upvalues: mountTile (upval), config2 (copy)
			mountTile(config2)
		end)
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: mountTile (upval), config2 (copy)
			mountTile(config2)
			mountTile(config2)
			mountTile(config2)
			mountTile(config2)
			mountTile(config2)
			mountTile(config2)
		end)
		ExpectFunction(CountNodesModuleResult1.signals).toBe(CountNodesModuleResult.signals)
		ExpectFunction(CountNodesModuleResult1.computeds).toBe(CountNodesModuleResult.computeds)
		ExpectFunction(CountNodesModuleResult1.effects).toBe(CountNodesModuleResult.effects)
		AssertWithinCostModule(ParityCostsModule["discovery-sdui:modules/discovery/server-driven-ui/src/Content/SduiBadgeTile.lua"].mount, {
			computeds = CountNodesModuleResult.computeds / 6,
			effects = CountNodesModuleResult.effects / 6
		})
	end)
end)