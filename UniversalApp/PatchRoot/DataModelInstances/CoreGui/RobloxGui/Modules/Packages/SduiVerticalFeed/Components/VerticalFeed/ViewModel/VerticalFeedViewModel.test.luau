local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local SignalsModule = require(Parent.Signals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DriveScrollModule = require(Parent.Dev.PageRuntimeDev.driveScroll)
local ConnectEndReachedModule = require(Parent.PageRuntime.connectEndReached)
local PageScrollStoreModule = require(Parent.PageRuntime.PageScrollStore)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local GetSduiPoolStoreFunction = require(Parent.SduiBuilder.SduiPoolStore).getSduiPoolStore
local GcProbeModule = require(Parent.Dev.HostDev.TestHelpers.gcProbe)
local VerticalFeedModule = require(Components.VerticalFeed)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
local List1 = {}
AfterEachFunction(function()
	-- upvalues: List (copy), List1 (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
	table.clear(List1)
end)

local function _(p1)
	-- upvalues: GetSduiPoolStoreFunction (copy), List1 (copy)
	local SduiPoolStore = GetSduiPoolStoreFunction(p1)
	table.insert(List1, SduiPoolStore)
	
	return SduiPoolStore
end

local Count = 0
local v1 = 0

local function createFake(Tbl)
	-- upvalues: Count (ref)
	local Copy = table.clone(Tbl)
	Copy.SelectionChanged = {
		Connect = function()
			-- upvalues: Count (upval)
			Count += 1
			
			return { Disconnect = function() end }
		end
	}
	
	function Copy:GetPropertyChangedSignal(_)
		-- upvalues: Count (upval)
		return {
			Connect = function()
				-- upvalues: Count (upval)
				Count += 1
				
				return { Disconnect = function() end }
			end
		}
	end
	
	return Copy
end

local function config(IsPlaceholder)
	return {
		componentType = "Item",
		isPlaceholder = IsPlaceholder,
		analyticsContext = { setLocalAnalyticsData = function() end }
	}
end

local function createSduiContext()
	return {
		appPage = "Test",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = {
				reportError = function() end,
				reportCounter = function() end
			}
		}
	}
end

local function createFeed(FnResult, Callback1: (any) -> (), Callback2, p1, p2)
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), PageScrollStoreModule (copy), List (copy), ConnectEndReachedModule (copy), createFake (copy), CreateViewModelParentModule (copy), CreateScopedCollectionLayoutStoreModule (copy), GetMainCollectionLayoutStoreModule (copy), SignalsModule (copy), v1 (ref), Count (ref), VerticalFeedModule (copy), createSduiContext (copy), config (copy)
	Callback()
	InstallTestEnvironmentModule()
	local PageScrollStoreModuleResult = PageScrollStoreModule()
	table.insert(List, ConnectEndReachedModule(PageScrollStoreModuleResult, {}))
	PageScrollStoreModuleResult.setScrollingFrame((createFake({
		CanvasPosition = Vector2.new(0, 0),
		AbsoluteCanvasSize = Vector2.new(0, 1000),
		AbsoluteWindowSize = Vector2.new(0, 200),
		AbsolutePosition = Vector2.new(0, 0)
	})))
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
		page = {
			scrollStore = PageScrollStoreModuleResult,
			pullToRefresh = {},
			registrations = {
				registerEndReached = PageScrollStoreModuleResult.registerEndReached
			},
			layoutStore = CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), (SignalsModule.createSignal(1280))),
			contentWidth = SignalsModule.createSignal(1280),
			canvasPadding = SignalsModule.createSignal(0),
			canvasMargin = SignalsModule.createSignal(0),
			contentHeight = SignalsModule.createSignal(0),
			showLoading = SignalsModule.createSignal(false),
			hasWaitedForLoading = SignalsModule.createSignal(false)
		}
	})
	table.insert(List, ViewModelParentModule2)
	local v2 = nil
	
	local function build()
		-- upvalues: v1 (upval), Count (upval), VerticalFeedModule (upval), p2 (copy), v2 (ref), ViewModelParentModule (copy), Callback2 (copy), createSduiContext (upval), p1 (copy), config (upval), FnResult (copy)
		v1 = Count
		local Copy = table.clone(VerticalFeedModule.definition)
		
		if p2 then
			function Copy.viewModel()
				return {}
			end
		end
		v2 = ViewModelParentModule.createChild(Copy, function(p3)
			-- upvalues: Callback2 (upval), createSduiContext (upval), p1 (upval), config (upval), FnResult (upval)
			if Callback2 then
				Callback2(p3)
			end
			return {
				thresholdFromEnd = 100,
				isRootFeed = true,
				sduiContext = createSduiContext(),
				feedItems = p1 or {
					config(false),
					config(false),
					config(true),
					(config(true))
				},
				onScrollToEnd = FnResult
			}
		end)()
	end
	
	if Callback1 then
		Callback1(build)
	else
		build()
	end
	if v2 and not p2 then
		v2.onContentRef((createFake({})))
	end
	return v2, PageScrollStoreModuleResult
