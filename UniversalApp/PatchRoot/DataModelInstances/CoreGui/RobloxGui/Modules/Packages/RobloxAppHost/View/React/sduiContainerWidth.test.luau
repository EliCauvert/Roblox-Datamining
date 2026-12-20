local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local LayoutValueSetModule = require(Parent.AppComposition.LayoutValueSet)
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
local ResolveItemsPerRowModule = require(Parent.CollectionLayout.resolveItemsPerRow)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule = require(Parent.RobloxAppHost.pageFixtures)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local NodeFunction = require(Parent.SduiRenderer.createSduiNode).node
local SignalsModule = require(Parent.Signals)
local PageFixturesModule1 = require(Parent.PageFixtures.PageFixtures)
AfterEachFunction(function()
	-- upvalues: SetRuntimeHostFunction (copy), Jest (copy)
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function find(p1, Name)
	-- upvalues: find (copy)
	if p1.name == Name then
		return p1
	end
	local FindResult = nil
	for _, child in p1.children do
		FindResult = find(child, Name)
		
		if FindResult then
			return FindResult
		end
	end
	return nil
end

local function findIn(Name)
	-- upvalues: GetFunction (copy), find (copy)
	local FindResult = nil
	local value1 = nil
	for _, value in GetFunction().roots() do
		if value.name == Name then
			value1 = value
		else
			value1 = nil
			
			for _, child in value.children do
				FindResult = find(child, Name)
				
				if FindResult then
					value1 = FindResult
					break
				end
			end
		end
		if value1 then
			return value1
		end
	end
	return nil
end

local function carouselViewModel(p2)
	-- upvalues: carouselViewModel (copy)
	if p2.name == "CollectionCarousel" then
		local ViewModel = p2.viewModel
		
		if ViewModel.containerWidth ~= nil then
			return ViewModel
		end
	end
	local CarouselViewModelResult = nil
	for _, child in p2.children do
		CarouselViewModelResult = carouselViewModel(child)
		
		if CarouselViewModelResult then
			return CarouselViewModelResult
		end
	end
	return nil
end

local function _(p3)
	-- upvalues: carouselViewModel (copy)
	local v1 = nil
	repeat
		if p3.name == "CollectionCarousel" then
			local ViewModel = p3.viewModel
			
			if ViewModel.containerWidth ~= nil then
				v1 = ViewModel
				break
			end
		end
		v1 = nil
		local CarouselViewModelResult = nil
		
		for _, child in p3.children do
			CarouselViewModelResult = carouselViewModel(child)
			
			if CarouselViewModelResult then
				v1 = CarouselViewModelResult
				break
			end
		end
	until true
	return if v1 and v1.containerWidth then v1.containerWidth(false)(false) else nil
end

local function chartsCarouselNode()
	-- upvalues: CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule (copy), PageFixturesModule1 (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), WaitUntilModule (copy), findIn (copy), NodeFunction (copy)
	SetRuntimeHostFunction((CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule({
			Charts = { fixtures = PageFixturesModule1.Charts.fixtures }
		})
	})))
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	Callback(PageFixturesModule1.Charts.load(), {})
	local v1 = nil
	WaitUntilModule(function(): boolean
		-- upvalues: findIn (upval), NodeFunction (upval), v1 (ref)
		local VerticalFeed = findIn("VerticalFeed")
		local RowsResult = if VerticalFeed then VerticalFeed.viewModel.rows(false) else {}
		local NodeResult = nil
		for _, value in RowsResult do
			local NoNode: boolean = value.node == nil or not findIn("CollectionCarousel")
			
			if not NoNode then
				NodeResult = NodeFunction(value.node)
				local ComponentConfig = NodeResult.props(false).componentConfig
				NoNode = ComponentConfig == nil or ComponentConfig.componentType ~= "CollectionCarousel"
			end
			if not NoNode then
				v1 = NodeResult
				
				return true
			end
		end
		return false
	end, "the Charts fixture's carousel")
	
	return v1
end

