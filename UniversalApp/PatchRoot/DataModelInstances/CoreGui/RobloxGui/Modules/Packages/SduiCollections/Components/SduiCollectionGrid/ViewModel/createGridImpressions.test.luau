local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
Jest.mock(Parent.PageRuntime.attachComponentImpressions, function()
	return function()
		return {
			stamp = function()
				return nil
			end,
			request = function() end
		}
	end
end)
local Flag = false
Jest.mock(Components.SduiCollectionGrid.ViewModel.createGridImpressions, function()
	-- upvalues: Jest (copy), Components (copy), Flag (ref)
	local RequireActualResult = Jest.requireActual(Components.SduiCollectionGrid.ViewModel.createGridImpressions)
	
	return function(p1, p2)
		-- upvalues: Flag (upval), RequireActualResult (copy)
		return if Flag then {
			stamp = function()
				return nil
			end,
			request = function() end
		} else RequireActualResult(p1, p2)
	end
end)
local SduiCollectionGridModule = require(Parent.SduiCollections.Components.SduiCollectionGrid)

local function mountBlock(p1)
	-- upvalues: Flag (ref), Callback (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), CollectionItemSizeModule (copy), SduiCollectionGridModule (copy), SignalsModule (copy)
	Flag = p1
	Callback({ viewport = Vector2.new(800, 600) })
	GetSduiNodeDefinitionsModule().register("DwellProbe", function()
		-- upvalues: InputsMappingFunction (upval)
		return {
			mapping = InputsMappingFunction({
				component = {
					name = "DwellProbe",
					viewModel = function()
						return {}
					end
				},
				inputs = function()
					return {}
				end
			})
		}
	end)
	InstallTestEnvironmentModule()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
	local Items = {}
	
	for i = 1, 6 do
		table.insert(Items, {
			componentType = "DwellProbe",
			props = {},
			analyticsData = { tileType = "Game", universeId = i },
			analyticsContext = { setLocalAnalyticsData = function() end }
		})
	end
	local config = {
		index = 1,
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		},
		analyticsContext = {
			analyticsData = { collectionId = 7, collectionPosition = 1 }
		},
		componentConfig = {
			componentType = "CollectionGrid",
			props = {},
			analyticsContext = {}
		},
		items = Items,
		collectionItemSize = CollectionItemSizeModule.Small,
		itemHeightFromWidth = UDim.new(1, 0)
	}
	
	return function()
		-- upvalues: ViewModelParentModule (copy), SduiCollectionGridModule (upval), SignalsModule (upval), config (copy), ViewModelParentModule2 (copy)
		ViewModelParentModule.createChild(SduiCollectionGridModule.definition, (SignalsModule.createSignal(config)))
		ViewModelParentModule2()
	end
end

DescribeFunction("createGridImpressions nodes", function()
	-- upvalues: ItFunction (copy), CountOwnNodesModule (copy), mountBlock (copy), Flag (ref), ExpectFunction (copy)
	ItFunction("SHOULD create one computed (the dwell observer)", function()
		-- upvalues: CountOwnNodesModule (upval), mountBlock (upval), Flag (upval), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(mountBlock)
		Flag = false
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(0)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBeLessThanOrEqual(1)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(2)
	end)
end)