local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local PromiseModule = require(Parent.Promise)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local t = {}

local function stub(Name, p1)
	-- upvalues: t (copy)
	local config = {
		name = Name,
		viewModel = function(p2)
			-- upvalues: t (upval), Name (copy)
			t[Name] = p2.inputs
			
			return {}
		end
	}
	
	return {
		definition = if p1 then function()
			-- upvalues: config (copy)
			return config
		end else config
	}
end

Jest.mock(Parent.CollectionViews.Components.VariableItemWidthCarousel, function()
	-- upvalues: stub (copy)
	return (stub("CvVariableItemWidthCarouselStub", true))
end)
local Flag = true
Jest.mock(Parent.CollectionViews.Components.CollectionCarousel, function()
	-- upvalues: Jest (copy), Parent (copy), stub (copy), Flag (ref)
	local RequireActualResult = Jest.requireActual(Parent.CollectionViews.Components.CollectionCarousel)
	local CvCollectionCarouselStub = stub("CvCollectionCarouselStub", true)
	local Copy = table.clone(RequireActualResult)
	
	function Copy.definition(...)
		-- upvalues: Flag (upval), CvCollectionCarouselStub (copy), RequireActualResult (copy)
		return if Flag then CvCollectionCarouselStub.definition() else RequireActualResult.definition(...)
	end
	
	return Copy
end)
local Flag1 = false
local Inputs = nil
Jest.mock(Components.SduiVariableItemWidthCarousel, function()
	-- upvalues: Jest (copy), Components (copy), Inputs (ref), Flag1 (ref)
	local RequireActualResult = Jest.requireActual(Components.SduiVariableItemWidthCarousel)
	local Copy = table.clone(RequireActualResult.definition)
	local ViewModelFunction = Copy.viewModel
	
	function Copy.viewModel(p1)
		-- upvalues: Inputs (upval), Flag1 (upval), ViewModelFunction (copy)
		Inputs = p1.inputs
		
		return if Flag1 then {} else ViewModelFunction(p1)
	end
	
	local Copy1 = table.clone(RequireActualResult)
	Copy1.definition = Copy
	
	return Copy1
end)
Jest.mock(Parent.SduiSharedContent.Components.PlaceholderWrapper, function()
	-- upvalues: stub (copy)
	return (stub("PlaceholderWrapperStub"))
end)
local SduiVariableItemWidthCarouselModule = require(Components.SduiVariableItemWidthCarousel)
local SduiCollectionCarouselModule = require(Components.SduiCollectionCarousel)
local OptionSelectorCollectionModule = require(Components.OptionSelectorCollection)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)

local function inputs(ComponentType)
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
			componentType = ComponentType,
			props = {},
			analyticsContext = {}
		},
		items = {}
	}
end

local function measure(Definition, ComponentType, p1)
	-- upvalues: CountOwnNodesModule (copy), Callback (copy), InstallTestEnvironmentModule (copy), Parent (copy), CreateViewModelParentModule (copy), inputs (copy)
	return CountOwnNodesModule(function(p2)
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), Definition (copy), inputs (upval), ComponentType (copy), p1 (copy)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		require(Parent.SduiRenderer.createSduiNode)
		require(Parent.DesignTokens.getStore)()
		require(Parent.Impressions.Generated.StateStores.VisualizerSwitchStateStore).get()
		require(Parent.AppComposition.getCompositionLayout)()
		require(Parent.CollectionLayout.getMainCollectionLayoutStore)()
		local v1, v2 = CreateViewModelParentModule({ rootKey = "app" })
		local Copy = table.clone(Definition)
		
		if p2 then
			function Copy.viewModel()
				return {}
			end
		end
		return function()
			-- upvalues: v1 (copy), Copy (copy), inputs (upval), ComponentType (upval), p1 (upval), p2 (copy), v2 (copy)
			local v3 = v1.createChild(Copy, function()
				-- upvalues: inputs (upval), ComponentType (upval)
				return (inputs(ComponentType))
			end)(false)
			
			if p1 and not p2 then
				p1(v3)
			end
			v2()
		end
	end)
end

