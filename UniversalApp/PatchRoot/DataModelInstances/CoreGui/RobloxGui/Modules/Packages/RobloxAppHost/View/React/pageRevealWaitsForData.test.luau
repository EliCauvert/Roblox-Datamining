local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local CreateFocusFramesModule = require(Parent.AppShell.createFocusFrames)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local CreateMeasureBeforeShowModule = require(Parent.LayoutCore.MeasureBeforeShow.createMeasureBeforeShow)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local UseMeasureBeforeShowModule = require(Parent.LayoutCore.View.React.useMeasureBeforeShow)
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local ReactResult = require(Parent.ChartsSortDetail.ChartsSortDetailPage).react()
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = require(Parent.Dev.HostDev.createStepFrame)(ActFunction)
local ParsePageEntriesFromResponse = GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse
local _Vector2 = Vector2.new(800, 400)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), GetSduiProtobufResponseHelpersFunction (copy), ParsePageEntriesFromResponse (copy), SetRuntimeHostFunction (copy), Jest (copy)
	ReactTestingLibraryModule.cleanup()
	GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse = ParsePageEntriesFromResponse
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function mountPage(p1, p2)
	-- upvalues: PageFixturesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule1 (copy), CreateTestDisplayStoreModule (copy), _Vector2 (copy), SetRuntimeHostFunction (copy), CreateFocusFramesModule (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), CreateMeasureBeforeShowModule (copy), UseMeasureBeforeShowModule (copy), TypedReactModule (copy), ReactResult (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), PageOfModule (copy), ActFunction (copy)
	local Fixtures = PageFixturesModule.ChartsSortDetail.fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule1({
			ChartsSortDetail = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: Fixtures (copy)
						return { response = Fixtures.load().response }
					end
				}
			}
		})
	})
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	local RequestFunction = TestRobloxAppHostModule.transport.request
	local List = {}
	
	function TestRobloxAppHostModule.transport.request(Request, OnComplete)
		-- upvalues: List (ref), RequestFunction (copy)
		if string.find(Request.url, "/charts-api/v1/charts-sort-detail", 1, true) then
			table.insert(List, { request = Request, onComplete = OnComplete })
			
			return function() end
		else
			return RequestFunction(Request, OnComplete)
		end
	end
	
	local List1 = {}
	TestRobloxAppHostModule.clock = {
		now = os.clock,
		wallTimeMillis = TestRobloxAppHostModule.clock.wallTimeMillis,
		delay = function(DelaySec, Callback)
			-- upvalues: List1 (copy)
			local config = { delaySec = DelaySec, callback = Callback }
			table.insert(List1, config)
			
			return function()
				-- upvalues: List1 (upval), config (copy)
				local FoundIndex: number? = table.find(List1, config)
				
				if FoundIndex then
					table.remove(List1, FoundIndex)
				end
			end
		end
	}
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	local RouteParameters = { sortId = "top-playing-now" }
	local FocusFramesModule = CreateFocusFramesModule()
	local v1 = nil
	TestRobloxAppHostModule.navigation.navigate("GamesList", RouteParameters)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local v2 = nil
	local CallbackResult = Callback(PageFixturesModule.ChartsSortDetail.load(), {
		name = "GamesList",
		routeParameters = RouteParameters,
		focusFrames = FocusFramesModule,
		getLoadingHost = if p2 then function()
			-- upvalues: v1 (ref)
			return v1
		end else nil,
		holdReveal = function(Callback)
			-- upvalues: v2 (ref)
			v2 = function()
				-- upvalues: Callback (copy)
				return Callback(false)
			end
			
			return function()
				-- upvalues: v2 (upval)
				v2 = nil
			end
		end
	})
	
	local function isReleased()
		-- upvalues: v2 (ref)
		local Callback = v2
		
		return Callback == nil or Callback()
	end
	
	local Reports = {}
	local PageGamesList = CreateMeasureBeforeShowModule({
		name = "page GamesList",
		ready = isReleased,
		report = function(p3)
			-- upvalues: Reports (copy)
			table.insert(Reports, p3)
		end
	})
	CallbackResult.entry.scope.onDispose((FocusFramesModule.setShown(CallbackResult.entry.key, PageGamesList.isShown)))
	local ScrollFrame = Instance.new("ScrollingFrame")
	ScrollFrame.Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y)
	local Copy = table.clone(CallbackResult.entry)
	Copy.sheet = true
	Copy.scrollingFrame = ScrollFrame
	Copy.contentInset = 0
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(function()
			-- upvalues: UseMeasureBeforeShowModule (upval), PageGamesList (copy), TypedReactModule (upval), p2 (copy), _Vector2 (upval), v1 (ref), p1 (copy), ScrollFrame (copy), ReactResult (upval), Copy (copy), CallbackResult (copy)
			local UseMeasureBeforeShowModuleResult = UseMeasureBeforeShowModule(PageGamesList)
			
			return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
				LoadingHost = if p2 then TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y),
					ref = function(p3)
						-- upvalues: v1 (upval)
						v1 = p3
					end
				}) else nil,
				Surface = TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y),
					Visible = UseMeasureBeforeShowModuleResult.visible,
					ref = function(Parent)
						-- upvalues: UseMeasureBeforeShowModuleResult (copy), p1 (upval), ScrollFrame (upval)
						UseMeasureBeforeShowModuleResult.ref(Parent)
						
						if p1 then
							ScrollFrame.Parent = Parent
						end
					end
				}, {
					Page = if p1 then TypedReactModule.createElement(ReactResult, { entry = Copy }) else CallbackResult.element(ReactResult, {})
				})
			})
		end)
	}))
	
	return {
		isReleased = isReleased,
		isShown = function()
			-- upvalues: PageGamesList (copy)
			return PageGamesList.isShown(false)
		end,
		reports = Reports,
		scrollStore = PageOfModule(CallbackResult.viewModel).scrollStore,
		answer = function(p3)
			-- upvalues: List (ref), ActFunction (upval), RequestFunction (copy)
			local List1 = List
			List = {}
			ActFunction(function()
				-- upvalues: List1 (copy), p3 (copy), RequestFunction (upval)
				for _, value in List1 do
					if p3 == "loaded" then
						RequestFunction(value.request, value.onComplete)
					elseif p3 == "failed" then
						value.onComplete({ ok = false, status = 500, body = "", headers = {} })
					else
						value.onComplete({ ok = true, status = 200, body = "", headers = {} })
					end
				end
			end)
		end,
		hasHeldRequest = function(): boolean
			-- upvalues: List (ref)
			return #List > 0
		end,
		loadingHost = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		pendingTimers = function(DelaySec): number
			-- upvalues: List1 (copy)
			local Count = 0
			
			for _, value in List1 do
				if value.delaySec == DelaySec then
					Count += 1
				end
			end
			return Count
		end,
		elapse = function(DelaySec)
			-- upvalues: ActFunction (upval), List1 (copy)
			ActFunction(function()
				-- upvalues: List1 (upval), DelaySec (copy)
				for _, Value in table.clone(List1) do
					if Value.delaySec == DelaySec and table.find(List1, Value) then
						table.remove(List1, table.find(List1, Value))
						Value.callback()
					end
				end
			end)
		end
	}