end

DescribeFunction("VerticalFeed load-more", function()
	-- upvalues: ItFunction (copy), Jest (copy), createFeed (copy), createFake (copy), DriveScrollModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD fire once at the end of the real content, ahead of the canvas end", function()
		-- upvalues: Jest (upval), createFeed (upval), createFake (upval), DriveScrollModule (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local Feed, Feed2 = createFeed(FnResult)
		Feed.rows(false)[3].ref((createFake({ AbsolutePosition = Vector2.new(0, 500) })))
		DriveScrollModule.scrollTo(Feed2, 190)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		DriveScrollModule.scrollTo(Feed2, 210)
		DriveScrollModule.scrollTo(Feed2, 260)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD NOT fire on a canvas whose rows have not laid out, only once the end marker is measured", function()
		-- upvalues: Jest (upval), createFeed (upval), DriveScrollModule (upval), ExpectFunction (upval), createFake (upval)
		local FnResult = Jest.fn()
		local Feed, Feed2 = createFeed(FnResult)
		DriveScrollModule.setViewport(Feed2, 605)
		Feed2.setContentHeight(684)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		Feed2.setContentHeight(8746)
		Feed.rows(false)[3].ref((createFake({ AbsolutePosition = Vector2.new(0, 1478) })))
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		DriveScrollModule.scrollTo(Feed2, 783)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD keep the new end marker when the old marker's release lands after it", function()
		-- upvalues: Jest (upval), createFeed (upval), createFake (upval), DriveScrollModule (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local Feed, Feed2 = createFeed(FnResult)
		local RowsResult = Feed.rows(false)
		RowsResult[3].ref((createFake({ AbsolutePosition = Vector2.new(0, 500) })))
		RowsResult[3].ref(nil)
		RowsResult[3].ref((createFake({ AbsolutePosition = Vector2.new(0, 700) })))
		DriveScrollModule.scrollTo(Feed2, 300)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		DriveScrollModule.scrollTo(Feed2, 450)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
end)
DescribeFunction("VerticalFeed sticky items", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), PageScrollStoreModule (copy), CreateViewModelParentModule (copy), CreateScopedCollectionLayoutStoreModule (copy), GetMainCollectionLayoutStoreModule (copy), SignalsModule (copy), List (copy), VerticalFeedModule (copy), createSduiContext (copy), config (copy), ExpectFunction (copy)
	ItFunction("SHOULD register with the page frame before the feed's View mounts", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), PageScrollStoreModule (upval), CreateViewModelParentModule (upval), CreateScopedCollectionLayoutStoreModule (upval), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), List (upval), VerticalFeedModule (upval), createSduiContext (upval), config (upval), ExpectFunction (upval)
		Callback()
		InstallTestEnvironmentModule()
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local List1 = {}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			page = {
				scrollStore = PageScrollStoreModuleResult,
				pullToRefresh = {},
				registrations = {
					registerEndReached = PageScrollStoreModuleResult.registerEndReached,
					registerSticky = function(p1)
						-- upvalues: List1 (copy)
						table.insert(List1, p1)
						
						return function() end
					end,
					registerTopInset = function()
						return function() end
					end
				},
				layoutStore = CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), (SignalsModule.createSignal(1280))),
				contentWidth = SignalsModule.createSignal(1280),
				canvasPadding = SignalsModule.createSignal(0),
				canvasMargin = SignalsModule.createSignal(0),
				contentHeight = SignalsModule.createSignal(0),
				showLoading = SignalsModule.createSignal(false),
				hasWaitedForLoading = SignalsModule.createSignal(false)
			}
		})
		table.insert(List, ViewModelParentModule2)
		ViewModelParentModule.createChild(VerticalFeedModule.definition, function()
			-- upvalues: createSduiContext (upval), config (upval)
			return {
				isRootFeed = true,
				thresholdFromEnd = 0,
				sduiContext = createSduiContext(),
				feedItems = { (config(false)) },
				stickyItems = { (config(false)) }
			}
		end)()
		ExpectFunction(#List1).toBe(1)
		local HeaderResult = List1[1].viewModel.header(false)
		ExpectFunction(#HeaderResult.rows).toBe(1)
		
		for _, row in HeaderResult.rows do
			ExpectFunction(row.impressionStamp).toBeNil()
		end
	end)
end)
DescribeFunction("VerticalFeed top inset", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), PageScrollStoreModule (copy), CreateViewModelParentModule (copy), CreateScopedCollectionLayoutStoreModule (copy), GetMainCollectionLayoutStoreModule (copy), SignalsModule (copy), List (copy), VerticalFeedModule (copy), createSduiContext (copy), config (copy), ExpectFunction (copy)
	for _, value in {
		{ name = "sticky items", sticky = true, inset = 16 },
		{ name = "no sticky items", sticky = false, inset = 0 }
	} do
		ItFunction(`SHOULD hand the root feed's top gap to the page frame ({value.name})`, function()
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), PageScrollStoreModule (upval), CreateViewModelParentModule (upval), CreateScopedCollectionLayoutStoreModule (upval), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), List (upval), VerticalFeedModule (upval), createSduiContext (upval), config (upval), value (copy), ExpectFunction (upval)
			Callback()
			InstallTestEnvironmentModule()
			local PageScrollStoreModuleResult = PageScrollStoreModule()
			local List1 = {}
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
				page = {
					scrollStore = PageScrollStoreModuleResult,
					pullToRefresh = {},
					registrations = {
						registerEndReached = PageScrollStoreModuleResult.registerEndReached,
						registerSticky = function()
							return function() end
						end,
						registerTopInset = function(p1)
							-- upvalues: List1 (copy)
							table.insert(List1, p1)
							
							return function() end
						end
					},
					layoutStore = CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), (SignalsModule.createSignal(1280))),
					contentWidth = SignalsModule.createSignal(1280),
					canvasPadding = SignalsModule.createSignal(0),
					canvasMargin = SignalsModule.createSignal(0),
					contentHeight = SignalsModule.createSignal(0),
					showLoading = SignalsModule.createSignal(false),
					hasWaitedForLoading = SignalsModule.createSignal(false)
				}
			})
			table.insert(List, ViewModelParentModule2)
			local v2 = ViewModelParentModule.createChild(VerticalFeedModule.definition, function()
				-- upvalues: createSduiContext (upval), config (upval), value (upval)
				return {
					isRootFeed = true,
					thresholdFromEnd = 0,
					sduiContext = createSduiContext(),
					feedItems = { (config(false)) },
					stickyItems = if value.sticky then { (config(false)) } else nil
				}
			end)()
			ExpectFunction(List1).toEqual(if value.inset > 0 then { value.inset } else {})
			ExpectFunction(v2.stickyGap(false)).toBeNil()
			ExpectFunction(v2.topMargin(false)).toBeNil()
		end)
	end