local function paddedView(Offset, ComponentConfig)
	-- upvalues: SignalsModule (copy)
	return {
		__isClientBinding = true,
		componentType = "View",
		hasBindings = true,
		props = {
			size = UDim2.fromScale(1, 0),
			padding = UDim.new(0, Offset)
		},
		propSignals = {
			children = SignalsModule.createSignal({ data = { ComponentConfig } })
		},
		nestedComponentConfigListPropSignalNames = { children = true },
		analyticsContext = ComponentConfig.analyticsContext
	}
end

local function own(p3, Config, p4)
	-- upvalues: SignalsModule (copy), CreateScopedCollectionLayoutStoreModule (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), ExpectFunction (copy), findIn (copy), carouselViewModel (copy)
	local Signal, Signal2 = SignalsModule.createSignal(1200)
	local Computed = SignalsModule.createComputed(function(p5)
		-- upvalues: Signal (copy), p4 (copy)
		return Signal(p5) + 2 * (p4 or 0)
	end)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
		rootKey = "s4e",
		page = {
			scrollStore = {},
			pullToRefresh = {},
			registrations = {},
			layoutStore = CreateScopedCollectionLayoutStoreModule(nil, Computed),
			contentWidth = Signal,
			contentHeight = SignalsModule.createSignal(0),
			canvasPadding = SignalsModule.createComputed(function(p5)
				-- upvalues: Computed (copy), Signal (copy)
				return Computed(p5) - Signal(p5)
			end),
			canvasMargin = SignalsModule.createSignal(p4 or 0),
			showLoading = SignalsModule.createSignal(false),
			hasWaitedForLoading = SignalsModule.createSignal(false),
			replacesBody = SignalsModule.createSignal(false)
		}
	})
	local ViewModel = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
		debugName = "s4e",
		config = Config,
		sduiContext = p3.sduiContext(false)
	})))(false)
	while ViewModel ~= nil and ViewModel.componentType == "View" do
		local Children = ViewModel.lists("children", false)
		ViewModel = if Children == nil or Children[1] == nil then nil else Children[1].viewModel
	end
	ExpectFunction(ViewModel).never.toBeNil()
	
	return ViewModelParentModule, function(p5)
		-- upvalues: Signal2 (copy), findIn (upval), carouselViewModel (upval)
		Signal2(p5)
		task.wait()
		local S4e = findIn("s4e")
		local v2 = nil
		
		if not S4e then
			return nil
		end
		repeat
			if S4e.name == "CollectionCarousel" then
				local ViewModel = S4e.viewModel
				
				if ViewModel.containerWidth ~= nil then
					v2 = ViewModel
					break
				end
			end
			v2 = nil
			local CarouselViewModelResult = nil
			
			for _, child in S4e.children do
				CarouselViewModelResult = carouselViewModel(child)
				
				if CarouselViewModelResult then
					v2 = CarouselViewModelResult
					break
				end
			end
		until true
		return if v2 and v2.containerWidth then v2.containerWidth(false)(false) else nil
	end, ViewModelParentModule2
end