end

local function _(p4)
	local ScrollingFrame = p4.scrollStore.getScrollingFrame(false)
	
	return {
		ScrollingFrame.AbsoluteWindowSize.Y,
		ScrollingFrame.AbsoluteCanvasSize.Y
	}
end

for _, value in { 20, 60 } do
	ItFunction(`SHOULD show a page whose data lands at frame {value} with no warning, on its settled layout, its hold released only by the data`, function()
		-- upvalues: mountPage (copy), StepFramesModule (copy), value (copy), Callback1 (copy), ExpectFunction (copy), WaitUntilModule (copy)
		local MountPageResult = mountPage()
		StepFramesModule(value, "waiting for data: hidden and held", {
			step = Callback1,
			eachFrame = function()
				-- upvalues: ExpectFunction (upval), MountPageResult (copy)
				ExpectFunction(MountPageResult.isShown()).toBe(false)
				ExpectFunction(MountPageResult.isReleased()).toBe(false)
			end
		})
		ExpectFunction(MountPageResult.hasHeldRequest()).toBe(true)
		ExpectFunction(#MountPageResult.reports).toBe(0)
		MountPageResult.answer("loaded")
		WaitUntilModule(MountPageResult.isShown, "page.isShown", 120, Callback1)
		ExpectFunction(#MountPageResult.reports).toBe(0)
		local ScrollingFrame = MountPageResult.scrollStore.getScrollingFrame(false)
		local list = {
			ScrollingFrame.AbsoluteWindowSize.Y,
			ScrollingFrame.AbsoluteCanvasSize.Y
		}
		StepFramesModule(15, "the first visible frame holds", { step = Callback1 })
		local ScrollingFrame1 = MountPageResult.scrollStore.getScrollingFrame(false)
		ExpectFunction({
			ScrollingFrame1.AbsoluteWindowSize.Y,
			ScrollingFrame1.AbsoluteCanvasSize.Y
		}).toEqual(list)
		ExpectFunction(#MountPageResult.reports).toBe(0)
	end, 60000)
end
for _, value1 in { "loaded", "failed", "empty" } do
	ItFunction(`SHOULD release the reveal hold when the page's data is {value1}`, function()
		-- upvalues: mountPage (copy), StepFramesModule (copy), Callback1 (copy), ExpectFunction (copy), value1 (copy), WaitUntilModule (copy)
		local MountPageResult = mountPage()
		StepFramesModule(5, "the data is out", { step = Callback1 })
		ExpectFunction(MountPageResult.isReleased()).toBe(false)
		MountPageResult.answer(value1)
		WaitUntilModule(MountPageResult.isReleased, "page.isReleased", 120, Callback1)
		WaitUntilModule(MountPageResult.isShown, "page.isShown", 120, Callback1)
		ExpectFunction(#MountPageResult.reports).toBe(0)
	end, 60000)
end
ItFunction("SHOULD hold a loading-slot page that mounts no List until its data lands, then release once its List measures", function()
	-- upvalues: mountPage (copy), StepFramesModule (copy), Callback1 (copy), ExpectFunction (copy), WaitUntilModule (copy)
	local MountPageResult = mountPage()
	StepFramesModule(30, "the loading slot waits for its data", { step = Callback1 })
	ExpectFunction(MountPageResult.scrollStore.getScrollingFrame(false)).toBeNil()
	ExpectFunction(MountPageResult.isReleased()).toBe(false)
	ExpectFunction(#MountPageResult.reports).toBe(0)
	MountPageResult.answer("loaded")
	WaitUntilModule(MountPageResult.isReleased, "page.isReleased", 120, Callback1)
	ExpectFunction(MountPageResult.scrollStore.getScrollingFrame(false)).never.toBeNil()
end, 60000)
ItFunction("SHOULD hold the reveal of a List page rendered in a sheet until its data lands, then release once its List measures in the sheet's scroller", function()
	-- upvalues: mountPage (copy), StepFramesModule (copy), Callback1 (copy), ExpectFunction (copy), WaitUntilModule (copy)
	local MountPageResult = mountPage(true)
	StepFramesModule(30, "the sheet page's data is out", { step = Callback1 })
	ExpectFunction(MountPageResult.isReleased()).toBe(false)
	ExpectFunction(MountPageResult.isShown()).toBe(false)
	ExpectFunction(#MountPageResult.reports).toBe(0)
	MountPageResult.answer("loaded")
	WaitUntilModule(MountPageResult.isShown, "page.isShown", 120, Callback1)
	ExpectFunction(MountPageResult.isReleased()).toBe(true)
	ExpectFunction(#MountPageResult.reports).toBe(0)
end, 60000)

local _ = function(p4): number
	return #p4.loadingHost():GetChildren()
end

ItFunction("SHOULD never show the loading indicator of a page whose data lands before 500 ms, and leave no timer", function()
	-- upvalues: mountPage (copy), StepFramesModule (copy), Callback1 (copy), ExpectFunction (copy), WaitUntilModule (copy)
	local MountPageResult = mountPage(false, true)
	StepFramesModule(10, "no indicator before 500 ms", {
		step = Callback1,
		eachFrame = function()
			-- upvalues: ExpectFunction (upval), MountPageResult (copy)
			ExpectFunction(#MountPageResult.loadingHost():GetChildren()).toBe(0)
		end
	})
	ExpectFunction(MountPageResult.pendingTimers(0.5)).toBe(1)
	MountPageResult.answer("loaded")
	ExpectFunction(MountPageResult.pendingTimers(0.5)).toBe(0)
	WaitUntilModule(MountPageResult.isShown, "page.isShown", 120, Callback1)
	ExpectFunction(#MountPageResult.loadingHost():GetChildren()).toBe(0)
end, 60000)
ItFunction("SHOULD show the loading indicator 500 ms after the wait starts, then the content on its settled layout in its place", function()
	-- upvalues: mountPage (copy), StepFramesModule (copy), Callback1 (copy), ExpectFunction (copy), WaitUntilModule (copy)
	local MountPageResult = mountPage(false, true)
	StepFramesModule(10, "the wait runs 10 frames", { step = Callback1 })
	ExpectFunction(#MountPageResult.loadingHost():GetChildren()).toBe(0)
	MountPageResult.elapse(0.5)
	Callback1()
	ExpectFunction(#MountPageResult.loadingHost():GetChildren()).toBeGreaterThan(0)
	ExpectFunction(MountPageResult.isShown()).toBe(false)
	StepFramesModule(20, "the indicator stands", {
		step = Callback1,
		eachFrame = function()
			-- upvalues: ExpectFunction (upval), MountPageResult (copy)
			ExpectFunction(#MountPageResult.loadingHost():GetChildren()).toBeGreaterThan(0)
		end
	})
	MountPageResult.answer("loaded")
	ExpectFunction(MountPageResult.pendingTimers(0.5)).toBe(0)
	WaitUntilModule(function(): boolean
		-- upvalues: MountPageResult (copy), ExpectFunction (upval)
		if MountPageResult.isShown() then
			return true
		else
			ExpectFunction(#MountPageResult.loadingHost():GetChildren()).toBeGreaterThan(0)
			
			return false
		end
	end, "the content shown, the indicator standing until then", 120, Callback1)
	ExpectFunction(MountPageResult.isShown()).toBe(true)
	Callback1()
	ExpectFunction(#MountPageResult.loadingHost():GetChildren()).toBe(0)
	local ScrollingFrame = MountPageResult.scrollStore.getScrollingFrame(false)
	local list = {
		ScrollingFrame.AbsoluteWindowSize.Y,
		ScrollingFrame.AbsoluteCanvasSize.Y
	}
	StepFramesModule(15, "the first visible frame holds", { step = Callback1 })
	local ScrollingFrame1 = MountPageResult.scrollStore.getScrollingFrame(false)
	ExpectFunction({
		ScrollingFrame1.AbsoluteWindowSize.Y,
		ScrollingFrame1.AbsoluteCanvasSize.Y
	}).toEqual(list)
	ExpectFunction(#MountPageResult.reports).toBe(0)
end, 60000)