end)
DescribeFunction("VerticalFeed bottom padding", function()
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), PageScrollStoreModule (copy), CreateChromeLayoutStoreModule (copy), CreateViewModelParentModule (copy), CreateScopedCollectionLayoutStoreModule (copy), GetMainCollectionLayoutStoreModule (copy), SignalsModule (copy), List (copy), VerticalFeedModule (copy), createSduiContext (copy), config (copy), ItFunction (copy), ExpectFunction (copy)
	local function mountWith(p1, PageBottomPadding, Enabled, p2)
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), PageScrollStoreModule (upval), CreateChromeLayoutStoreModule (upval), CreateViewModelParentModule (upval), CreateScopedCollectionLayoutStoreModule (upval), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), List (upval), VerticalFeedModule (upval), createSduiContext (upval), config (upval)
		Callback()
		InstallTestEnvironmentModule()
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setBottomInset(p1)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			chromeLayout = ChromeLayoutStoreModule,
			page = {
				scrollStore = PageScrollStoreModuleResult,
				pullToRefresh = {},
				registrations = {
					registerEndReached = PageScrollStoreModuleResult.registerEndReached
				},
				layoutStore = CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), (SignalsModule.createSignal(1280))),
				contentWidth = SignalsModule.createSignal(1280),
				canvasPadding = SignalsModule.createSignal(0),
				canvasMargin = SignalsModule.createSignal(0),
				contentHeight = SignalsModule.createSignal(0),
				showLoading = SignalsModule.createSignal(false),
				hasWaitedForLoading = SignalsModule.createSignal(false)
			}
		})
		table.insert(List, ViewModelParentModule2)
		
		return ViewModelParentModule.createChild(VerticalFeedModule.definition, function()
			-- upvalues: createSduiContext (upval), p2 (copy), config (upval), PageBottomPadding (copy), Enabled (copy)
			return {
				thresholdFromEnd = 0,
				sduiContext = createSduiContext(),
				feedItems = p2 or { (config(false)) },
				pageBottomPadding = PageBottomPadding,
				isRootFeed = Enabled ~= false
			}
		end)(), ChromeLayoutStoreModule
	end
	
	local function spacerWith(p1, PageBottomPadding)
		-- upvalues: mountWith (copy)
		return mountWith(p1, PageBottomPadding).pageBottomPadding(false)
	end
	
	ItFunction("SHOULD total 80 under the last row with the docked bar's 60 cleared by the frame", function()
		-- upvalues: ExpectFunction (upval), mountWith (copy)
		ExpectFunction(mountWith(60, nil).pageBottomPadding(false) + 60).toBe(80)
	end)
	ItFunction("SHOULD keep the whole 80 spacer with no clearance (rail), and never go below 0", function()
		-- upvalues: ExpectFunction (upval), spacerWith (copy)
		ExpectFunction(spacerWith(0)).toBe(80)
		ExpectFunction(spacerWith(100)).toBe(0)
	end)
	ItFunction("SHOULD count the page's own pageBottomPadding the same way", function()
		-- upvalues: ExpectFunction (upval), mountWith (copy)
		ExpectFunction(mountWith(60, 120).pageBottomPadding(false) + 60).toBe(120)
	end)
	ItFunction("SHOULD keep a nested feed's whole spacer", function()
		-- upvalues: mountWith (copy), ExpectFunction (upval)
		ExpectFunction(mountWith(60, nil, false).pageBottomPadding(false)).toBe(80)
	end)
	ItFunction("SHOULD follow the inset in the spacer and rebuild no definition when it changes", function()
		-- upvalues: config (upval), mountWith (copy), ExpectFunction (upval)
		local Count = 0
		
		local function _()
			-- upvalues: config (upval), Count (ref)
			return (setmetatable(config(false), {
				__index = function(_, p1)
					-- upvalues: Count (upval)
					if p1 == "analyticsData" then
						Count += 1
					end
					return nil
				end
			}))
		end
		
		local MountWithResult, MountWithResult2 = mountWith(60, nil, true, {
			setmetatable(config(false), {
				__index = function(_, p1)
					-- upvalues: Count (ref)
					if p1 == "analyticsData" then
						Count += 1
					end
					return nil
				end
			}),
			(setmetatable(config(false), {
				__index = function(_, p1)
					-- upvalues: Count (ref)
					if p1 == "analyticsData" then
						Count += 1
					end
					return nil
				end
			}))
		})
		local Count1: number = Count
		ExpectFunction(Count1 > 0).toBe(true)
		ExpectFunction(MountWithResult.pageBottomPadding(false)).toBe(20)
		MountWithResult2.setBottomInset(0)
		ExpectFunction(MountWithResult.pageBottomPadding(false)).toBe(80)
		MountWithResult2.setBottomInset(100)
		ExpectFunction(MountWithResult.pageBottomPadding(false)).toBe(0)
		ExpectFunction(Count).toBe(Count1)
	end)
