local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SduiDeferredItemStubModule = require(Parent.SduiBuilder.PropBuilder.SduiDeferredItemStub)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
local Count = 0
Jest.mock(Parent.SduiCollections.createItemRecords, function()
	-- upvalues: Jest (copy), Parent (copy), Count (ref)
	local RequireActualResult = Jest.requireActual(Parent.SduiCollections.createItemRecords)
	
	return function(Tbl)
		-- upvalues: Count (upval), RequireActualResult (copy)
		local Copy = table.clone(Tbl)
		local ZIndexOfFunction = Tbl.zIndexOf
		
		function Copy.zIndexOf(p1)
			-- upvalues: Count (upval), ZIndexOfFunction (copy)
			Count += 1
			
			return if ZIndexOfFunction then ZIndexOfFunction(p1) else nil
		end
		
		return RequireActualResult(Copy)
	end
end)
local SduiCollectionCarouselModule = require(Parent.SduiCollections.Components.SduiCollectionCarousel)
local SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionCarouselLua = ParityCostsModule["sdui-collections:modules/discovery/server-driven-ui/src/Content/Collections/SduiCollectionCarousel.lua"]
local LISTFIELDS = SduiDeferredItemStubModule.LIST_FIELDS

local function makeStub()
	-- upvalues: LISTFIELDS (copy)
	local config = { isPlaceholder = false }
	setmetatable(config, {
		__index = function(p1, p2)
			-- upvalues: LISTFIELDS (upval)
			if p2 == "isBlank" then
				return false
			elseif LISTFIELDS[p2] then
				return nil
			else
				setmetatable(p1, nil)
				p1.componentType = "PlainProbe"
				p1.props = {}
				p1.analyticsData = {}
				p1.analyticsContext = { setLocalAnalyticsData = function() end }
				
				return p1[p2]
			end
		end
	})
	
	return config
end

local function firstLayout(p1)
	-- upvalues: Count (ref), CountNodesModule (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), makeStub (copy), SduiCollectionCarouselModule (copy)
	Count = 0
	
	local function Dispose() end
	
	local config = { viewModel = nil }
	
	return CountNodesModule(function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), Dispose (ref), p1 (copy), makeStub (upval), SduiCollectionCarouselModule (upval), config (copy)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		Dispose = ViewModelParentModule2
		local Items = {}
		
		for _ = 1, p1 do
			table.insert(Items, (makeStub()))
		end
		local ViewModel = ViewModelParentModule.createChild(SduiCollectionCarouselModule.definition, function()
			-- upvalues: Items (copy)
			return {
				index = 1,
				sduiContext = {
					appPage = "Home",
					dataUpdatedTimestamp = 0,
					dependencies = {
						logger = {
							reportError = function() end,
							reportCounter = function() end
						}
					}
				},
				analyticsContext = {
					analyticsData = { collectionId = 7, collectionPosition = 1 }
				},
				componentConfig = {
					componentType = "CollectionCarousel",
					props = {},
					analyticsContext = {}
				},
				items = Items
			}
		end)(false)
		ViewModel.estimatedListHeight(false)
		config.viewModel = ViewModel
	end), Count, { viewModel = config.viewModel, dispose = Dispose }
end

DescribeFunction("SduiCollectionCarousel lazy items", function()
	-- upvalues: ItFunction (copy), firstLayout (copy), Count (ref), ExpectFunction (copy), AssertWithinCostModule (copy), SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionCarouselLua (copy)
	ItFunction("SHOULD make no computed and no record for an item outside the window at the first layout", function()
		-- upvalues: firstLayout (upval), Count (upval), ExpectFunction (upval), AssertWithinCostModule (upval), SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionCarouselLua (upval)
		local FirstLayoutResult, FirstLayoutResult2, FirstLayoutResult3 = firstLayout(20)
		FirstLayoutResult3.dispose()
		local FirstLayoutResult1, FirstLayoutResult2_1, FirstLayoutResult3_1 = firstLayout(40)
		local Count1 = Count
		FirstLayoutResult3_1.viewModel.carousel(false).mountedItems(false)(false).itemRecords.at(40)
		ExpectFunction(Count - Count1).toBe(1)
		FirstLayoutResult3_1.dispose()
		AssertWithinCostModule(SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionCarouselLua.firstLayout, {
			computeds = (FirstLayoutResult1.computeds - FirstLayoutResult.computeds) / 20,
			tables = FirstLayoutResult2_1 - FirstLayoutResult2
		})
	end)
end)