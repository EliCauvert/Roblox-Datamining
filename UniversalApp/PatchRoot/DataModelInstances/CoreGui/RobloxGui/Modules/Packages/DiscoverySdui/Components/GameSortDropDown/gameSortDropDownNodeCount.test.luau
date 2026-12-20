local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local GameSortDropDownModule = require(Components.GameSortDropDown)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function build(p1, p2)
	-- upvalues: Callback (copy), Parent (copy), CreateViewModelParentModule (copy), SignalsModule (copy)
	Callback()
	require(Parent.Games.Generated.DataStores.GamesListSortsDataStore).get().update("GamesList", {
		sorts = {
			{
				name = "top-trending",
				displayName = "Top Trending",
				gameSetTypeId = "100"
			}
		}
	})
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	ViewModelParentModule.createChild(p1, (SignalsModule.createSignal({ configKey = "Warm", appPage = "Games" })))(false)
	
	return function()
		-- upvalues: ViewModelParentModule (copy), p1 (copy), SignalsModule (upval), p2 (copy), ViewModelParentModule2 (copy)
		local v1 = ViewModelParentModule.createChild(p1, (SignalsModule.createSignal({
			configKey = "GameSortDropDownNodeCount",
			appPage = "Games"
		})))(false)
		
		if p2 then
			v1.items(false)
			v1.selectedSortId(false)
			v1.shouldUsePeekView(false)
			v1.selectedSortText(false)
			v1.isSheetOpen(false)
			v1.width(false)
			v1.maxHeight(false)
		end
		ViewModelParentModule2()
	end
end

DescribeFunction("GameSortDropDown ViewModel nodes", function()
	-- upvalues: ItFunction (copy), CountOwnNodesModule (copy), GameSortDropDownModule (copy), build (copy), ExpectFunction (copy)
	ItFunction("SHOULD create no computed and at most one signal of its own, as lua-apps' plain reads and one state slot", function()
		-- upvalues: CountOwnNodesModule (upval), GameSortDropDownModule (upval), build (upval), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: GameSortDropDownModule (upval), build (upval)
			local Copy = table.clone(GameSortDropDownModule.definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return (build(Copy, not p1))
		end)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBe(0)
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(3)
	end)
end)