DescribeFunction("a collection in a padded SDUI View", function()
	-- upvalues: ItFunction (copy), chartsCarouselNode (copy), own (copy), paddedView (copy), ExpectFunction (copy), findIn (copy), carouselViewModel (copy), GetRuntimeHostFunction (copy), ResolveItemsPerRowModule (copy), LayoutValueSetModule (copy)
	ItFunction("lays out in the parent's width less 2P, first build and after 1200 -> 500", function()
		-- upvalues: chartsCarouselNode (upval), own (upval), paddedView (upval), ExpectFunction (upval)
		local ChartsCarouselNodeResult = chartsCarouselNode()
		local _, OwnResult2, OwnResult3 = own(ChartsCarouselNodeResult, (paddedView(24, ChartsCarouselNodeResult.props(false).componentConfig)))
		ExpectFunction(OwnResult2(1200)).toBe(1152)
		ExpectFunction(OwnResult2(500)).toBe(452)
		OwnResult3()
	end)
	ItFunction("composes two padded Views", function()
		-- upvalues: chartsCarouselNode (upval), own (upval), paddedView (upval), ExpectFunction (upval)
		local ChartsCarouselNodeResult = chartsCarouselNode()
		local _, OwnResult2, OwnResult3 = own(ChartsCarouselNodeResult, (paddedView(24, (paddedView(12, ChartsCarouselNodeResult.props(false).componentConfig)))))
		ExpectFunction(OwnResult2(1200)).toBe(1128)
		ExpectFunction(OwnResult2(500)).toBe(428)
		OwnResult3()
	end)
	ItFunction("computes items per row from the canvas with its margins at page level, as lua-apps does", function()
		-- upvalues: chartsCarouselNode (upval), own (upval), paddedView (upval), findIn (upval), carouselViewModel (upval), GetRuntimeHostFunction (upval), ExpectFunction (upval), ResolveItemsPerRowModule (upval), LayoutValueSetModule (upval)
		local ChartsCarouselNodeResult = chartsCarouselNode()
		local _, OwnResult2, OwnResult3 = own(ChartsCarouselNodeResult, paddedView(0, ChartsCarouselNodeResult.props(false).componentConfig), 100)
		OwnResult2(900)
		local S4e = findIn("s4e")
		local v2 = nil
		repeat
			if S4e.name == "CollectionCarousel" then
				local ViewModel = S4e.viewModel
				
				if ViewModel.containerWidth ~= nil then
					v2 = ViewModel
					break
				end
			end
			v2 = nil
			local CarouselViewModelResult = nil
			
			for _, child in S4e.children do
				CarouselViewModelResult = carouselViewModel(child)
				
				if CarouselViewModelResult then
					v2 = CarouselViewModelResult
					break
				end
			end
		until true
		ExpectFunction(v2.itemsPerRow(false)).toBe(ResolveItemsPerRowModule(LayoutValueSetModule, 1100 / GetRuntimeHostFunction().getDisplayStore().getPlatformScale(false), (v2.collectionItemSize(false))))
		ExpectFunction(v2.containerWidth(false)(false)).toBe(900)
		OwnResult3()
	end)
	ItFunction("computes items per row for that narrower width, not the page canvas's", function()
		-- upvalues: chartsCarouselNode (upval), own (upval), paddedView (upval), findIn (upval), carouselViewModel (upval), GetRuntimeHostFunction (upval), ResolveItemsPerRowModule (upval), LayoutValueSetModule (upval), ExpectFunction (upval)
		local ChartsCarouselNodeResult = chartsCarouselNode()
		local _, OwnResult2, OwnResult3 = own(ChartsCarouselNodeResult, (paddedView(200, ChartsCarouselNodeResult.props(false).componentConfig)))
		OwnResult2(1200)
		local S4e = findIn("s4e")
		local v2 = nil
		repeat
			if S4e.name == "CollectionCarousel" then
				local ViewModel = S4e.viewModel
				
				if ViewModel.containerWidth ~= nil then
					v2 = ViewModel
					break
				end
			end
			v2 = nil
			local CarouselViewModelResult = nil
			
			for _, child in S4e.children do
				CarouselViewModelResult = carouselViewModel(child)
				
				if CarouselViewModelResult then
					v2 = CarouselViewModelResult
					break
				end
			end
		until true
		local CollectionItemSizeResult = v2.collectionItemSize(false)
		local PlatformScale = GetRuntimeHostFunction().getDisplayStore().getPlatformScale(false)
		
		local function itemsPerRowAt(p5)
			-- upvalues: ResolveItemsPerRowModule (upval), LayoutValueSetModule (upval), PlatformScale (copy), CollectionItemSizeResult (copy)
			return ResolveItemsPerRowModule(LayoutValueSetModule, p5 / PlatformScale, CollectionItemSizeResult)
		end
		
		ExpectFunction(v2.itemsPerRow(false)).toBe(itemsPerRowAt(800))
		ExpectFunction(v2.itemsPerRow(false)).never.toBe(itemsPerRowAt(1200))
		OwnResult2(500)
		ExpectFunction(v2.itemsPerRow(false)).toBe(itemsPerRowAt(100))
		OwnResult3()
	end)
end)