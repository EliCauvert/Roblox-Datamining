local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local PageScrollStoreModule = require(Parent.PageRuntime.PageScrollStore)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local VerticalFeedModule = require(Components.VerticalFeed)
local VerticalFeedViewModule = require(script.Parent.VerticalFeedView)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function config()
	return {
		componentType = "Item",
		isPlaceholder = false,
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

DescribeFunction("VerticalFeedView bottom inset", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateChromeLayoutStoreModule (copy), PageScrollStoreModule (copy), CreateViewModelParentModule (copy), CreateScopedCollectionLayoutStoreModule (copy), GetMainCollectionLayoutStoreModule (copy), SignalsModule (copy), List (copy), VerticalFeedModule (copy), createSduiContext (copy), config (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), VerticalFeedViewModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD read the inset once per root feed, never per row", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), CreateChromeLayoutStoreModule (upval), PageScrollStoreModule (upval), CreateViewModelParentModule (upval), CreateScopedCollectionLayoutStoreModule (upval), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), List (upval), VerticalFeedModule (upval), createSduiContext (upval), config (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), VerticalFeedViewModule (upval), ExpectFunction (upval)
		Callback()
		InstallTestEnvironmentModule()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setBottomInset(60)
		local Count = 0
		local Copy = table.clone(ChromeLayoutStoreModule)
		
		function Copy.getBottomInset(p1)
			-- upvalues: Count (ref), ChromeLayoutStoreModule (copy)
			if p1 then
				Count += 1
			end
			return ChromeLayoutStoreModule.getBottomInset(p1)
		end
		
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			chromeLayout = Copy,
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
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Feed = TypedReactModule.createElement(VerticalFeedViewModule, {
				viewModel = ViewModelParentModule.createChild(VerticalFeedModule.definition, function()
					-- upvalues: createSduiContext (upval), config (upval)
					return {
						isRootFeed = true,
						thresholdFromEnd = 0,
						sduiContext = createSduiContext(),
						feedItems = { config(), config(), (config()) }
					}
				end)()
			})
		}))
		local Count1: number = Count
		ExpectFunction(Count1 <= 1).toBe(true)
		
		for _, value in { 0, 100, 60 } do
			ReactTestingLibraryModule.act(function()
				-- upvalues: ChromeLayoutStoreModule (copy), value (copy)
				ChromeLayoutStoreModule.setBottomInset(value)
			end)
		end
		ExpectFunction(Count - Count1 <= 3).toBe(true)
	end)
end)