end)
DescribeFunction("VerticalFeed config-gated work", function()
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), PageScrollStoreModule (copy), createFake (copy), CreateScopedCollectionLayoutStoreModule (copy), GetMainCollectionLayoutStoreModule (copy), SignalsModule (copy), CreateViewModelParentModule (copy), List (copy), VerticalFeedModule (copy), createSduiContext (copy), config (copy), ItFunction (copy), ExpectFunction (copy), GetSduiPoolStoreFunction (copy), List1 (copy), GcProbeModule (copy)
	local function mountFeed(Callback2, Registrations, Callback1: () -> ())
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), PageScrollStoreModule (upval), createFake (upval), CreateScopedCollectionLayoutStoreModule (upval), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), CreateViewModelParentModule (upval), List (upval), VerticalFeedModule (upval), createSduiContext (upval), config (upval)
		Callback()
		
		if Callback1 then
			Callback1()
		end
		InstallTestEnvironmentModule()
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local List1 = {}
		local Fake = createFake({
			CanvasPosition = Vector2.new(0, 0),
			AbsoluteCanvasSize = Vector2.new(0, 1000),
			AbsoluteWindowSize = Vector2.new(0, 200),
			AbsolutePosition = Vector2.new(0, 0)
		})
		
		function Fake:GetPropertyChangedSignal(p1)
			-- upvalues: List1 (copy)
			return {
				Connect = function()
					-- upvalues: List1 (upval), p1 (copy)
					table.insert(List1, p1)
					
					return { Disconnect = function() end }
				end
			}
		end
		
		PageScrollStoreModuleResult.setScrollingFrame(Fake)
		Registrations.registerEndReached = PageScrollStoreModuleResult.registerEndReached
		local ScopedCollectionLayoutStoreModule = CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), (SignalsModule.createSignal(1280)))
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			page = {
				scrollStore = PageScrollStoreModuleResult,
				pullToRefresh = {},
				registrations = Registrations,
				layoutStore = ScopedCollectionLayoutStoreModule,
				contentWidth = SignalsModule.createSignal(1280),
				canvasPadding = SignalsModule.createSignal(0),
				canvasMargin = SignalsModule.createSignal(0),
				contentHeight = SignalsModule.createSignal(0),
				showLoading = SignalsModule.createSignal(false),
				hasWaitedForLoading = SignalsModule.createSignal(false)
			}
		})
		table.insert(List, ViewModelParentModule2)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		
		return ViewModelParentModule.createChild(VerticalFeedModule.definition, function(p1)
			-- upvalues: Callback2 (copy), Signal (copy), createSduiContext (upval), config (upval)
			local CallbackResult = Callback2(Signal(p1))
			local SduiContext = createSduiContext()
			SduiContext.configKey = CallbackResult.configKey
			CallbackResult.configKey = nil
			CallbackResult.sduiContext = SduiContext
			CallbackResult.feedItems = { config(false), (config(false)) }
			CallbackResult.isRootFeed = CallbackResult.isRootFeed == nil or CallbackResult.isRootFeed
			
			return CallbackResult
		end)(), Signal2, List1, ScopedCollectionLayoutStoreModule
	end
	
	ItFunction("SHOULD register pull to refresh once mounted only WHEN the feed has a refresh handler", function()
		-- upvalues: mountFeed (copy), createFake (upval), ExpectFunction (upval)
		local Count = 0
		local MountFeedResult, MountFeedResult2 = mountFeed(function(p1: number)
			return {
				onRefresh = if p1 >= 1 then function() end else nil
			}
		end, {
			registerRefresh = function()
				-- upvalues: Count (ref)
				Count += 1
				
				return function() end
			end
		})
		MountFeedResult.onContentRef((createFake({})))
		ExpectFunction(Count).toBe(0)
		MountFeedResult2(1)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD register pull to refresh on the mount frame, not before, WHEN the feed has a handler", function()
		-- upvalues: mountFeed (copy), ExpectFunction (upval), createFake (upval)
		local Count = 0
		local MountFeedResult = mountFeed(function()
			return { onRefresh = function() end }
		end, {
			registerRefresh = function()
				-- upvalues: Count (ref)
				Count += 1
				
				return function() end
			end
		})
		ExpectFunction(Count).toBe(0)
		MountFeedResult.onContentRef((createFake({})))
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD register the scroll interval tracker once mounted only WHEN the feed names an interval", function()
		-- upvalues: mountFeed (copy), createFake (upval), ExpectFunction (upval)
		local Count = 0
		local MountFeedResult, MountFeedResult2 = mountFeed(function(p1: number)
			return {
				scrollPerformanceIntervalName = if p1 >= 1 then "Feed" else nil
			}
		end, {
			registerScrollTracker = function()
				-- upvalues: Count (ref)
				Count += 1
				
				return function() end
			end
		})
		MountFeedResult.onContentRef((createFake({})))
		ExpectFunction(Count).toBe(0)
		MountFeedResult2(1)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD register the scroll interval tracker on the mount frame WHEN the feed names an interval", function()
		-- upvalues: mountFeed (copy), ExpectFunction (upval), createFake (upval)
		local Count = 0
		local MountFeedResult = mountFeed(function()
			return { scrollPerformanceIntervalName = "Feed" }
		end, {
			registerScrollTracker = function()
				-- upvalues: Count (ref)
				Count += 1
				
				return function() end
			end
		})
		ExpectFunction(Count).toBe(0)
		MountFeedResult.onContentRef((createFake({})))
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD bind the pool store's layout store on the mount frame only WHEN the feed has a config key", function()
		-- upvalues: GetSduiPoolStoreFunction (upval), List1 (upval), GcProbeModule (upval), mountFeed (copy), createFake (upval), ExpectFunction (upval)
		local List = {}
		
		local function _()
			-- upvalues: GetSduiPoolStoreFunction (upval), List1 (upval), List (copy)
			local FeedWorkTest = GetSduiPoolStoreFunction("feedWorkTest")
			table.insert(List1, FeedWorkTest)
			
			function FeedWorkTest.setLayoutStore(p1)
				-- upvalues: List (upval)
				table.insert(List, p1 or false)
			end
		end
		
		local function recordLayoutBinds()
			-- upvalues: GetSduiPoolStoreFunction (upval), List1 (upval), List (copy), GcProbeModule (upval)
			local FeedWorkTest = GetSduiPoolStoreFunction("feedWorkTest")
			table.insert(List1, FeedWorkTest)
			
			function FeedWorkTest.setLayoutStore(p1)
				-- upvalues: List (upval)
				table.insert(List, p1 or false)
			end
			
			GcProbeModule.collect()
		end
		
		local MountFeedResult, MountFeedResult2, _, MountFeedResult4 = mountFeed(function(p1: number)
			return { configKey = if p1 >= 1 then "feedWorkTest" else nil }
		end, {}, recordLayoutBinds)
		MountFeedResult.onContentRef((createFake({})))
		ExpectFunction(#List).toBe(0)
		MountFeedResult2(1)
		ExpectFunction(List).toEqual({ MountFeedResult4 })
		local MountFeedResult1 = mountFeed(function()
			return { configKey = "feedWorkTest" }
		end, {}, recordLayoutBinds)
		ExpectFunction(#List).toBe(1)
		MountFeedResult1.onContentRef((createFake({})))
		ExpectFunction(#List).toBe(2)
	end)
	
	local function connectedOnMount(p1)
		-- upvalues: mountFeed (copy), createFake (upval)
		local MountFeedResult, _, MountFeedResult3 = mountFeed(p1, {})
		local CountMountFeedResult3 = #MountFeedResult3
		MountFeedResult.onContentRef((createFake({})))
		
		return table.move(MountFeedResult3, CountMountFeedResult3 + 1, #MountFeedResult3, 1, {})
	end
	
	ItFunction("SHOULD own the scroller's end WHEN a nested feed has a handler, and connect nothing without one", function()
		-- upvalues: connectedOnMount (copy), ExpectFunction (upval)
		local ConnectedOnMountResult = connectedOnMount(function()
			return { isRootFeed = false }
		end)
		local ConnectedOnMountResult1 = connectedOnMount(function()
			return {
				isRootFeed = false,
				thresholdFromEnd = 100,
				onScrollToEnd = function() end
			}
		end)
		ExpectFunction(#ConnectedOnMountResult).toBe(0)
		ExpectFunction(table.find(ConnectedOnMountResult1, "CanvasPosition")).never.toBeNil()
	end)
	ItFunction("SHOULD track whether the feed scrolls WHEN back to top is enabled, and connect nothing without it", function()
		-- upvalues: connectedOnMount (copy), mountFeed (copy), createFake (upval), ExpectFunction (upval)
		local ConnectedOnMountResult = connectedOnMount(function()
			return {}
		end)
		local MountFeedResult, _, MountFeedResult3 = mountFeed(function()
			return { enableBackToTop = true }
		end, {})
		local CountMountFeedResult3 = #MountFeedResult3
		MountFeedResult.onContentRef((createFake({})))
		ExpectFunction(#ConnectedOnMountResult).toBe(0)
		ExpectFunction(#MountFeedResult3 - CountMountFeedResult3).toBe(2)
		ExpectFunction(MountFeedResult.backToTop(false)).never.toBeNil()
	end)
end)
DescribeFunction("VerticalFeed progressive fill on scroll", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), PageScrollStoreModule (copy), createFake (copy), CreateViewModelParentModule (copy), List (copy), config (copy), VerticalFeedModule (copy), createSduiContext (copy), ExpectFunction (copy)
	ItFunction("SHOULD cap the mounted rows from the first frame only WHEN the feed fills on scroll", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), PageScrollStoreModule (upval), createFake (upval), CreateViewModelParentModule (upval), List (upval), config (upval), VerticalFeedModule (upval), createSduiContext (upval), ExpectFunction (upval)
		local function mountedRows(ProgressiveFillOnScroll): number
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), PageScrollStoreModule (upval), createFake (upval), CreateViewModelParentModule (upval), List (upval), config (upval), VerticalFeedModule (upval), createSduiContext (upval)
			Callback()
			InstallTestEnvironmentModule()
			local PageScrollStoreModuleResult = PageScrollStoreModule()
			PageScrollStoreModuleResult.setScrollingFrame((createFake({
				CanvasPosition = Vector2.new(0, 0),
				AbsoluteCanvasSize = Vector2.new(0, 1000),
				AbsoluteWindowSize = Vector2.new(0, 200),
				AbsolutePosition = Vector2.new(0, 0)
			})))
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ page = { scrollStore = PageScrollStoreModuleResult } })
			table.insert(List, ViewModelParentModule2)
			local FeedItems = {}
			
			for _ = 1, 60 do
				table.insert(FeedItems, (config(false)))
			end
			return #ViewModelParentModule.createChild(VerticalFeedModule.definition, function()
				-- upvalues: createSduiContext (upval), FeedItems (copy), ProgressiveFillOnScroll (copy)
				return {
					isRootFeed = true,
					sduiContext = createSduiContext(),
					feedItems = FeedItems,
					progressiveFillOnScroll = ProgressiveFillOnScroll
				}
			end)().rows(false)
		end
		
		ExpectFunction((mountedRows(true))).toBeLessThan((mountedRows(false)))
	end)
end)
DescribeFunction("VerticalFeed cost", function()
	-- upvalues: ItFunction (copy), CountOwnNodesModule (copy), createFeed (copy), ExpectFunction (copy), SignalsModule (copy), config (copy), DriveScrollModule (copy), Count (ref), v1 (ref)
	ItFunction("SHOULD hold no more reactive nodes of its own than recorded (a guard on the recorded counts; lua-apps' feed holds 7 signals, 5 computeds and 9 effects)", function()
		-- upvalues: CountOwnNodesModule (upval), createFeed (upval), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: createFeed (upval)
			local v2 = nil
			createFeed(function() end, function(p2)
				-- upvalues: v2 (ref)
				v2 = p2
			end, nil, nil, p1)
			
			return v2
		end)
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(7)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBeLessThanOrEqual(10)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(6)
	end)
	ItFunction("SHOULD build the feed ViewModel's own nodes (the page frame's feed state, sdui-vertical-feed#9)", function()
		-- upvalues: CountOwnNodesModule (upval), createFeed (upval), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: createFeed (upval)
			local v2 = nil
			createFeed(function() end, function(p2)
				-- upvalues: v2 (ref)
				v2 = p2
			end, nil, nil, p1)
			
			return v2
		end)
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(7)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(6)
	end)
	ItFunction("SHOULD hold two more of its own computeds when the feed's inputs change", function()
		-- upvalues: SignalsModule (upval), CountOwnNodesModule (upval), createFeed (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: createFeed (upval), Signal2 (copy), Signal (copy)
			local v2 = nil
			createFeed(function() end, function(Callback)
				-- upvalues: v2 (ref), Signal2 (upval)
				v2 = function()
					-- upvalues: Callback (copy), Signal2 (upval)
					Callback()
					Signal2(1)
					Signal2(2)
					Signal2(3)
				end
			end, Signal, nil, p1)
			
			return v2
		end)
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(7)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBeLessThanOrEqual(12)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(6)
	end)
	ItFunction("SHOULD rebuild no feed item on a scroll step (lua-apps' memo runs 0 times per step)", function()
		-- upvalues: config (upval), createFeed (upval), DriveScrollModule (upval), ExpectFunction (upval)
		local Count = 0
		
		local function _(IsPlaceholder)
			-- upvalues: config (upval), Count (ref)
			return (setmetatable(config(IsPlaceholder), {
				__index = function(_, p1)
					-- upvalues: Count (upval)
					if p1 == "analyticsData" then
						Count += 1
					end
					return nil
				end
			}))
		end
		
		local _, Feed2 = createFeed(function() end, nil, nil, {
			setmetatable(config(false), {
				__index = function(_, p1)
					-- upvalues: Count (ref)
					if p1 == "analyticsData" then
						Count += 1
					end
					return nil
				end
			}),
			setmetatable(config(false), {
				__index = function(_, p1)
					-- upvalues: Count (ref)
					if p1 == "analyticsData" then
						Count += 1
					end
					return nil
				end
			}),
			setmetatable(config(true), {
				__index = function(_, p1)
					-- upvalues: Count (ref)
					if p1 == "analyticsData" then
						Count += 1
					end
					return nil
				end
			}),
			(setmetatable(config(true), {
				__index = function(_, p1)
					-- upvalues: Count (ref)
					if p1 == "analyticsData" then
						Count += 1
					end
					return nil
				end
			}))
		})
		local Count1: number = Count
		DriveScrollModule.scrollTo(Feed2, 10)
		DriveScrollModule.scrollTo(Feed2, 20)
		DriveScrollModule.scrollTo(Feed2, 30)
		DriveScrollModule.scrollTo(Feed2, 40)
		DriveScrollModule.scrollTo(Feed2, 50)
		ExpectFunction(Count1 > 0).toBe(true)
		ExpectFunction(Count).toBe(Count1)
	end)
	ItFunction("SHOULD hold no more scroll connections than lua-apps' feed (5, 3 for its end threshold) and add none per scroll step", function()
		-- upvalues: createFeed (upval), config (upval), ExpectFunction (upval), Count (upval), v1 (upval), DriveScrollModule (upval)
		local Feed, Feed2 = createFeed(function() end, nil, nil, { config(false), (config(false)) })
		Feed.rows(false)
		ExpectFunction(Count - v1).toBeLessThanOrEqual(3)
		DriveScrollModule.scrollTo(Feed2, 10)
		DriveScrollModule.scrollTo(Feed2, 20)
		DriveScrollModule.scrollTo(Feed2, 30)
		DriveScrollModule.scrollTo(Feed2, 40)
		DriveScrollModule.scrollTo(Feed2, 50)
		ExpectFunction(Count - v1).toBeLessThanOrEqual(3)
	end)
end)