DescribeFunction("sdui-collections ViewModel node budgets", function()
	-- upvalues: Parent (copy), ItFunction (copy), SduiVariableItemWidthCarouselModule (copy), CountOwnNodesModule (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), inputs (copy), ExpectFunction (copy), Flag1 (ref), OptionSelectorCollectionModule (copy), PromiseModule (copy), Inputs (ref), CountNodesModule (copy), SduiCollectionCarouselModule (copy), measure (copy), Flag (ref)
	local config = { signals = 2, computeds = 6, effects = 10 }
	local config1 = { signals = 3, computeds = 7, effects = 11 }
	local PlatformFlagsAllOnProbe, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")
	assert(PlatformFlagsAllOnProbe, "PlatformFlagsAllOnProbe is not readable: the flag mode cannot be told")
	ItFunction("SHOULD build the measured VariableItemWidthCarousel nodes while tracking (open finding E43)", function()
		-- upvalues: SduiVariableItemWidthCarouselModule (upval), CountOwnNodesModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), inputs (upval), ExpectFunction (upval), PlatformFlagsAllOnProbe2 (copy), config1 (copy), config (copy)
		local Definition = SduiVariableItemWidthCarouselModule.definition
		local ComponentType = "VariableItemWidthCarousel"
		local v1 = nil
		ExpectFunction((CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), Definition (copy), inputs (upval), ComponentType (copy), v1 (copy)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			require(Parent.SduiRenderer.createSduiNode)
			require(Parent.DesignTokens.getStore)()
			require(Parent.Impressions.Generated.StateStores.VisualizerSwitchStateStore).get()
			require(Parent.AppComposition.getCompositionLayout)()
			require(Parent.CollectionLayout.getMainCollectionLayoutStore)()
			local v2, v3 = CreateViewModelParentModule({ rootKey = "app" })
			local Copy = table.clone(Definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v2 (copy), Copy (copy), inputs (upval), ComponentType (upval), v1 (upval), p1 (copy), v3 (copy)
				local v4 = v2.createChild(Copy, function()
					-- upvalues: inputs (upval), ComponentType (upval)
					return (inputs(ComponentType))
				end)(false)
				
				if v1 and not p1 then
					v1(v4)
				end
				v3()
			end
		end))).toEqual(if PlatformFlagsAllOnProbe2 == true then config1 else config)
	end)
	ItFunction("SHOULD build the OptionSelectorCollection's own nodes at or below the recorded counts", function()
		-- upvalues: Flag1 (upval), OptionSelectorCollectionModule (upval), CountOwnNodesModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), inputs (upval), ExpectFunction (upval)
		Flag1 = true
		local Definition = OptionSelectorCollectionModule.definition
		local ComponentType = "OptionSelectorCollection"
		local v1 = nil
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), Definition (copy), inputs (upval), ComponentType (copy), v1 (copy)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			require(Parent.SduiRenderer.createSduiNode)
			require(Parent.DesignTokens.getStore)()
			require(Parent.Impressions.Generated.StateStores.VisualizerSwitchStateStore).get()
			require(Parent.AppComposition.getCompositionLayout)()
			require(Parent.CollectionLayout.getMainCollectionLayoutStore)()
			local v2, v3 = CreateViewModelParentModule({ rootKey = "app" })
			local Copy = table.clone(Definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v2 (copy), Copy (copy), inputs (upval), ComponentType (upval), v1 (upval), p1 (copy), v3 (copy)
				local v4 = v2.createChild(Copy, function()
					-- upvalues: inputs (upval), ComponentType (upval)
					return (inputs(ComponentType))
				end)(false)
				
				if v1 and not p1 then
					v1(v4)
				end
				v3()
			end
		end)
		Flag1 = false
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(2)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBeLessThanOrEqual(3)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(3)
	end)
	ItFunction("SHOULD build no node for an option press and allocate at most lua-apps' tables per option", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Flag1 (upval), CreateViewModelParentModule (upval), inputs (upval), PromiseModule (upval), OptionSelectorCollectionModule (upval), Inputs (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		Flag1 = true
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local OptionItemConfigs = {}
		local OptionsData = {}
		
		for i = 1, 6 do
			OptionItemConfigs[i] = {
				componentType = "Chip",
				props = {},
				analyticsContext = {}
			}
			OptionsData[i] = { id = `option{i}` }
		end
		local OptionSelectorCollection = inputs("OptionSelectorCollection")
		OptionSelectorCollection.selectedOption = "option1"
		OptionSelectorCollection.optionItemConfigs = OptionItemConfigs
		OptionSelectorCollection.optionsData = OptionsData
		OptionSelectorCollection.collectionComponent = { componentType = "CollectionGrid" }
		
		function OptionSelectorCollection.onOptionActivated()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.new(function() end)
		end
		
		ViewModelParentModule.createChild(OptionSelectorCollectionModule.definition, function()
			-- upvalues: OptionSelectorCollection (copy)
			return OptionSelectorCollection
		end)(false).optionRow(false)
		local Callback1 = Inputs
		local CallbackResult = Callback1(false)
		local v1 = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: CallbackResult (copy), v1 (ref), Callback1 (copy)
			CallbackResult.items[2].props.onActivated()
			v1 = Callback1(false)
		end)
		Flag1 = false
		ExpectFunction(CountNodesModuleResult).toEqual({ signals = 0, computeds = 0, effects = 0 })
		local Count = 0
		
		for i1 = 1, 6 do
			if v1.items[i1] ~= CallbackResult.items[i1] then
				Count += 1
			end
			if v1.items[i1].props ~= CallbackResult.items[i1].props then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(12)
		ExpectFunction(Count).toBeLessThanOrEqual(18)
		ExpectFunction(Count + 11).toBeLessThanOrEqual(29)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD build no node for the OptionSelectorCollection's List rows collection", function()
		-- upvalues: OptionSelectorCollectionModule (upval), CountOwnNodesModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), inputs (upval), ExpectFunction (upval)
		local Definition = OptionSelectorCollectionModule.definition
		local ComponentType = "OptionSelectorCollection"
		local v2 = nil
		local Definition1 = OptionSelectorCollectionModule.definition
		
		local function v58(p1)
			p1.getCollection(false)
		end
		
		local ComponentType1 = "OptionSelectorCollection"
		ExpectFunction((CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), Definition1 (copy), inputs (upval), ComponentType1 (copy), v58 (copy)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			require(Parent.SduiRenderer.createSduiNode)
			require(Parent.DesignTokens.getStore)()
			require(Parent.Impressions.Generated.StateStores.VisualizerSwitchStateStore).get()
			require(Parent.AppComposition.getCompositionLayout)()
			require(Parent.CollectionLayout.getMainCollectionLayoutStore)()
			local v3, v4 = CreateViewModelParentModule({ rootKey = "app" })
			local Copy = table.clone(Definition1)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v3 (copy), Copy (copy), inputs (upval), ComponentType1 (upval), v58 (upval), p1 (copy), v4 (copy)
				local v5 = v3.createChild(Copy, function()
					-- upvalues: inputs (upval), ComponentType1 (upval)
					return (inputs(ComponentType1))
				end)(false)
				
				if v58 and not p1 then
					v58(v5)
				end
				v4()
			end
		end))).toEqual((CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), Definition (copy), inputs (upval), ComponentType (copy), v2 (copy)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			require(Parent.SduiRenderer.createSduiNode)
			require(Parent.DesignTokens.getStore)()
			require(Parent.Impressions.Generated.StateStores.VisualizerSwitchStateStore).get()
			require(Parent.AppComposition.getCompositionLayout)()
			require(Parent.CollectionLayout.getMainCollectionLayoutStore)()
			local v3, v4 = CreateViewModelParentModule({ rootKey = "app" })
			local Copy = table.clone(Definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v3 (copy), Copy (copy), inputs (upval), ComponentType (upval), v2 (upval), p1 (copy), v4 (copy)
				local v5 = v3.createChild(Copy, function()
					-- upvalues: inputs (upval), ComponentType (upval)
					return (inputs(ComponentType))
				end)(false)
				
				if v2 and not p1 then
					v2(v5)
				end
				v4()
			end
		end)))
	end)
	ItFunction("SHOULD build no node for the CollectionCarousel's scroll report", function()
		-- upvalues: SduiCollectionCarouselModule (upval), CountOwnNodesModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), inputs (upval), ExpectFunction (upval)
		local Definition = SduiCollectionCarouselModule.definition
		local ComponentType = "CollectionCarousel"
		local v2 = nil
		local Definition1 = SduiCollectionCarouselModule.definition
		
		local function v64(p1)
			p1.sendScrollEvent(false)
		end
		
		local ComponentType1 = "CollectionCarousel"
		ExpectFunction((CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), Definition1 (copy), inputs (upval), ComponentType1 (copy), v64 (copy)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			require(Parent.SduiRenderer.createSduiNode)
			require(Parent.DesignTokens.getStore)()
			require(Parent.Impressions.Generated.StateStores.VisualizerSwitchStateStore).get()
			require(Parent.AppComposition.getCompositionLayout)()
			require(Parent.CollectionLayout.getMainCollectionLayoutStore)()
			local v3, v4 = CreateViewModelParentModule({ rootKey = "app" })
			local Copy = table.clone(Definition1)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v3 (copy), Copy (copy), inputs (upval), ComponentType1 (upval), v64 (upval), p1 (copy), v4 (copy)
				local v5 = v3.createChild(Copy, function()
					-- upvalues: inputs (upval), ComponentType1 (upval)
					return (inputs(ComponentType1))
				end)(false)
				
				if v64 and not p1 then
					v64(v5)
				end
				v4()
			end
		end))).toEqual((CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), Definition (copy), inputs (upval), ComponentType (copy), v2 (copy)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			require(Parent.SduiRenderer.createSduiNode)
			require(Parent.DesignTokens.getStore)()
			require(Parent.Impressions.Generated.StateStores.VisualizerSwitchStateStore).get()
			require(Parent.AppComposition.getCompositionLayout)()
			require(Parent.CollectionLayout.getMainCollectionLayoutStore)()
			local v3, v4 = CreateViewModelParentModule({ rootKey = "app" })
			local Copy = table.clone(Definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v3 (copy), Copy (copy), inputs (upval), ComponentType (upval), v2 (upval), p1 (copy), v4 (copy)
				local v5 = v3.createChild(Copy, function()
					-- upvalues: inputs (upval), ComponentType (upval)
					return (inputs(ComponentType))
				end)(false)
				
				if v2 and not p1 then
					v2(v5)
				end
				v4()
			end
		end)))
	end)
	ItFunction("SHOULD hold the CollectionCarousel's own nodes at the count it had before the List row estimate", function()
		-- upvalues: ExpectFunction (upval), measure (upval), SduiCollectionCarouselModule (upval), PlatformFlagsAllOnProbe2 (copy)
		ExpectFunction(measure(SduiCollectionCarouselModule.definition, "CollectionCarousel")).toEqual(if PlatformFlagsAllOnProbe2 == true then { signals = 5, computeds = 22, effects = 12 } else { signals = 4, computeds = 21, effects = 11 })
	end)
	local config2 = { signals = 21, computeds = 28, effects = 18 }
	local config3 = { signals = 22, computeds = 29, effects = 19 }
	ItFunction("SHOULD build the CollectionCarousel's nodes with its collection-views carousel at the measured counts", function()
		-- upvalues: Flag (upval), SduiCollectionCarouselModule (upval), CountOwnNodesModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), inputs (upval), ExpectFunction (upval), PlatformFlagsAllOnProbe2 (copy), config3 (copy), config2 (copy)
		Flag = false
		local Definition = SduiCollectionCarouselModule.definition
		local ComponentType = "CollectionCarousel"
		local v2 = nil
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), Definition (copy), inputs (upval), ComponentType (copy), v2 (copy)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			require(Parent.SduiRenderer.createSduiNode)
			require(Parent.DesignTokens.getStore)()
			require(Parent.Impressions.Generated.StateStores.VisualizerSwitchStateStore).get()
			require(Parent.AppComposition.getCompositionLayout)()
			require(Parent.CollectionLayout.getMainCollectionLayoutStore)()
			local v3, v4 = CreateViewModelParentModule({ rootKey = "app" })
			local Copy = table.clone(Definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v3 (copy), Copy (copy), inputs (upval), ComponentType (upval), v2 (upval), p1 (copy), v4 (copy)
				local v5 = v3.createChild(Copy, function()
					-- upvalues: inputs (upval), ComponentType (upval)
					return (inputs(ComponentType))
				end)(false)
				
				if v2 and not p1 then
					v2(v5)
				end
				v4()
			end
		end)
		local Definition1 = SduiCollectionCarouselModule.definition
		
		local function v71(p1)
			p1.estimatedListHeight(false)
		end
		
		local ComponentType1 = "CollectionCarousel"
		local CountOwnNodesModuleResult1 = CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), Parent (upval), CreateViewModelParentModule (upval), Definition1 (copy), inputs (upval), ComponentType1 (copy), v71 (copy)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			require(Parent.SduiRenderer.createSduiNode)
			require(Parent.DesignTokens.getStore)()
			require(Parent.Impressions.Generated.StateStores.VisualizerSwitchStateStore).get()
			require(Parent.AppComposition.getCompositionLayout)()
			require(Parent.CollectionLayout.getMainCollectionLayoutStore)()
			local v3, v4 = CreateViewModelParentModule({ rootKey = "app" })
			local Copy = table.clone(Definition1)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: v3 (copy), Copy (copy), inputs (upval), ComponentType1 (upval), v71 (upval), p1 (copy), v4 (copy)
				local v5 = v3.createChild(Copy, function()
					-- upvalues: inputs (upval), ComponentType1 (upval)
					return (inputs(ComponentType1))
				end)(false)
				
				if v71 and not p1 then
					v71(v5)
				end
				v4()
			end
		end)
		Flag = true
		ExpectFunction(CountOwnNodesModuleResult).toEqual(if PlatformFlagsAllOnProbe2 == true then config3 else config2)
		ExpectFunction(CountOwnNodesModuleResult1).toEqual(CountOwnNodesModuleResult)
	end)
end)