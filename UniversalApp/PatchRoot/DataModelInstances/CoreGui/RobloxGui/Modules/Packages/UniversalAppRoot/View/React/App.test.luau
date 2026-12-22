local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(Object)
		-- upvalues: SignalsModule (copy)
		local Signal, Signal2 = SignalsModule.createSignal(Object.StatusBarSize.Y)
		local Connection = Object:GetPropertyChangedSignal("StatusBarSize"):Connect(function()
			-- upvalues: Signal2 (copy), Object (copy)
			Signal2(Object.StatusBarSize.Y)
		end)
		
		return Signal, function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local v1 = nil
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1.create()
	end
end)
Jest.mock(Parent.Adaptivity.Display.createSystemBarInsets, function()
	local config = { bottom = 0, right = 0 }
	
	return function()
		-- upvalues: config (copy)
		return function()
			-- upvalues: config (upval)
			return config
		end, function() end
	end
end)
local t = {}
Jest.mock(Parent.LayoutCore.preloadFonts, function()
	-- upvalues: Jest (copy), Parent (copy), t (copy)
	local RequireActualResult = Jest.requireActual(Parent.LayoutCore.preloadFonts)
	
	return function(p1, p2)
		-- upvalues: t (upval), RequireActualResult (copy)
		return t.ready or RequireActualResult(p1, p2)
	end
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local AffixedChromeModule = require(Parent.AppChrome.View.React.AffixedChrome)
local AppBackgroundModule = require(Parent.AppChrome.View.React.AppBackground)
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local UniversalAppRootModule = require(Parent.UniversalAppRoot.View.React.UniversalAppRoot)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local SpotlightCardWidthModule = require(Parent.AppShell.spotlightCardWidth)
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local PagesStringsModule = require(Parent.Pages.PagesStrings)
local PagesRootModule = require(Parent.Pages.PagesRoot)
local PagesNavigationStructureDefaultsModule = require(Parent.Pages.PagesNavigationStructureDefaults)
local SearchLandingDefinitionModule = require(Parent.SearchLanding.Generated.SearchLandingDefinition)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local OtterModule = require(Parent.Otter)
local PlatformFlagsModule = require(Parent.PlatformFlags.PlatformFlags)
local SignalsModule = require(Parent.Signals)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local v2 = require(Parent.Dev.AdaptivityDev.createTestSafeArea)()
v1 = v2
local _Vector2 = Vector2.new(700, 360)
local _Vector2_1 = Vector2.new(360, 360)
local _Vector2_2 = Vector2.new(1200, 360)
local List = {}
AfterEachFunction(function()
	-- upvalues: v2 (copy), ReactTestingLibraryModule (copy), List (copy)
	v2.reset()
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local function displayOptions(Viewport)
	-- upvalues: _Vector2 (copy)
	return {
		viewport = Viewport or _Vector2,
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	}
end

local _ = function(p1)
	-- upvalues: TypedReactModule (copy)
	return function()
		-- upvalues: TypedReactModule (upval), p1 (copy)
		return TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			[TypedReactModule.Tag] = `data-testid={p1}`
		})
	end
end

local _ = function(p1, p2)
	local ByTestId = p1.getByTestId(p2)
	
	return ByTestId.AbsolutePosition - p1.getByTestId("Root").AbsolutePosition, ByTestId.AbsoluteSize
end

local function inRoot(p1, Viewport, Scale)
	-- upvalues: _Vector2 (copy), ReactTestingLibraryModule (copy), List (copy), TypedReactModule (copy), FoundationModule (copy)
	local Viewport1 = Viewport or _Vector2
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(Viewport1.X, Viewport1.Y)
	Frame.BackgroundTransparency = 1
	Frame.Parent = ReactTestingLibraryModule.document
	table.insert(List, function()
		-- upvalues: Frame (copy)
		Frame:Destroy()
	end)
	
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame, preferences = { scale = Scale } }, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(Viewport1.X, Viewport1.Y),
			[TypedReactModule.Tag] = "data-testid=Root"
		}, p1)
	})
end

local config = {
	left = 0,
	top = 0,
	right = 0,
	bottom = 0,
	coreUiTop = 0
}

local function SafeArea()
	-- upvalues: config (copy)
	return config
end

local function barEntries()
	-- upvalues: PagesRootModule (copy)
	local List = {}
	
	for _, value in PagesRootModule.createNavigationStructure({
		HomeDebugSubtab = function(): boolean
			return false
		end
	}).bar do
		table.insert(List, value)
	end
	return List
end

local _ = function()
	-- upvalues: PagesStringsModule (copy)
	return table.clone(assert(PagesStringsModule.load("en-us")))
end

DescribeFunction("UniversalAppRootReact.App", function()
	-- upvalues: ItFunction (copy), barEntries (copy), ExpectFunction (copy), FoundationModule (copy), Callback (copy), displayOptions (copy), PagesStringsModule (copy), CreateAppModule (copy), PagesRootModule (copy), List (copy), ReactTestingLibraryModule (copy), inRoot (copy), TypedReactModule (copy), AppModule (copy), Callback1 (copy), GetStoreModule (copy), _Vector2_1 (copy), Parent (copy), PlatformFlagsModule (copy), StepFramesModule (copy), PagesNavigationStructureDefaultsModule (copy), _Vector2_2 (copy), Callback2 (copy), OtterModule (copy), WaitUntilModule (copy), SearchLandingDefinitionModule (copy), TokenScaleAtPreferenceModule (copy), GetCompositionLayoutModule (copy), CreateFoundationChromeMetricsModule (copy), WholePixelsModule (copy), SpotlightCardWidthModule (copy), CreateFakeEngineInterfaceModule (copy), v2 (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SafeArea (copy), SignalsModule (copy), CreateFakeInputStoreModule (copy), CreateAppChromeModule (copy), CreateVisibleTabsModule (copy), CreateTestChromeRenderersModule (copy), AppShellRootModule (copy), AppBackgroundModule (copy), AffixedChromeModule (copy), _Vector2 (copy), TokensAtModule (copy), GetRuntimeHostFunction (copy), UniversalAppRootModule (copy), t (copy)
	ItFunction("gives every generated tab an icon that is a Foundation IconName key", function()
		-- upvalues: barEntries (upval), ExpectFunction (upval), FoundationModule (upval)
		local BarEntriesResult = barEntries()
		ExpectFunction(#BarEntriesResult > 0).toBe(true)
		
		for _, value in BarEntriesResult do
			ExpectFunction({ value.route, (type(value.icon)) }).toEqual({ value.route, "string" })
			ExpectFunction({
				value.route,
				FoundationModule.Enums.IconName[value.icon] ~= nil
			}).toEqual({ value.route, true })
		end
	end)
	ItFunction("mounts the start page in the shell with the chrome built, and hands navigation to the host", function()
		-- upvalues: Callback (upval), displayOptions (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), GetStoreModule (upval)
		local CallbackResult = Callback(displayOptions(), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			}
		})
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		ExpectFunction(CallbackResult.navigation).toBe(AppModule1.shell.navigation)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("ContentPane")).toBeDefined()
			ExpectFunction(RenderResult.getByTestId("AppTopBar")).toBeDefined()
			ExpectFunction(RenderResult.getByTestId("AppNavigationRail--item-HomeContainer")).toBeDefined()
		end)
		local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
		local _ = AppTopBarByTestId.AbsoluteSize
		ExpectFunction((AppTopBarByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).Y).toBe(0)
		ExpectFunction(GetStoreModule().getTokens(false)).never.toBeNil()
	end)
	ItFunction("draws the start Screen's header actions from the first render: search, Buy Robux, bell, in the top bar, selectable", function()
		-- upvalues: Callback (upval), displayOptions (upval), _Vector2_1 (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), ExpectFunction (upval), Callback1 (upval)
		Callback(displayOptions(_Vector2_1), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			},
			policies = { SearchBar = true, Notifications = true }
		})
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, _Vector2_1))
		local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
		local TopbarButtonSearchByTestId = RenderResult.getByTestId("--topbar-button-search")
		local TopbarButtonRobuxByTestId = RenderResult.getByTestId("--topbar-button-robux")
		local v3 = nil
		
		for _, value in RenderResult.getAllByTestId("--foundation-icon-button") do
			if value:IsDescendantOf(AppTopBarByTestId) then
				v3 = value
			end
		end
		assert(v3, "the bell is in the top bar")
		local Frame = v3
		
		for _, value1 in {
			TopbarButtonSearchByTestId,
			TopbarButtonRobuxByTestId,
			Frame
		} do
			ExpectFunction({
				inHeaderBar = value1:IsDescendantOf(AppTopBarByTestId),
				selectable = value1.Selectable
			}).toEqual({ inHeaderBar = true, selectable = true })
		end
		Callback1(function()
			-- upvalues: ExpectFunction (upval), TopbarButtonSearchByTestId (copy), TopbarButtonRobuxByTestId (copy), Frame (copy)
			local function _(Frame)
				return Frame.AbsolutePosition.X
			end
			
			ExpectFunction(TopbarButtonSearchByTestId.AbsolutePosition.X < TopbarButtonRobuxByTestId.AbsolutePosition.X and TopbarButtonRobuxByTestId.AbsolutePosition.X < Frame.AbsolutePosition.X).toBe(true)
		end)
	end)
	
	local function mountCharts(Vector, p1, p2, p3, p4)
		-- upvalues: Parent (upval), PagesStringsModule (upval), Callback (upval), displayOptions (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval)
		local Flags = require(Parent.Dev.HostDev.defaultHostFlags)()
		
		if p2 then
			Flags.FFlagEnableIsChartsInSubTab = true
			Flags.FFlagEnableChartsInFlyout = true
		else
			Flags.FFlagEnableIsChartsInSubTab = false
		end
		local Copy = table.clone(assert(PagesStringsModule.load("en-us")))
		Copy["CommonUI.Features.Label.Charts"] = "Charts"
		local CallbackResult = Callback(displayOptions(Vector), {
			localeTables = { ["en-us"] = Copy },
			policies = {
				SearchBar = true,
				Notifications = true,
				UseGridPageLayout = true
			},
			flags = Flags
		})
		
		if p1 == nil then
			function CallbackResult.identity.localUser()
				return nil
			end
		else
			CallbackResult.set.localUser(p1)
		end
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, Vector))
		ReactTestingLibraryModule.act(function()
			-- upvalues: p3 (copy), AppModule1 (copy), p4 (copy)
			if p3 ~= "Home" then
				AppModule1.shell.commands.navigate(p3 or "Games", p4)
			end
		end)
		
		return RenderResult
	end
	
	local function _(Frame: Frame)
		return if Frame then {
			x = Frame.AbsolutePosition.X,
			width = Frame.AbsoluteSize.X
		} else nil
	end
	
	local function readHeaderRow(Home, p1)
		local AppTopBarByTestId = Home.getByTestId("AppTopBar")
		local Frame = nil
		
		for _, value in Home.getAllByTestId("--foundation-icon-button") do
			if value:IsDescendantOf(AppTopBarByTestId) then
				Frame = value
			end
		end
		local QueryByTestIdResult = Home.queryByTestId(p1)
		local Config = if QueryByTestIdResult then {
			x = QueryByTestIdResult.AbsolutePosition.X,
			width = QueryByTestIdResult.AbsoluteSize.X
		} else nil
		local TopbarUserInfo = Home.queryByTestId("--topbar-user-info")
		local config = {
			bar = if AppTopBarByTestId then {
				x = AppTopBarByTestId.AbsolutePosition.X,
				width = AppTopBarByTestId.AbsoluteSize.X
			} else nil,
			title = Config,
			badge = if TopbarUserInfo then {
				x = TopbarUserInfo.AbsolutePosition.X,
				width = TopbarUserInfo.AbsoluteSize.X
			} else nil,
			search = if TopbarButtonSearch then {
				x = TopbarButtonSearch.AbsolutePosition.X,
				width = TopbarButtonSearch.AbsoluteSize.X
			} else nil,
			notifications = if Frame then {
				x = Frame.AbsolutePosition.X,
				width = Frame.AbsoluteSize.X
			} else nil,
			buyRobux = if TopbarButtonRobux then {
				x = TopbarButtonRobux.AbsolutePosition.X,
				width = TopbarButtonRobux.AbsoluteSize.X
			} else nil
		}
		local TopbarButtonSearch = Home.queryByTestId("--topbar-button-search") or Home.queryByTestId("--topbar-search-input")
		local TopbarButtonRobux = Home.queryByTestId("--topbar-button-robux")
		
		return config
	end
	
	local _ = function(p2)
		return (p2.queryByTestId("--topbar-roblox-logo"))
	end
	
	local _ = function(Bar, Title, Badge, Search, BuyRobux, Notifications)
		return {
			bar = Bar,
			title = Title,
			badge = Badge,
			search = Search,
			buyRobux = BuyRobux,
			notifications = Notifications
		}
	end
	
	local config = {
		[360] = {
			badge = nil,
			bar = { x = 72, width = 288 },
			title = { x = 84, width = 104 },
			search = { x = 224, width = 40 },
			buyRobux = { x = 268, width = 40 },
			notifications = { x = 312, width = 40 }
		},
		[450] = {
			bar = { x = 72, width = 378 },
			title = { x = 92, width = 104 },
			badge = { x = 212, width = 90 },
			search = { x = 306, width = 40 },
			buyRobux = { x = 350, width = 40 },
			notifications = { x = 394, width = 40 }
		},
		[480] = {
			bar = { x = 72, width = 408 },
			title = { x = 92, width = 104 },
			badge = { x = 212, width = 120 },
			search = { x = 336, width = 40 },
			buyRobux = { x = 380, width = 40 },
			notifications = { x = 424, width = 40 }
		},
		[540] = {
			bar = { x = 72, width = 468 },
			title = { x = 92, width = 104 },
			badge = { x = 212, width = 180 },
			search = { x = 396, width = 40 },
			buyRobux = { x = 440, width = 40 },
			notifications = { x = 484, width = 40 }
		}
	}
	
	for _, value in { false, true } do
		for _, value1 in {
			360, 450, 480, 540, 630, 720, 900, 1200
		} do
			ItFunction(`pins the Charts bar at {value1} with the sub-tab {if value then "hidden" else "shown"}, settled on its first frame`, function()
				-- upvalues: PlatformFlagsModule (upval), mountCharts (copy), value1 (copy), value (copy), Callback1 (upval), ExpectFunction (upval), StepFramesModule (upval), readHeaderRow (copy), config (copy)
				if PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then return end
				local MountChartsResult = mountCharts(Vector2.new(value1, 360), {
					displayName = "A Rather Long Display Name Indeed",
					username = "long",
					isVerified = true,
					hasRobloxSubscription = true
				}, value)
				local IsValueAbove = value1 >= 900
				local TopbarSearchInput: string = if IsValueAbove then "--topbar-search-input" else "--topbar-button-search"
				local IsValueAbove1 = value1 > 360
				Callback1(function()
					-- upvalues: MountChartsResult (copy), IsValueAbove1 (copy), ExpectFunction (upval), value (upval), TopbarSearchInput (copy)
					local TopbarUserInfo = MountChartsResult.queryAllByTestId("--topbar-user-info")
					
					if IsValueAbove1 then
						ExpectFunction(#TopbarUserInfo).toBe(if value then 2 else 1)
					end
					local FoundationIconButtonAllByTestId = MountChartsResult.getAllByTestId("--foundation-icon-button")
					ExpectFunction(MountChartsResult.getAllByTestId("AppTopBar")[1].AbsolutePosition.X + 100 < FoundationIconButtonAllByTestId[#FoundationIconButtonAllByTestId].AbsolutePosition.X).toBe(true)
					
					for _, Frame in TopbarUserInfo do
						ExpectFunction(Frame.AbsoluteSize.X > 0).toBe(true)
					end
					ExpectFunction(#MountChartsResult.getAllByTestId("AppTopBar")).toBe(if value then 2 else 1)
					local AllByTestId = MountChartsResult.getAllByTestId(TopbarSearchInput)
					ExpectFunction(#AllByTestId > 0).toBe(true)
					ExpectFunction(AllByTestId[#AllByTestId].AbsoluteSize.X > 0).toBe(true)
				end)
				
				if value then
					local function pushedBar()
						-- upvalues: MountChartsResult (copy)
						for _, value in MountChartsResult.getAllByTestId("AppTopBar") do
							local TopbarRobloxLogo = MountChartsResult.queryByTestId("--topbar-roblox-logo")
							
							if TopbarRobloxLogo == nil or not TopbarRobloxLogo:IsDescendantOf(value) then
								return value
							end
						end
						error("no pushed bar")
					end
					
					local function read()
						-- upvalues: pushedBar (copy), MountChartsResult (copy), TopbarSearchInput (copy)
						local PushedBarResult = pushedBar()
						local Frame = nil
						
						for _, value in MountChartsResult.getAllByTestId(TopbarSearchInput) do
							if value:IsDescendantOf(PushedBarResult) then
								Frame = value
							end
						end
						local Frame1 = nil
						
						for _, value1 in MountChartsResult.queryAllByTestId("--topbar-user-info") do
							if value1:IsDescendantOf(PushedBarResult) then
								Frame1 = value1
							end
						end
						return {
							bar = if PushedBarResult then {
								x = PushedBarResult.AbsolutePosition.X,
								width = PushedBarResult.AbsoluteSize.X
							} else nil,
							badge = if Frame1 then {
								x = Frame1.AbsolutePosition.X,
								width = Frame1.AbsoluteSize.X
							} else nil,
							search = if Frame then {
								x = Frame.AbsolutePosition.X,
								width = Frame.AbsoluteSize.X
							} else nil
						}
					end
					
					local PushedBarResult = pushedBar()
					
					local function inside(TopbarSearchInput)
						-- upvalues: MountChartsResult (copy), PushedBarResult (copy)
						for _, value in MountChartsResult.getAllByTestId(TopbarSearchInput) do
							if value:IsDescendantOf(PushedBarResult) then
								return value
							end
						end
						error(`{TopbarSearchInput} is not in the pushed bar`)
					end
					
					local InsideResult = inside(TopbarSearchInput)
					local TopbarButtonRobux = inside("--topbar-button-robux")
					local List = {}
					
					for _, Object in MountChartsResult.getAllByTestId("--foundation-icon-button") do
						if Object:IsDescendantOf(PushedBarResult) and not Object:IsDescendantOf(InsideResult) and not Object:IsDescendantOf(TopbarButtonRobux) and not InsideResult:IsDescendantOf(Object) and not TopbarButtonRobux:IsDescendantOf(Object) then
							table.insert(List, Object)
						end
					end
					ExpectFunction(#List).toBe(1)
					ExpectFunction(TopbarButtonRobux.AbsolutePosition.X < List[1].AbsolutePosition.X).toBe(true)
					local ReadResult = read()
					local Bar = ReadResult.bar
					ExpectFunction(ReadResult.search.width > 0).toBe(true)
					
					if ReadResult.badge ~= nil then
						local X = ReadResult.badge.x
						
						if IsValueAbove then
							ExpectFunction(InsideResult.AbsolutePosition.X + InsideResult.AbsoluteSize.X <= X).toBe(true)
						else
							ExpectFunction(X < InsideResult.AbsolutePosition.X).toBe(true)
						end
						local Badge = ReadResult.badge
						ExpectFunction(Badge.x + Badge.width <= Bar.x + Bar.width).toBe(true)
						ExpectFunction(Badge.width >= 36).toBe(true)
					end
					StepFramesModule(3, "the settled frame holds on later frames")
					ExpectFunction((read())).toEqual(ReadResult)
					
					return
				else
					local TopbarRobloxLogo = readHeaderRow(MountChartsResult, "--topbar-roblox-logo")
					
					if config[value1] then
						ExpectFunction(TopbarRobloxLogo).toEqual(config[value1])
					else
						local Badge = TopbarRobloxLogo.badge
						local Title = TopbarRobloxLogo.title
						ExpectFunction(Title.x + Title.width <= Badge.x).toBe(true)
						ExpectFunction(Badge.x + Badge.width <= TopbarRobloxLogo.bar.x + TopbarRobloxLogo.bar.width).toBe(true)
						ExpectFunction(Badge.width >= 36).toBe(true)
					end
					StepFramesModule(3, "the settled frame holds on later frames")
					ExpectFunction((readHeaderRow(MountChartsResult, "--topbar-roblox-logo"))).toEqual(TopbarRobloxLogo)
				end
			end)
		end
	end
	ItFunction("draws the user badge at the width its content needs, up to the cap, not the reserve", function()
		-- upvalues: PlatformFlagsModule (upval), mountCharts (copy), Callback1 (upval), ExpectFunction (upval), Parent (upval), GetStoreModule (upval)
		if not PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then
			local MountChartsResult = mountCharts(Vector2.new(900, 360), {
				displayName = "Ann",
				username = "ann",
				isVerified = false,
				hasRobloxSubscription = false
			})
			Callback1(function()
				-- upvalues: MountChartsResult (copy), ExpectFunction (upval), Parent (upval), GetStoreModule (upval)
				local TopbarUserInfoByTestId = MountChartsResult.getByTestId("--topbar-user-info")
				ExpectFunction(TopbarUserInfoByTestId.AbsoluteSize.X > 0).toBe(true)
				ExpectFunction(TopbarUserInfoByTestId.AbsoluteSize.X < 288).toBe(true)
				ExpectFunction(TopbarUserInfoByTestId.AbsoluteSize.X).toBe((require(Parent.UserInfoHeaderWidget.badgeWidth)(require(Parent.Host.RuntimeHost).getRuntimeHost().identity.localUser(false), GetStoreModule().getTokens(false))))
			end)
			
			return
		end
	end)
	ItFunction("draws the user badge on Home's For you view, not only on Charts", function()
		-- upvalues: mountCharts (copy), Callback1 (upval), ExpectFunction (upval)
		local Home = mountCharts(Vector2.new(900, 360), {
			displayName = "Ann",
			username = "ann",
			isVerified = false,
			hasRobloxSubscription = false
		}, nil, "Home")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), Home (copy)
			ExpectFunction(Home.queryByTestId("--topbar-roblox-logo")).never.toBeNil()
			ExpectFunction(Home.getByTestId("--topbar-user-info").AbsoluteSize.X > 0).toBe(true)
		end)
	end)
	ItFunction("draws the search results route's bar with the Top, Games and People row", function()
		-- upvalues: mountCharts (copy), Callback1 (upval), ExpectFunction (upval), PagesNavigationStructureDefaultsModule (upval)
		local SearchResultsContainer = mountCharts(Vector2.new(900, 360), nil, nil, "SearchResultsContainer", {
			searchKeyword = "obby",
			searchUuid = "u",
			searchType = "TopResults",
			globalSessionId = "g",
			topResultsSearchUuid = "t",
			gamesSearchUuid = "ga",
			playersSearchUuid = "p",
			subtab = "SearchPage"
		})
		Callback1(function()
			-- upvalues: SearchResultsContainer (copy), ExpectFunction (upval), PagesNavigationStructureDefaultsModule (upval)
			local ViewSwitcherItemSearchPageByTestId = SearchResultsContainer.getByTestId("--view-switcher--item-SearchPage")
			local FoundationHeaderBarActionsBackByTestId = SearchResultsContainer.getByTestId("--foundation-header-bar--actions--back")
			local Frame = nil
			
			for _, value in SearchResultsContainer.getAllByTestId("AppTopBar") do
				if FoundationHeaderBarActionsBackByTestId:IsDescendantOf(value) then
					Frame = value
				end
			end
			ExpectFunction(Frame).never.toBeNil()
			ExpectFunction(Frame.AbsoluteSize.X > 0).toBe(true)
			local ByTestIds = { ViewSwitcherItemSearchPageByTestId }
			
			for _, subtab in PagesNavigationStructureDefaultsModule.create({
				HomeDebugSubtab = function(): boolean
					return false
				end
			}).containers.SearchResultsContainer.subtabs do
				if subtab.route ~= "SearchPage" then
					table.insert(ByTestIds, (SearchResultsContainer.getByTestId("--view-switcher--item-" .. subtab.route)))
				end
			end
			ExpectFunction(#ByTestIds).toBe(3)
			
			for i = 2, #ByTestIds do
				ExpectFunction(ByTestIds[i - 1].AbsolutePosition.X < ByTestIds[i].AbsolutePosition.X).toBe(true)
			end
		end)
	end)
	ItFunction("draws the results route's search action and the row at phone width", function()
		-- upvalues: mountCharts (copy), Callback1 (upval), ExpectFunction (upval)
		local SearchResultsContainer = mountCharts(Vector2.new(390, 800), nil, nil, "SearchResultsContainer", {
			searchKeyword = "obby",
			searchUuid = "u",
			searchType = "TopResults",
			globalSessionId = "g",
			topResultsSearchUuid = "t",
			gamesSearchUuid = "ga",
			playersSearchUuid = "p",
			subtab = "SearchPage"
		})
		Callback1(function()
			-- upvalues: ExpectFunction (upval), SearchResultsContainer (copy)
			ExpectFunction(#SearchResultsContainer.queryAllByTestId("--topbar-button-search")).toBe(2)
			ExpectFunction(#SearchResultsContainer.queryAllByTestId("--topbar-button-robux")).toBe(2)
			ExpectFunction(SearchResultsContainer.queryByTestId("--view-switcher--item-SearchPage")).never.toBeNil()
		end)
	end)
	ItFunction("draws no user badge, and counts none in the bar, when the host has no local user", function()
		-- upvalues: mountCharts (copy), Callback1 (upval), ExpectFunction (upval)
		local MountChartsResult = mountCharts(Vector2.new(900, 360), nil)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), MountChartsResult (copy)
			ExpectFunction(MountChartsResult.queryByTestId("AppTopBar")).never.toBeNil()
			ExpectFunction((MountChartsResult.queryByTestId("--topbar-roblox-logo"))).never.toBeNil()
		end)
		ExpectFunction(MountChartsResult.queryByTestId("--topbar-user-info")).toBeNil()
	end)
	
	for _, value4 in {
		{
			width = 400,
			isInline = false,
			row = {
				bar = { x = 72, width = 328 },
				title = { x = 92, width = 104 },
				search = { x = 256, width = 40 },
				buyRobux = { x = 300, width = 40 },
				notifications = { x = 344, width = 40 }
			}
		},
		{
			width = 744,
			isInline = false,
			row = {
				bar = { x = 72, width = 672 },
				title = { x = 104, width = 104 },
				search = { x = 588, width = 40 },
				buyRobux = { x = 632, width = 40 },
				notifications = { x = 676, width = 40 }
			}
		},
		{
			width = 800,
			isInline = true,
			row = {
				bar = { x = 72, width = 728 },
				title = { x = 104, width = 104 },
				search = { x = 238, width = 400 },
				buyRobux = { x = 688, width = 40 },
				notifications = { x = 732, width = 40 }
			}
		}
	} do
		ItFunction(`pins Home's bar with no user badge at {value4.width}: Search {if value4.isInline then "inline" else "an icon"}`, function()
			-- upvalues: mountCharts (copy), value4 (copy), Callback1 (upval), ExpectFunction (upval), readHeaderRow (copy)
			local Home = mountCharts(Vector2.new(value4.width, 360), nil, false, "Home")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), Home (copy)
				ExpectFunction((Home.queryByTestId("--topbar-roblox-logo"))).never.toBeNil()
				ExpectFunction(Home.getByTestId("AppTopBar").AbsoluteSize.X > 0).toBe(true)
			end)
			ExpectFunction((readHeaderRow(Home, "--topbar-roblox-logo"))).toEqual(value4.row)
			
			if value4.isInline then
				ExpectFunction(Home.queryByTestId("--topbar-search-input")).never.toBeNil()
				
				return
			else
				ExpectFunction(Home.queryByTestId("--topbar-button-search")).never.toBeNil()
			end
		end)
	end
	ItFunction("draws Search as the inline input in the header's center when the derived space fits it", function()
		-- upvalues: Callback (upval), displayOptions (upval), _Vector2_2 (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval)
		Callback(displayOptions(_Vector2_2), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			},
			policies = { SearchBar = true }
		})
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, _Vector2_2))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("--topbar-search-input--input--textbox")).toBeDefined()
			ExpectFunction(RenderResult.queryByTestId("--topbar-button-search")).toBeNil()
		end)
	end)
	ItFunction("draws Home's logo at the header's leading edge, not centred", function()
		-- upvalues: Callback (upval), displayOptions (upval), _Vector2_2 (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval)
		Callback(displayOptions(_Vector2_2), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			},
			policies = { SearchBar = true }
		})
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, _Vector2_2))
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval)
			local TopbarRobloxLogoByTestId = RenderResult.getByTestId("--topbar-roblox-logo")
			local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
			ExpectFunction(TopbarRobloxLogoByTestId.AbsoluteSize.X > 0).toBe(true)
			ExpectFunction(TopbarRobloxLogoByTestId.AbsolutePosition.X - AppTopBarByTestId.AbsolutePosition.X <= 48).toBe(true)
			ExpectFunction(TopbarRobloxLogoByTestId.AbsolutePosition.X + TopbarRobloxLogoByTestId.AbsoluteSize.X < AppTopBarByTestId.AbsolutePosition.X + AppTopBarByTestId.AbsoluteSize.X / 2).toBe(true)
		end)
	end)
	ItFunction("the search icon opens the SearchLandingPage layer with its field focused; the back arrow dismisses it and logs cancel once", function()
		-- upvalues: Callback (upval), displayOptions (upval), _Vector2_1 (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval), Callback2 (upval), OtterModule (upval)
		local CallbackResult = Callback(displayOptions(_Vector2_1), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			},
			policies = { SearchBar = true }
		})
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, _Vector2_1))
		
		local function cancels(): number
			-- upvalues: CallbackResult (copy)
			local Count = 0
			
			for _, value in CallbackResult.recorded.telemetry do
				local CustomFields = value.data and value.data.customFields
				
				if CustomFields and CustomFields.act == "cancel" then
					Count += 1
				end
			end
			return Count
		end
		
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval)
			local Visible = true
			local TopbarButtonSearchByTestId = RenderResult.getByTestId("--topbar-button-search")
			while TopbarButtonSearchByTestId ~= nil and (TopbarButtonSearchByTestId.ClassName ~= "ScreenGui" and TopbarButtonSearchByTestId.ClassName ~= "Folder") do
				Visible = Visible and TopbarButtonSearchByTestId.Visible
				TopbarButtonSearchByTestId = TopbarButtonSearchByTestId.Parent
			end
			ExpectFunction(Visible).toBe(true)
		end)
		Callback2(RenderResult.getByTestId("--topbar-button-search"))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("spotlight-search-input--input--textbox")).toBeDefined()
		end)
		local SearchLandingHeaderActionsBackByTestId = RenderResult.getByTestId("SearchLandingHeader--actions--back")
		SearchLandingHeaderActionsBackByTestId:FindFirstAncestorWhichIsA("ScreenGui").ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		Callback2(SearchLandingHeaderActionsBackByTestId)
		Callback1(function()
			-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), ExpectFunction (upval), RenderResult (copy)
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			ExpectFunction(RenderResult.queryByTestId("spotlight-search-input--input--textbox")).toBeNil()
		end)
		ExpectFunction((cancels())).toBe(1)
	end)
	
	for _, value5 in {
		{
			name = "Back (the shell's Back chain, which Escape and B take too)",
			open = "icon",
			press = "back",
			viewport = _Vector2_1
		},
		{
			name = "the scrim",
			open = "icon",
			press = "SpotlightScrim--close-affordance",
			viewport = _Vector2_1
		}
	} do
		ItFunction(`logs cancel once when the user closes the layer by {value5.name}`, function()
			-- upvalues: Callback (upval), displayOptions (upval), value5 (copy), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval), Callback2 (upval), OtterModule (upval)
			local CallbackResult = Callback(displayOptions(value5.viewport), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, value5.viewport))
			Callback1(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy), value5 (upval)
				ExpectFunction(RenderResult.getByTestId(if value5.open == "icon" then "--topbar-button-search" else "--topbar-search-input--input--textbox")).toBeDefined()
			end)
			
			if value5.open == "icon" then
				Callback2(RenderResult.getByTestId("--topbar-button-search"))
			else
				ReactTestingLibraryModule.act(function()
					-- upvalues: RenderResult (copy)
					RenderResult.getByTestId("--topbar-search-input--input--textbox"):CaptureFocus()
				end)
			end
			Callback1(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(RenderResult.getByTestId("spotlight-search-input--input--textbox")).toBeDefined()
			end)
			RenderResult.getByTestId("spotlight-search-input--input--textbox"):FindFirstAncestorWhichIsA("ScreenGui").ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			
			if value5.press == "back" then
				ReactTestingLibraryModule.act(function()
					-- upvalues: AppModule1 (copy)
					AppModule1.shell.commands.handleBackButton()
				end)
			else
				local SpotlightSurface = RenderResult.queryByTestId("SpotlightSurface")
				
				if SpotlightSurface ~= nil then
					SpotlightSurface.Visible = false
				end
				Callback2(RenderResult.getByTestId(value5.press))
			end
			Callback1(function()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), ExpectFunction (upval), RenderResult (copy)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				ExpectFunction(RenderResult.queryByTestId("spotlight-search-input--input--textbox")).toBeNil()
			end)
			local Count = 0
			
			for _, value in CallbackResult.recorded.telemetry do
				local CustomFields = value.data and value.data.customFields
				
				if CustomFields and CustomFields.act == "cancel" then
					Count += 1
				end
			end
			ExpectFunction(Count).toBe(1)
		end)
	end
	ItFunction("switching Screen while Search is open logs no cancel and clears the text", function()
		-- upvalues: Callback (upval), displayOptions (upval), _Vector2_1 (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval), Callback2 (upval), barEntries (upval), OtterModule (upval)
		local CallbackResult = Callback(displayOptions(_Vector2_1), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			},
			policies = { SearchBar = true }
		})
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, _Vector2_1))
		local CurrentRouteResult = CallbackResult.navigation.currentRoute(false)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("--topbar-button-search")).toBeDefined()
		end)
		Callback2(RenderResult.getByTestId("--topbar-button-search"))
		local SpotlightSearchInputInputTextboxByTestId = nil
		Callback1(function()
			-- upvalues: SpotlightSearchInputInputTextboxByTestId (ref), RenderResult (copy), ExpectFunction (upval)
			SpotlightSearchInputInputTextboxByTestId = RenderResult.getByTestId("spotlight-search-input--input--textbox")
			ExpectFunction(SpotlightSearchInputInputTextboxByTestId).never.toBeNil()
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SpotlightSearchInputInputTextboxByTestId (ref)
			SpotlightSearchInputInputTextboxByTestId.Text = "abc"
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), SpotlightSearchInputInputTextboxByTestId (ref)
			ExpectFunction(SpotlightSearchInputInputTextboxByTestId.Text).toBe("abc")
		end)
		local Route = nil
		
		for _, value in barEntries() do
			if value.route ~= CurrentRouteResult then
				Route = value.route
				break
			end
		end
		ReactTestingLibraryModule.act(function()
			-- upvalues: AppModule1 (copy), Route (ref)
			AppModule1.shell.navigation.navigate(Route)
		end)
		Callback1(function()
			-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), ExpectFunction (upval), RenderResult (copy)
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			ExpectFunction(RenderResult.queryByTestId("spotlight-search-input--input--textbox")).toBeNil()
		end)
		
		for _, value1 in CallbackResult.recorded.telemetry do
			local CustomFields = value1.data and value1.data.customFields
			ExpectFunction(CustomFields and CustomFields.act).never.toBe("cancel")
		end
		Callback2(RenderResult.getByTestId("--topbar-button-search"))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("spotlight-search-input--input--textbox").Text).toBe("")
		end)
	end)
	ItFunction("opening by the bar's input moves the focus to the Spotlight's field and logs open once", function()
		-- upvalues: Callback (upval), displayOptions (upval), _Vector2_2 (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval)
		local CallbackResult = Callback(displayOptions(_Vector2_2), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			},
			policies = { SearchBar = true }
		})
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, _Vector2_2))
		local TopbarSearchInputInputTextboxByTestId = nil
		Callback1(function()
			-- upvalues: TopbarSearchInputInputTextboxByTestId (ref), RenderResult (copy), ExpectFunction (upval)
			TopbarSearchInputInputTextboxByTestId = RenderResult.getByTestId("--topbar-search-input--input--textbox")
			ExpectFunction(TopbarSearchInputInputTextboxByTestId).never.toBeNil()
		end)
		local TextBox = TopbarSearchInputInputTextboxByTestId
		ReactTestingLibraryModule.act(function()
			-- upvalues: TextBox (copy)
			TextBox:CaptureFocus()
		end)
		local SpotlightSearchInputInputTextboxByTestId = nil
		Callback1(function()
			-- upvalues: SpotlightSearchInputInputTextboxByTestId (ref), RenderResult (copy), ExpectFunction (upval)
			SpotlightSearchInputInputTextboxByTestId = RenderResult.getByTestId("spotlight-search-input--input--textbox")
			ExpectFunction(SpotlightSearchInputInputTextboxByTestId).never.toBeNil()
			ExpectFunction(SpotlightSearchInputInputTextboxByTestId:IsFocused()).toBe(true)
		end)
		ExpectFunction(TextBox:IsFocused()).toBe(false)
		local Count = 0
		
		for _, value in CallbackResult.recorded.telemetry do
			local CustomFields = value.data and value.data.customFields
			
			if CustomFields and CustomFields.act == "open" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	
	for _, value7 in {
		{
			name = "the inline input",
			testId = "--topbar-search-input",
			viewport = _Vector2_2
		},
		{
			name = "the inline input at 1280",
			testId = "--topbar-search-input",
			viewport = Vector2.new(1280, 720)
		},
		{
			name = "the inline input at 1920",
			testId = "--topbar-search-input",
			viewport = Vector2.new(1920, 720)
		}
	} do
		ItFunction(`starts the Spotlight's field on the bar's search action: {value7.name}`, function()
			-- upvalues: Callback (upval), displayOptions (upval), value7 (copy), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval)
			Callback(displayOptions(value7.viewport), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, value7.viewport))
			
			local function rectOf(p2): Rect
				-- upvalues: RenderResult (copy)
				local ByTestId = RenderResult.getByTestId(p2)
				
				return Rect.new(ByTestId.AbsolutePosition, ByTestId.AbsolutePosition + ByTestId.AbsoluteSize)
			end
			
			local v4 = nil
			Callback1(function()
				-- upvalues: v4 (ref), value7 (upval), RenderResult (copy), ExpectFunction (upval)
				local v5: Rect = v4
				local ByTestId = RenderResult.getByTestId(value7.testId)
				local _Rect = Rect.new(ByTestId.AbsolutePosition, ByTestId.AbsolutePosition + ByTestId.AbsoluteSize)
				v4 = _Rect
				ExpectFunction(_Rect.Height > 0 and v5 == _Rect).toBe(true)
			end)
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
			end)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), rectOf (copy), v4 (ref)
				ExpectFunction(rectOf("SpotlightField")).toEqual(v4)
			end)
		end)
	end
	for _, value8 in {
		{
			name = "full screen",
			slotSizingOnly = true,
			viewport = _Vector2_1
		}
	} do
		ItFunction(`rests the Spotlight's field on the search row's field: {value8.name}`, function()
			-- upvalues: value8 (copy), PlatformFlagsModule (upval), Callback (upval), displayOptions (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval), OtterModule (upval), StepFramesModule (upval)
			if value8.slotSizingOnly and not PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then return end
			Callback(displayOptions(value8.viewport), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, value8.viewport))
			Callback1(function()
				-- upvalues: RenderResult (copy), ExpectFunction (upval)
				ExpectFunction(RenderResult.queryByTestId("--topbar-search-input") or RenderResult.queryByTestId("--topbar-button-search")).never.toBeNil()
			end)
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
			end)
			
			local function _()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
			end
			
			local function rects()
				-- upvalues: RenderResult (copy)
				local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
				local SearchLandingFieldRoomByTestId = RenderResult.getByTestId("SearchLandingFieldRoom")
				
				return Rect.new(SpotlightFieldByTestId.AbsolutePosition, SpotlightFieldByTestId.AbsolutePosition + SpotlightFieldByTestId.AbsoluteSize), Rect.new(SearchLandingFieldRoomByTestId.AbsolutePosition, SearchLandingFieldRoomByTestId.AbsolutePosition + SearchLandingFieldRoomByTestId.AbsoluteSize)
			end
			
			for _ = 1, 120 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
			end
			Callback1(function()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), rects (copy), ExpectFunction (upval)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				local RectsResult, RectsResult2 = rects()
				ExpectFunction(RectsResult).toEqual(RectsResult2)
			end)
			StepFramesModule(20, "at rest the field stays on the input", {
				step = function()
					-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
					ReactTestingLibraryModule.act(function()
						-- upvalues: OtterModule (upval)
						OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
					end)
					task.wait()
				end,
				eachFrame = function()
					-- upvalues: rects (copy), ExpectFunction (upval)
					local RectsResult, RectsResult2 = rects()
					ExpectFunction(RectsResult).toEqual(RectsResult2)
				end
			})
		end)
	end
	ItFunction("holds the Spotlight panel hidden while the landing's data is in flight, then opens it at the height it keeps", function()
		-- upvalues: Callback (upval), displayOptions (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval), OtterModule (upval), StepFramesModule (upval), WaitUntilModule (upval)
		local _Vector2 = Vector2.new(1280, 720)
		local CallbackResult = Callback(displayOptions(_Vector2), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			},
			policies = { SearchBar = true }
		})
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, _Vector2, 1))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("--topbar-search-input")).toBeDefined()
		end)
		local HoldResult: () -> () = CallbackResult.hold()
		ReactTestingLibraryModule.act(function()
			-- upvalues: AppModule1 (copy)
			AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
		end)
		
		local function _()
			-- upvalues: RenderResult (copy)
			local SpotlightSurface = RenderResult.queryByTestId("SpotlightSurface")
			
			return if SpotlightSurface == nil or not SpotlightSurface.Parent.Visible then nil else SpotlightSurface.AbsoluteSize.Y
		end
		
		local List1 = {}
		StepFramesModule(45, "the panel stays hidden while the data is in flight", {
			step = function()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end,
			eachFrame = function()
				-- upvalues: RenderResult (copy), List1 (copy)
				local SpotlightSurface = RenderResult.queryByTestId("SpotlightSurface")
				local Y = if SpotlightSurface == nil or not SpotlightSurface.Parent.Visible then nil else SpotlightSurface.AbsoluteSize.Y
				
				if Y ~= nil then
					table.insert(List1, Y)
				end
			end
		})
		ExpectFunction(List1).toEqual({})
		HoldResult()
		local List2 = {}
		local v4 = 0
		WaitUntilModule(function(): boolean
			-- upvalues: v4 (ref)
			return v4 >= 20
		end, "the panel opens and its spring comes to rest", nil, function()
			-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), RenderResult (copy), v4 (ref), List2 (copy)
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			task.wait()
			local SpotlightSurface = RenderResult.queryByTestId("SpotlightSurface")
			local Y = if SpotlightSurface == nil or not SpotlightSurface.Parent.Visible then nil else SpotlightSurface.AbsoluteSize.Y
			
			if Y ~= nil then
				v4 = if List2[#List2] == Y then v4 + 1 else 0
				table.insert(List2, Y)
			end
		end)
		local Entry = List2[#List2]
		
		for _, value in List2 do
			ExpectFunction(value <= Entry).toBe(true)
		end
	end)
	
	for _, value3 in { Vector2.new(1280, 720), Vector2.new(1440, 1400) } do
		ItFunction(`ends the landing's scroller at the card's bottom at rest in a {value3.X}x{value3.Y} window`, function()
			-- upvalues: Callback (upval), displayOptions (upval), value3 (copy), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval), WaitUntilModule (upval), OtterModule (upval), GetStoreModule (upval), SearchLandingDefinitionModule (upval)
			Callback(displayOptions(value3), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, value3, 1))
			Callback1(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(RenderResult.getByTestId("--topbar-search-input")).toBeDefined()
			end)
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
			end)
			local Y = -1
			local v5 = 0
			WaitUntilModule(function(): boolean
				-- upvalues: v5 (ref)
				return v5 >= 20
			end, "the panel opens and its spring comes to rest", nil, function()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), RenderResult (copy), v5 (ref), Y (ref)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				local SpotlightSurface = RenderResult.queryByTestId("SpotlightSurface")
				local Y1 = if SpotlightSurface == nil or not SpotlightSurface.Parent.Visible then -1 else SpotlightSurface.AbsoluteSize.Y
				v5 = if Y1 == Y and Y1 > 0 then v5 + 1 else 0
				Y = Y1
			end)
			local SpotlightSurfaceByTestId = RenderResult.getByTestId("SpotlightSurface")
			local Frame = nil
			
			for _, value in RenderResult.getAllByTestId("PageScroller") do
				if value:IsDescendantOf(SpotlightSurfaceByTestId) then
					Frame = value
				end
			end
			ExpectFunction(Frame.ScrollBarThickness).toBe(0)
			ExpectFunction(Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y).toBe(SpotlightSurfaceByTestId.AbsolutePosition.Y + SpotlightSurfaceByTestId.AbsoluteSize.Y)
			local NewY = 0
			
			for _, Object in RenderResult.getAllByTestId("PageCanvas") do
				if Object:IsDescendantOf(SpotlightSurfaceByTestId) then
					for _, Frame1 in Object:GetChildren() do
						if Frame1.ClassName == "Frame" and Frame1.LayoutOrder == 2 then
							NewY = Frame1.AbsolutePosition.Y + Frame1.AbsoluteSize.Y
						end
					end
				end
			end
			ExpectFunction(NewY > 0).toBe(true)
			ExpectFunction(SpotlightSurfaceByTestId.AbsolutePosition.Y + SpotlightSurfaceByTestId.AbsoluteSize.Y - NewY).toBe(SearchLandingDefinitionModule.layout.padding.bottom * GetStoreModule().getTokens(false).Stroke.Standard)
		end)
	end
	for _, value6 in {
		{ name = "full screen", width = 390, scale = 1 },
		{ name = "Spotlight", width = 1280, scale = 1 },
		{
			name = "full screen at token scale 1.5",
			width = 390,
			scale = 1.5
		}
	} do
		ItFunction(`gives the landing's content its declared padding above and below at {value6.name} width`, function()
			-- upvalues: value6 (copy), Callback (upval), displayOptions (upval), PagesStringsModule (upval), TokenScaleAtPreferenceModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), GetStoreModule (upval), ExpectFunction (upval), SearchLandingDefinitionModule (upval)
			local _Vector2 = Vector2.new(value6.width, 720)
			local _, CallbackResult2 = Callback(displayOptions(_Vector2), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(value6.scale))
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, _Vector2, value6.scale))
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
			end)
			
			local function spacerHeight(LayoutOrder)
				-- upvalues: RenderResult (copy)
				local PageCanvas = RenderResult.queryAllByTestId("PageCanvas")
				local PageCanva = PageCanvas[#PageCanvas]
				
				if PageCanva == nil then
					return nil
				end
				for _, Frame in PageCanva:GetChildren() do
					if Frame.ClassName == "Frame" and Frame.LayoutOrder == LayoutOrder then
						return Frame.AbsoluteSize.Y
					end
				end
				return nil
			end
			
			Callback1(function()
				-- upvalues: GetStoreModule (upval), ExpectFunction (upval), spacerHeight (copy), SearchLandingDefinitionModule (upval)
				local Standard = GetStoreModule().getTokens(false).Stroke.Standard
				ExpectFunction((spacerHeight(1))).toBe(SearchLandingDefinitionModule.layout.padding.top * Standard)
				ExpectFunction((spacerHeight(3))).toBe(SearchLandingDefinitionModule.layout.padding.bottom * Standard)
			end)
		end)
	end
	for _, value9 in {
		{ name = "full screen", width = 390 },
		{ name = "narrow full screen", width = 340 },
		{ name = "Spotlight", width = 1280 }
	} do
		ItFunction(`gives the landing's content the field's side margin at {value9.name} width`, function()
			-- upvalues: value9 (copy), Callback (upval), displayOptions (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), ExpectFunction (upval), GetCompositionLayoutModule (upval), CreateFoundationChromeMetricsModule (upval), WaitUntilModule (upval), OtterModule (upval), Callback1 (upval)
			local _Vector2 = Vector2.new(value9.width, 720)
			local _, CallbackResult2 = Callback(displayOptions(_Vector2), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, _Vector2, 1))
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
			end)
			
			local function checkMargins()
				-- upvalues: RenderResult (copy), ExpectFunction (upval), value9 (upval), GetCompositionLayoutModule (upval), CreateFoundationChromeMetricsModule (upval), CallbackResult2 (copy)
				local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
				local PageCanvas = RenderResult.queryAllByTestId("PageCanvas")
				local PageCanva = PageCanvas[#PageCanvas]
				local v6 = nil
				
				for _, Frame in PageCanva:GetChildren() do
					if Frame.ClassName == "Frame" and Frame.LayoutOrder == 1 then
						v6 = Frame
					end
				end
				ExpectFunction(v6 ~= nil).toBe(true)
				local Frame1 = v6
				local X = SpotlightFieldByTestId.AbsolutePosition.X
				local NewX = SpotlightFieldByTestId.AbsolutePosition.X + SpotlightFieldByTestId.AbsoluteSize.X
				local NewX1 = NewX
				
				if value9.width < 600 then
					local Margin = GetCompositionLayoutModule().getLayout(false).margin
					X = Margin
					NewX = value9.width - Margin
					local LeadingRowFieldResult = CreateFoundationChromeMetricsModule(CallbackResult2).headerRow.leadingRowField(NewX - X, false)
					local SearchLandingHeaderByTestId = RenderResult.getByTestId("SearchLandingHeader")
					ExpectFunction({
						barLeft = SearchLandingHeaderByTestId.AbsolutePosition.X,
						barRight = SearchLandingHeaderByTestId.AbsolutePosition.X + SearchLandingHeaderByTestId.AbsoluteSize.X,
						fieldLeftInBar = SpotlightFieldByTestId.AbsolutePosition.X - SearchLandingHeaderByTestId.AbsolutePosition.X,
						fieldRightInBar = SearchLandingHeaderByTestId.AbsolutePosition.X + SearchLandingHeaderByTestId.AbsoluteSize.X - NewX1
					}).toEqual({
						barLeft = X,
						barRight = NewX,
						fieldLeftInBar = LeadingRowFieldResult.left,
						fieldRightInBar = NewX - X - LeadingRowFieldResult.left - LeadingRowFieldResult.width
					})
				end
				ExpectFunction({
					left = Frame1.AbsolutePosition.X - X,
					right = Frame1.AbsolutePosition.X + Frame1.AbsoluteSize.X - NewX
				}).toEqual({ left = 0, right = 0 })
			end
			
			if not pcall(WaitUntilModule, function()
				-- upvalues: checkMargins (copy)
				return (pcall(checkMargins))
			end, "the field's open spring settles onto the content's margins", nil, function()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end) then
				Callback1(checkMargins)
			end
		end)
	end
	for _, value10 in {
		{
			name = "Spotlight",
			width = 1280,
			radius = 0,
			tag = "radius-medium",
			stroked = false
		},
		{
			name = "full screen",
			width = 390,
			radius = 20,
			tag = "",
			stroked = true
		}
	} do
		ItFunction(`draws the {value10.name} field's shape and stroke as Figma does`, function()
			-- upvalues: value10 (copy), Callback (upval), displayOptions (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval)
			local _Vector2 = Vector2.new(value10.width, 720)
			Callback(displayOptions(_Vector2), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, _Vector2, 1))
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
			end)
			Callback1(function()
				-- upvalues: RenderResult (copy), value10 (upval), ExpectFunction (upval)
				local SpotlightSearchInputInputByTestId = RenderResult.getByTestId("spotlight-search-input--input")
				local UICorner = SpotlightSearchInputInputByTestId:FindFirstChildOfClass("UICorner")
				local UIStroke = (if value10.stroked then RenderResult.getByTestId("spotlight-search-input--border") else SpotlightSearchInputInputByTestId):FindFirstChildOfClass("UIStroke")
				ExpectFunction(value10.tag ~= "" and SpotlightSearchInputInputByTestId:HasTag(value10.tag)).toBe(value10.tag ~= "")
				ExpectFunction(if UICorner == nil then 0 else UICorner.CornerRadius.Offset).toBe(value10.radius)
				ExpectFunction(UIStroke ~= nil and UIStroke.Transparency < 1).toBe(value10.stroked)
			end)
		end)
	end
	for _, value11 in {
		{ width = 1200, scale = 1 },
		{ width = 1280, scale = 1 },
		{ width = 1920, scale = 1 },
		{ width = 2880, scale = 1.5 }
	} do
		local Width = value11.width
		local Scale = value11.scale
		ItFunction(`springs the field out from the pill at {Width} (token scale {Scale}): centred on the pill, clear of the header items, the panel under it`, function()
			-- upvalues: Width (copy), Callback (upval), displayOptions (upval), PagesStringsModule (upval), TokenScaleAtPreferenceModule (upval), Scale (copy), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval), GetStoreModule (upval), WaitUntilModule (upval), OtterModule (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval)
			local _Vector2 = Vector2.new(Width, 720)
			local _, CallbackResult2 = Callback(displayOptions(_Vector2), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true, Notifications = true }
			})
			local KenScaleAtPreferenceModule = TokenScaleAtPreferenceModule(Scale)
			CallbackResult2.setTokenScale(KenScaleAtPreferenceModule)
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, _Vector2, Scale))
			
			local function rectOf(Frame: Frame): Rect
				return Rect.new(Frame.AbsolutePosition, Frame.AbsolutePosition + Frame.AbsoluteSize)
			end
			
			local v6 = nil
			Callback1(function()
				-- upvalues: v6 (ref), RenderResult (copy), ExpectFunction (upval)
				local v7: Rect = v6
				local TopbarSearchInputByTestId = RenderResult.getByTestId("--topbar-search-input")
				local _Rect = Rect.new(TopbarSearchInputByTestId.AbsolutePosition, TopbarSearchInputByTestId.AbsolutePosition + TopbarSearchInputByTestId.AbsoluteSize)
				v6 = _Rect
				ExpectFunction(_Rect.Height > 0 and v7 == _Rect).toBe(true)
			end)
			local v7 = v6
			local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
			local List1 = {
				RenderResult.getByTestId("--topbar-roblox-logo"),
				(RenderResult.getByTestId("--topbar-button-robux"))
			}
			
			for _, value in RenderResult.getAllByTestId("--foundation-icon-button") do
				if value:IsDescendantOf(AppTopBarByTestId) then
					table.insert(List1, value)
				end
			end
			local List2 = {}
			
			for _, value1 in List1 do
				table.insert(List2, rectOf(value1))
			end
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
			end)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), rectOf (copy), RenderResult (copy), v7 (copy)
				ExpectFunction(rectOf((RenderResult.getByTestId("SpotlightField")))).toEqual(v7)
			end)
			local Count = 0
			local v8 = v7
			local v9 = v7
			
			local function checkSpringFrame()
				-- upvalues: RenderResult (copy), v8 (ref), ExpectFunction (upval), v7 (copy), List2 (copy), Count (ref), GetStoreModule (upval), v9 (ref)
				local SpotlightFieldByTestId = RenderResult.getByTestId("SpotlightField")
				local _Rect = Rect.new(SpotlightFieldByTestId.AbsolutePosition, SpotlightFieldByTestId.AbsolutePosition + SpotlightFieldByTestId.AbsoluteSize)
				v8 = _Rect
				ExpectFunction({ y = _Rect.Min.Y, height = _Rect.Height }).toEqual({ y = v7.Min.Y, height = v7.Height })
				
				for _, value in List2 do
					ExpectFunction(_Rect.Max.X <= value.Min.X or value.Max.X <= _Rect.Min.X).toBe(true)
				end
				local SpotlightSurface = RenderResult.queryByTestId("SpotlightSurface")
				
				if SpotlightSurface ~= nil then
					Count += 1
					local _Rect1 = Rect.new(SpotlightSurface.AbsolutePosition, SpotlightSurface.AbsolutePosition + SpotlightSurface.AbsoluteSize)
					ExpectFunction(_Rect1.Min.X <= _Rect.Min.X and _Rect.Min.X - _Rect1.Min.X <= GetStoreModule().getTokens(false).Padding.Large).toBe(true)
					ExpectFunction(_Rect.Max.X <= _Rect1.Max.X and _Rect1.Max.X - _Rect.Max.X <= GetStoreModule().getTokens(false).Padding.Large).toBe(true)
					ExpectFunction(_Rect1.Min.Y <= _Rect.Min.Y and _Rect.Min.Y - _Rect1.Min.Y <= GetStoreModule().getTokens(false).Padding.Small).toBe(true)
					ExpectFunction(_Rect.Max.Y <= _Rect1.Max.Y).toBe(true)
					v9 = _Rect1
				end
			end
			
			local Y = -1
			local v10 = 0
			WaitUntilModule(function(): boolean
				-- upvalues: Count (ref), v10 (ref)
				return Count > 0 and v10 >= 20
			end, "the field and card hold their shape every spring frame until the spring is at rest", nil, function()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), checkSpringFrame (copy), RenderResult (copy), v10 (ref), Y (ref), Count (ref)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				checkSpringFrame()
				local SpotlightSurface = RenderResult.queryByTestId("SpotlightSurface")
				local Y1 = if SpotlightSurface == nil then -1 else SpotlightSurface.AbsoluteSize.Y
				v10 = if Y1 == Y and Count > 0 then v10 + 1 else 0
				Y = Y1
			end)
			ExpectFunction(Count > 0).toBe(true)
			ExpectFunction(v8.Width).toBe(v9.Width - 2 * GetStoreModule().getTokens(false).Padding.Large)
			ExpectFunction(v9.Width).toBe(WholePixelsModule(SpotlightCardWidthModule.of(Width, KenScaleAtPreferenceModule, GetStoreModule().getTokens(false))))
			ExpectFunction(math.abs((v9.Min.X + v9.Max.X) / 2 - Width / 2) <= 0.5).toBe(true)
			ExpectFunction({
				left = v8.Min.X - v9.Min.X,
				top = v8.Min.Y - v9.Min.Y
			}).toEqual({
				left = GetStoreModule().getTokens(false).Padding.Large,
				top = GetStoreModule().getTokens(false).Padding.Small
			})
			ExpectFunction(RenderResult.queryByTestId("SpotlightCancelButton")).toBeNil()
		end, 30000)
	end
	for _, value12 in { 1, 1.5 } do
		ItFunction(`narrow (token scale {value12}): the field's icon starts and ends centred on the header icon, and one icon is drawn on every frame`, function()
			-- upvalues: Callback (upval), displayOptions (upval), _Vector2_1 (upval), PagesStringsModule (upval), TokenScaleAtPreferenceModule (upval), value12 (copy), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), OtterModule (upval), Callback1 (upval), ExpectFunction (upval), Callback2 (upval)
			local _, CallbackResult2 = Callback(displayOptions(_Vector2_1), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(value12))
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, _Vector2_1, value12))
			
			local function _(Frame: Frame)
				return Frame.AbsolutePosition + Frame.AbsoluteSize / 2
			end
			
			local function drawn(QueryByTestIdResult): boolean
				local Parent = QueryByTestIdResult
				while Parent ~= nil and (Parent.ClassName ~= "ScreenGui" and Parent.ClassName ~= "Folder") do
					if not Parent.Visible then
						return false
					end
					Parent = Parent.Parent
				end
				return QueryByTestIdResult ~= nil
			end
			
			local function iconsDrawn(): number
				-- upvalues: drawn (copy), RenderResult (copy)
				local Count = 0
				
				for _, value in {
					"--topbar-button-search",
					"spotlight-search-input--search-icon"
				} do
					if drawn(RenderResult.queryByTestId(value)) then
						Count += 1
					end
				end
				return Count
			end
			
			local _ = function()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
			end
			
			local NewAbsolutePosition = nil
			Callback1(function()
				-- upvalues: NewAbsolutePosition (ref), RenderResult (copy), ExpectFunction (upval), iconsDrawn (copy)
				local NewAbsolutePosition1 = NewAbsolutePosition
				local TopbarButtonSearchByTestId = RenderResult.getByTestId("--topbar-button-search")
				NewAbsolutePosition = TopbarButtonSearchByTestId.AbsolutePosition + TopbarButtonSearchByTestId.AbsoluteSize / 2
				ExpectFunction(TopbarButtonSearchByTestId.AbsoluteSize.Y > 0 and NewAbsolutePosition1 == NewAbsolutePosition and iconsDrawn() == 1).toBe(true)
			end)
			Callback2(RenderResult.getByTestId("--topbar-button-search"))
			local SpotlightSearchInputSearchIconByTestId = RenderResult.getByTestId("spotlight-search-input--search-icon")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), SpotlightSearchInputSearchIconByTestId (copy)
				ExpectFunction(SpotlightSearchInputSearchIconByTestId.Parent.AbsoluteSize.Y > 0).toBe(true)
			end)
			ExpectFunction(SpotlightSearchInputSearchIconByTestId.AbsolutePosition + SpotlightSearchInputSearchIconByTestId.AbsoluteSize / 2).toEqual(NewAbsolutePosition)
			ExpectFunction((iconsDrawn())).toBe(1)
			local TopbarButtonSearchByTestId = RenderResult.getByTestId("--topbar-button-search")
			ExpectFunction(TopbarButtonSearchByTestId.AbsolutePosition + TopbarButtonSearchByTestId.AbsoluteSize / 2).toEqual(NewAbsolutePosition)
			
			for _ = 1, 150 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				ExpectFunction((iconsDrawn())).toBe(1)
			end
			RenderResult.getByTestId("spotlight-search-input--input--textbox"):FindFirstAncestorWhichIsA("ScreenGui").ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.commands.handleBackButton()
			end)
			local Count = 0
			local NewAbsolutePosition1 = nil
			while RenderResult.queryByTestId("spotlight-search-input--input--textbox") ~= nil and Count < 300 do
				ExpectFunction((iconsDrawn())).toBe(1)
				local SpotlightSearchInputSearchIconByTestId1 = RenderResult.getByTestId("spotlight-search-input--search-icon")
				NewAbsolutePosition1 = SpotlightSearchInputSearchIconByTestId1.AbsolutePosition + SpotlightSearchInputSearchIconByTestId1.AbsoluteSize / 2
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				Count += 1
			end
			ExpectFunction(RenderResult.queryByTestId("spotlight-search-input--input--textbox")).toBeNil()
			ExpectFunction((iconsDrawn())).toBe(1)
			ExpectFunction(NewAbsolutePosition1).toEqual(NewAbsolutePosition)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), drawn (copy), RenderResult (copy), NewAbsolutePosition (ref)
				ExpectFunction((drawn(RenderResult.queryByTestId("--topbar-button-search")))).toBe(true)
				local TopbarButtonSearchByTestId = RenderResult.getByTestId("--topbar-button-search")
				ExpectFunction(TopbarButtonSearchByTestId.AbsolutePosition + TopbarButtonSearchByTestId.AbsoluteSize / 2).toEqual(NewAbsolutePosition)
			end)
		end, 30000)
	end
	for _, value2 in { 1, 1.5 } do
		ItFunction(`narrow close (token scale {value2}): the field fades out as the bar's icon fades in, ending on the header button`, function()
			-- upvalues: Callback (upval), displayOptions (upval), _Vector2_1 (upval), PagesStringsModule (upval), TokenScaleAtPreferenceModule (upval), value2 (copy), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), OtterModule (upval), Callback1 (upval), ExpectFunction (upval), Callback2 (upval)
			local _, CallbackResult2 = Callback(displayOptions(_Vector2_1), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(value2))
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, _Vector2_1, value2))
			
			local function rectOf(Frame: Frame): Rect
				return Rect.new(Frame.AbsolutePosition, Frame.AbsolutePosition + Frame.AbsoluteSize)
			end
			
			local function _()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
			end
			
			local _Rect = nil
			Callback1(function()
				-- upvalues: _Rect (ref), RenderResult (copy), ExpectFunction (upval)
				local _Rect1: Rect = _Rect
				local TopbarButtonSearchByTestId = RenderResult.getByTestId("--topbar-button-search")
				_Rect = Rect.new(TopbarButtonSearchByTestId.AbsolutePosition, TopbarButtonSearchByTestId.AbsolutePosition + TopbarButtonSearchByTestId.AbsoluteSize)
				ExpectFunction(TopbarButtonSearchByTestId.AbsoluteSize.Y > 0 and _Rect1 == _Rect).toBe(true)
			end)
			Callback2(RenderResult.getByTestId("--topbar-button-search"))
			
			for _ = 1, 150 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
			end
			RenderResult.getByTestId("spotlight-search-input--input--textbox"):FindFirstAncestorWhichIsA("ScreenGui").ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.commands.handleBackButton()
			end)
			local GroupTransparencies = {}
			local GroupTransparencies1 = {}
			local v10: Rect? = nil
			local Count = 0
			while RenderResult.queryByTestId("spotlight-search-input--input--textbox") ~= nil and Count < 300 do
				local SpotlightIconStandInFadeByTestId = RenderResult.getByTestId("SpotlightIconStandInFade")
				table.insert(GroupTransparencies, RenderResult.getByTestId("SpotlightFieldFade").GroupTransparency)
				table.insert(GroupTransparencies1, SpotlightIconStandInFadeByTestId.GroupTransparency)
				local SpotlightSearchIconStandinByTestId = RenderResult.getByTestId("--spotlight-search-icon-standin")
				v10 = Rect.new(SpotlightSearchIconStandinByTestId.AbsolutePosition, SpotlightSearchIconStandinByTestId.AbsolutePosition + SpotlightSearchIconStandinByTestId.AbsoluteSize)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				Count += 1
			end
			ExpectFunction(RenderResult.queryByTestId("spotlight-search-input--input--textbox")).toBeNil()
			ExpectFunction(GroupTransparencies[1]).toBe(0)
			ExpectFunction(GroupTransparencies1[1]).toBe(1)
			local Flag = false
			
			for i = 1, #GroupTransparencies do
				ExpectFunction(GroupTransparencies[i] == 0).toBe(GroupTransparencies1[i] == 1)
			end
			for i1 = 2, #GroupTransparencies do
				ExpectFunction(GroupTransparencies[i1 - 1] <= GroupTransparencies[i1]).toBe(true)
				ExpectFunction(GroupTransparencies1[i1] <= GroupTransparencies1[i1 - 1]).toBe(true)
				
				if GroupTransparencies[i1] > 0 and GroupTransparencies[i1] < 1 then
					Flag = true
				end
			end
			ExpectFunction(Flag).toBe(true)
			ExpectFunction(GroupTransparencies[#GroupTransparencies] > 0.99).toBe(true)
			ExpectFunction(GroupTransparencies1[#GroupTransparencies1] < 0.01).toBe(true)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), rectOf (copy), RenderResult (copy), v10 (ref), _Rect (ref)
				ExpectFunction(rectOf((RenderResult.getByTestId("--topbar-button-search")))).toEqual(v10)
				ExpectFunction(v10).toEqual(_Rect)
			end)
		end, 30000)
	end
	ItFunction("narrow open: the bar's icon fades out as the field fades in, ending on the open field", function()
		-- upvalues: Callback (upval), displayOptions (upval), _Vector2_1 (upval), PagesStringsModule (upval), TokenScaleAtPreferenceModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), OtterModule (upval), Callback1 (upval), ExpectFunction (upval), Callback2 (upval), CreateFakeEngineInterfaceModule (upval), WaitUntilModule (upval)
		local _, CallbackResult2 = Callback(displayOptions(_Vector2_1), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			},
			policies = { SearchBar = true }
		})
		CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(1))
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, _Vector2_1, 1))
		
		local function _()
			-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
		end
		
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval)
			ExpectFunction(RenderResult.getByTestId("--topbar-button-search").AbsoluteSize.Y > 0).toBe(true)
		end)
		Callback2(RenderResult.getByTestId("--topbar-button-search"))
		local GroupTransparencies = {}
		local GroupTransparencies1 = {}
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		table.insert(List, FakeEngineInterfaceModule.destroy)
		local Count = 0
		local FullNames = {}
		local Parent = nil
		
		local function sampleFrame()
			-- upvalues: RenderResult (copy), GroupTransparencies (copy), GroupTransparencies1 (copy), Parent (ref), Count (ref), FakeEngineInterfaceModule (copy), FullNames (copy)
			local SpotlightFieldFade = RenderResult.queryByTestId("SpotlightFieldFade")
			local SpotlightIconStandInFade = RenderResult.queryByTestId("SpotlightIconStandInFade")
			
			if SpotlightFieldFade ~= nil and SpotlightIconStandInFade ~= nil then
				table.insert(GroupTransparencies, SpotlightFieldFade.GroupTransparency)
				table.insert(GroupTransparencies1, SpotlightIconStandInFade.GroupTransparency)
				Parent = SpotlightIconStandInFade.Parent
				
				if SpotlightIconStandInFade.Visible then
					Count += 1
				end
				for _, Object in FakeEngineInterfaceModule.navigable(Parent) do
					if Object == SpotlightIconStandInFade or Object:IsDescendantOf(SpotlightIconStandInFade) then
						table.insert(FullNames, Object:GetFullName())
					end
				end
			end
		end
		
		WaitUntilModule(function(): boolean
			-- upvalues: GroupTransparencies (copy), GroupTransparencies1 (copy)
			return #GroupTransparencies > 0 and GroupTransparencies[#GroupTransparencies] == 0 and GroupTransparencies1[#GroupTransparencies1] == 1
		end, "the icon cross-fade ends on the field", nil, function()
			-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), sampleFrame (copy)
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			task.wait()
			sampleFrame()
		end)
		ExpectFunction(GroupTransparencies[1] > 0).toBe(true)
		ExpectFunction(GroupTransparencies1[1] < 1).toBe(true)
		ExpectFunction(GroupTransparencies[#GroupTransparencies]).toBe(0)
		ExpectFunction(GroupTransparencies1[#GroupTransparencies1]).toBe(1)
		ExpectFunction(RenderResult.getByTestId("SpotlightIconStandInFade").Visible).toBe(false)
		ExpectFunction(Count > 0).toBe(true)
		ExpectFunction(FullNames).toEqual({})
		ExpectFunction(RenderResult.getByTestId("--spotlight-search-icon-standin").Selectable).toBe(false)
		local SpotlightSearchInputInputTextboxByTestId = RenderResult.getByTestId("spotlight-search-input--input--textbox")
		local Count1 = 0
		
		for _, value in FakeEngineInterfaceModule.navigable(Parent) do
			if SpotlightSearchInputInputTextboxByTestId:IsDescendantOf(value) then
				Count1 += 1
			end
		end
		ExpectFunction(Count1 > 0).toBe(true)
		
		for i = 2, #GroupTransparencies do
			ExpectFunction(GroupTransparencies[i] <= GroupTransparencies[i - 1]).toBe(true)
			ExpectFunction(GroupTransparencies1[i - 1] <= GroupTransparencies1[i]).toBe(true)
		end
	end, 30000)
	
	for _, value13 in {
		{ name = "narrow", viewport = _Vector2_1 },
		{ name = "wide", viewport = _Vector2_2 }
	} do
		ItFunction(`{value13.name}: the field keeps its instance and position from the open Spotlight to the end of the close`, function()
			-- upvalues: Callback (upval), displayOptions (upval), value13 (copy), PagesStringsModule (upval), TokenScaleAtPreferenceModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), OtterModule (upval), Callback1 (upval), ExpectFunction (upval)
			local _, CallbackResult2 = Callback(displayOptions(value13.viewport), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(1))
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, value13.viewport, 1))
			
			local function _()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
			end
			
			Callback1(function()
				-- upvalues: RenderResult (copy), ExpectFunction (upval)
				local TopbarButtonSearch = RenderResult.queryByTestId("--topbar-button-search") or RenderResult.queryByTestId("--topbar-search-input")
				ExpectFunction(TopbarButtonSearch ~= nil and TopbarButtonSearch.AbsoluteSize.Y > 0).toBe(true)
			end)
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
			end)
			
			for _ = 1, 150 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
			end
			RenderResult.getByTestId("spotlight-search-input--input--textbox"):FindFirstAncestorWhichIsA("ScreenGui").ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			local SpotlightSearchInputInputTextboxByTestId = RenderResult.getByTestId("spotlight-search-input--input--textbox")
			local AbsolutePosition = RenderResult.getByTestId("SpotlightField").AbsolutePosition
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.commands.handleBackButton()
			end)
			ExpectFunction(RenderResult.getByTestId("SpotlightField").AbsolutePosition).toEqual(AbsolutePosition)
			local v11: number? = nil
			local v12 = false
			local Count = 0
			while RenderResult.queryByTestId("spotlight-search-input--input--textbox") ~= nil and Count < 300 do
				if v11 == nil and RenderResult.getByTestId("spotlight-search-input--input--textbox") ~= SpotlightSearchInputInputTextboxByTestId then
					v11 = Count
				end
				local SpotlightFieldFade = RenderResult.queryByTestId("SpotlightFieldFade")
				v12 = v12 or SpotlightFieldFade ~= nil and SpotlightFieldFade.GroupTransparency > 0
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				Count += 1
			end
			ExpectFunction(RenderResult.queryByTestId("spotlight-search-input--input--textbox")).toBeNil()
			ExpectFunction(v11).toBeNil()
			ExpectFunction(v12).toBe(value13.name == "narrow")
		end, 30000)
	end
	local function openTypedThenClose(Viewport)
		-- upvalues: Callback (upval), displayOptions (upval), PagesStringsModule (upval), TokenScaleAtPreferenceModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval), WaitUntilModule (upval), OtterModule (upval)
		local _, CallbackResult2 = Callback(displayOptions(Viewport), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			},
			policies = { SearchBar = true }
		})
		CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(1))
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}, Viewport, 1))
		local _Rect = nil
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), _Rect (ref)
			local TopbarSearchInput = RenderResult.queryByTestId("--topbar-search-input") or RenderResult.queryByTestId("--topbar-button-search")
			ExpectFunction(TopbarSearchInput ~= nil and TopbarSearchInput.AbsoluteSize.Y > 0).toBe(true)
			_Rect = Rect.new(TopbarSearchInput.AbsolutePosition, TopbarSearchInput.AbsolutePosition + TopbarSearchInput.AbsoluteSize)
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: AppModule1 (copy)
			AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
		end)
		local v13 = ""
		local v14 = 0
		WaitUntilModule(function(): boolean
			-- upvalues: v14 (ref)
			return v14 >= 20
		end, "the Spotlight's field (and wide card) springs come to rest after the open", nil, function()
			-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), RenderResult (copy), v14 (ref), v13 (ref)
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			task.wait()
			local SpotlightField = RenderResult.queryByTestId("SpotlightField")
			local SpotlightSurface = RenderResult.queryByTestId("SpotlightSurface")
			local Text: string = if SpotlightField == nil then "" else `{SpotlightField.AbsolutePosition} {SpotlightField.AbsoluteSize} {if SpotlightSurface == nil then -1 else SpotlightSurface.AbsoluteSize.Y}`
			v14 = if Text == "" or Text ~= v13 then 0 else v14 + 1
			v13 = Text
		end)
		local SpotlightSearchInputInputTextboxByTestId = RenderResult.getByTestId("spotlight-search-input--input--textbox")
		SpotlightSearchInputInputTextboxByTestId:FindFirstAncestorWhichIsA("ScreenGui").ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		ReactTestingLibraryModule.act(function()
			-- upvalues: SpotlightSearchInputInputTextboxByTestId (copy)
			SpotlightSearchInputInputTextboxByTestId.Text = "abc"
			task.wait()
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: AppModule1 (copy)
			AppModule1.shell.commands.handleBackButton()
		end)
		
		return RenderResult, _Rect, SpotlightSearchInputInputTextboxByTestId
	end
	
	local _ = function()
		-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval)
		ReactTestingLibraryModule.act(function()
			-- upvalues: OtterModule (upval)
			OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
		end)
		task.wait()
	end
	
	for _, value14 in {
		{ name = "narrow", viewport = _Vector2_1 },
		{ name = "wide", viewport = _Vector2_2 }
	} do
		ItFunction(`{value14.name}: the close keeps the field's placeholder and typed text drawn on every frame`, function()
			-- upvalues: openTypedThenClose (copy), value14 (copy), ExpectFunction (upval), ReactTestingLibraryModule (upval), OtterModule (upval)
			local OpenTypedThenCloseResult, _, OpenTypedThenCloseResult3 = openTypedThenClose(value14.viewport)
			local Count = 0
			while OpenTypedThenCloseResult.queryByTestId("SpotlightField") ~= nil and Count < 300 do
				local SpotlightSearchInputInputTextboxByTestId = OpenTypedThenCloseResult.getByTestId("spotlight-search-input--input--textbox")
				ExpectFunction(SpotlightSearchInputInputTextboxByTestId).toBe(OpenTypedThenCloseResult3)
				ExpectFunction(SpotlightSearchInputInputTextboxByTestId.Text).toBe("abc")
				ExpectFunction(SpotlightSearchInputInputTextboxByTestId.PlaceholderText ~= "").toBe(true)
				ExpectFunction(SpotlightSearchInputInputTextboxByTestId.TextTransparency).toBe(0)
				Count += 1
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end
			ExpectFunction(Count > 0).toBe(true)
			ExpectFunction(Count < 300).toBe(true)
		end)
	end
	ItFunction("wide: the close keeps the card around the field on every frame, shrinking to the pill's rect", function()
		-- upvalues: openTypedThenClose (copy), _Vector2_2 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), OtterModule (upval)
		local OpenTypedThenCloseResult, OpenTypedThenCloseResult2 = openTypedThenClose(_Vector2_2)
		
		local function _(Frame: Frame): Rect
			return Rect.new(Frame.AbsolutePosition, Frame.AbsolutePosition + Frame.AbsoluteSize)
		end
		
		local v15: Rect? = nil
		local v16: Rect? = nil
		local Count = 0
		while OpenTypedThenCloseResult.queryByTestId("SpotlightField") ~= nil and Count < 300 do
			local SpotlightSurface = OpenTypedThenCloseResult.queryByTestId("SpotlightSurface")
			ExpectFunction(SpotlightSurface ~= nil).toBe(true)
			ExpectFunction(OpenTypedThenCloseResult.queryByTestId("TransientBody-SearchLandingPage")).toBeNil()
			local _Rect = Rect.new(SpotlightSurface.AbsolutePosition, SpotlightSurface.AbsolutePosition + SpotlightSurface.AbsoluteSize)
			
			if v15 ~= nil then
				ExpectFunction(v15.Min.X <= _Rect.Min.X).toBe(true)
				ExpectFunction(_Rect.Max.X <= v15.Max.X).toBe(true)
				ExpectFunction(v15.Min.Y <= _Rect.Min.Y).toBe(true)
				ExpectFunction(_Rect.Max.Y <= v15.Max.Y).toBe(true)
			end
			v15 = _Rect
			v16 = _Rect
			Count += 1
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			task.wait()
		end
		ExpectFunction(Count > 0).toBe(true)
		ExpectFunction(v16).toEqual(OpenTypedThenCloseResult2)
	end)
	ItFunction("wide: the close fades the card's fill, stroke and shadow with the progress, clear on the last frame", function()
		-- upvalues: openTypedThenClose (copy), _Vector2_2 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), OtterModule (upval)
		local OpenTypedThenCloseResult = openTypedThenClose(_Vector2_2)
		local BackgroundTransparencies = {}
		local List = {}
		local List1 = {}
		local Count = 0
		while OpenTypedThenCloseResult.queryByTestId("SpotlightField") ~= nil and Count < 300 do
			local SpotlightSurfaceByTestId = OpenTypedThenCloseResult.getByTestId("SpotlightSurface")
			local SpotlightCardShadowByTestId = OpenTypedThenCloseResult.getByTestId("SpotlightCardShadow")
			table.insert(BackgroundTransparencies, SpotlightSurfaceByTestId.BackgroundTransparency)
			table.insert(List, SpotlightSurfaceByTestId:FindFirstChildOfClass("UIStroke").Transparency)
			local Count1 = 0
			local Smallest = 1
			
			for _, UIShadow in SpotlightCardShadowByTestId:GetChildren() do
				if UIShadow.ClassName == "UIShadow" then
					Count1 += 1
					Smallest = math.min(Smallest, UIShadow.Transparency)
				end
			end
			ExpectFunction(Count1 > 0).toBe(true)
			table.insert(List1, Smallest)
			Count += 1
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			task.wait()
		end
		ExpectFunction(Count > 2).toBe(true)
		
		for _, value in { BackgroundTransparencies, List, List1 } do
			for i = 2, #value do
				ExpectFunction(value[i - 1] <= value[i]).toBe(true)
			end
			ExpectFunction(value[1] < 1).toBe(true)
			ExpectFunction(value[#value] > 0.99).toBe(true)
			local v17 = false
			
			for _, value1 in value do
				v17 = v17 or value[1] < value1 and value1 < 1
			end
			ExpectFunction(v17).toBe(true)
		end
	end)
	
	for _, value15 in {
		{ name = "portrait notch", insets = v2.presets.notch },
		{
			name = "landscape notch",
			insets = v2.presets.notchLandscape
		}
	} do
		ItFunction(`the field runs from the drawn icon to the full-screen header row on a {value15.name}`, function()
			-- upvalues: PlatformFlagsModule (upval), v2 (upval), value15 (copy), Callback (upval), displayOptions (upval), _Vector2_1 (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval), OtterModule (upval)
			if not PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing then return end
			v2.set(value15.insets)
			Callback(displayOptions(_Vector2_1), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { SearchBar = true }
			})
			local AppModule1 = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule1.destroy)
			local RenderResult = ReactTestingLibraryModule.render(inRoot({
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			}, _Vector2_1))
			
			local function rectOf(p2): Rect
				-- upvalues: RenderResult (copy)
				local ByTestId = RenderResult.getByTestId(p2)
				
				return Rect.new(ByTestId.AbsolutePosition, ByTestId.AbsolutePosition + ByTestId.AbsoluteSize)
			end
			
			local v18 = nil
			Callback1(function()
				-- upvalues: v18 (ref), RenderResult (copy), ExpectFunction (upval)
				local v19: Rect = v18
				local TopbarButtonSearchByTestId = RenderResult.getByTestId("--topbar-button-search")
				local _Rect = Rect.new(TopbarButtonSearchByTestId.AbsolutePosition, TopbarButtonSearchByTestId.AbsolutePosition + TopbarButtonSearchByTestId.AbsoluteSize)
				v18 = _Rect
				ExpectFunction(_Rect.Height > 0 and v19 == _Rect).toBe(true)
			end)
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.navigation.navigate("SearchLandingPage", { initialSearchText = "", searchType = "Games" })
			end)
			Callback1(function()
				-- upvalues: RenderResult (copy), ExpectFunction (upval), v18 (ref)
				local SpotlightSearchInputSearchIconByTestId = RenderResult.getByTestId("spotlight-search-input--search-icon")
				ExpectFunction(SpotlightSearchInputSearchIconByTestId.Parent.AbsoluteSize.Y > 0).toBe(true)
				ExpectFunction(SpotlightSearchInputSearchIconByTestId.AbsolutePosition + SpotlightSearchInputSearchIconByTestId.AbsoluteSize / 2).toEqual((v18.Min + v18.Max) / 2)
			end)
			
			for _ = 1, 120 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
			end
			Callback1(function()
				-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), ExpectFunction (upval), rectOf (copy)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				ExpectFunction(rectOf("SpotlightField")).toEqual(rectOf("SearchLandingFieldRoom"))
			end)
		end)
	end
	ItFunction("draws the app top banner and the shortcut bar renderers at their reserved rects", function()
		-- upvalues: Callback (upval), displayOptions (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), CreateChromeLayoutStoreModule (upval), CreateRootLayoutModule (upval), SafeArea (upval), SignalsModule (upval), CreateFakeInputStoreModule (upval), CreateAppChromeModule (upval), CreateFoundationChromeMetricsModule (upval), CreateVisibleTabsModule (upval), List (upval), TypedReactModule (upval), CreateTestChromeRenderersModule (upval), ReactTestingLibraryModule (upval), inRoot (upval), AppShellRootModule (upval), AppBackgroundModule (upval), AffixedChromeModule (upval), Callback1 (upval), ExpectFunction (upval), _Vector2 (upval)
		local CallbackResult, CallbackResult2 = Callback(displayOptions(), { localeTables = { ["en-us"] = { Home = "Home" } } })
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { { route = "Home", labelKey = "Home" } },
			pageOptions = { Home = { header = { titleKey = "Home" } } }
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		CallbackResult.navigation = AppShellModule.navigation
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = ChromeLayoutStoreModule,
			safeArea = SafeArea,
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setTouchEnabled(true)
		local v18 = 40
		local ScreenTop = {
			getHeight = function()
				-- upvalues: v18 (copy)
				return v18
			end
		}
		local v19 = true
		
		local function GetShown()
			-- upvalues: v19 (copy)
			return v19
		end
		
		local v20 = 48
		local AppChromeModule = CreateAppChromeModule({
			metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
			shell = AppShellModule,
			visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
				return true
			end),
			display = CallbackResult2,
			input = FakeInputStoreModule,
			chromeLayout = ChromeLayoutStoreModule,
			chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
			entryWidthOf = RootLayoutModule.entryWidthOf,
			definition = {
				hasNavBar = true,
				contributions = {
					screenTop = ScreenTop,
					screenBottom = {
						getShown = GetShown,
						getHeight = function()
							-- upvalues: v20 (copy)
							return v20
						end
					}
				}
			},
			safeArea = SafeArea
		})
		table.insert(List, function()
			-- upvalues: AppChromeModule (copy), RootLayoutModule (copy), AppShellModule (copy)
			AppChromeModule.destroy()
			RootLayoutModule.destroy()
			AppShellModule.destroy()
		end)
		local v21 = "FakeAppTopBanner"
		
		local function ScreenTop1()
			-- upvalues: TypedReactModule (upval), v21 (copy)
			return TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				[TypedReactModule.Tag] = `data-testid={v21}`
			})
		end
		
		local v22 = "FakeShortcutBar"
		local ChromeProps = {
			shell = AppShellModule,
			chrome = AppChromeModule,
			headerBarWidgets = {
				TitleWidget = function()
					return nil
				end,
				HeaderBarAction = function()
					return nil
				end
			},
			contributionRenderers = {
				screenTop = ScreenTop1,
				screenBottom = function()
					-- upvalues: TypedReactModule (upval), v22 (copy)
					return TypedReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 1),
						[TypedReactModule.Tag] = `data-testid={v22}`
					})
				end
			}
		}
		local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
		table.insert(List, TestChromeRenderersModule.destroy)
		local RenderResult = ReactTestingLibraryModule.render(inRoot({
			Root = TypedReactModule.createElement(AppShellRootModule, {
				layout = RootLayoutModule,
				backgroundLayer = TypedReactModule.createElement(AppBackgroundModule, { zIndex = 0, chromeProps = ChromeProps }),
				affixedLayer = TypedReactModule.createElement(AffixedChromeModule, {
					chromeProps = ChromeProps,
					navigationBar = TestChromeRenderersModule.NavigationBar,
					navigationRail = TestChromeRenderersModule.NavigationRail
				})
			})
		}))
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), _Vector2 (upval)
			local FakeAppTopBannerByTestId = RenderResult.getByTestId("FakeAppTopBanner")
			local AbsoluteSize = FakeAppTopBannerByTestId.AbsoluteSize
			ExpectFunction(FakeAppTopBannerByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).toEqual(Vector2.zero)
			ExpectFunction(AbsoluteSize).toEqual(Vector2.new(_Vector2.X, 60))
			local FakeShortcutBarByTestId = RenderResult.getByTestId("FakeShortcutBar")
			local AbsoluteSize1 = FakeShortcutBarByTestId.AbsoluteSize
			ExpectFunction(FakeShortcutBarByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).toEqual(Vector2.new(72, _Vector2.Y - 48))
			ExpectFunction(AbsoluteSize1).toEqual(Vector2.new(_Vector2.X - 72, 48))
		end)
	end)
	ItFunction("draws the rail at the derived width on a fresh mount and after a resize (Root feeds the token scale)", function()
		-- upvalues: TokensAtModule (upval), GetRuntimeHostFunction (upval), Callback (upval), displayOptions (upval), PagesStringsModule (upval), CreateAppModule (upval), PagesRootModule (upval), List (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), UniversalAppRootModule (upval), Callback1 (upval), ExpectFunction (upval), _Vector2_1 (upval)
		local _Vector2 = Vector2.new(1200, 800)
		
		local function railWidths(p2, RenderResult)
			-- upvalues: TokensAtModule (upval), GetRuntimeHostFunction (upval)
			return RenderResult.getByTestId("AppNavigationRail").AbsoluteSize.X, TokensAtModule(GetRuntimeHostFunction().getTheme(false), p2.getDevice(false), p2.getTokenScale(false)).Size.Size_1800
		end
		
		local _, CallbackResult2 = Callback(displayOptions(_Vector2), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			}
		})
		CallbackResult2.setTokenScale(1.25)
		local AppModule = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule.destroy)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(UniversalAppRootModule, { app = AppModule }))
		local v18 = nil
		local v19 = nil
		Callback1(function()
			-- upvalues: v18 (ref), v19 (ref), railWidths (copy), CallbackResult2 (copy), RenderResult (copy), ExpectFunction (upval)
			v18, v411 = railWidths(CallbackResult2, RenderResult)
			ExpectFunction(v18).toBe(v19)
		end)
		ReactTestingLibraryModule.cleanup()
		local _, CallbackResult2_1 = Callback(displayOptions(_Vector2_1), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			}
		})
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local RenderResult1 = ReactTestingLibraryModule.render(TypedReactModule.createElement(UniversalAppRootModule, { app = AppModule1 }))
		ReactTestingLibraryModule.act(function()
			-- upvalues: CallbackResult2_1 (copy), _Vector2 (copy)
			CallbackResult2_1.setViewportSize(_Vector2)
			CallbackResult2_1.setTokenScale(1.25)
		end)
		Callback1(function()
			-- upvalues: railWidths (copy), CallbackResult2_1 (copy), RenderResult1 (copy), ExpectFunction (upval), v18 (ref)
			local RailWidthsResult, RailWidthsResult2 = railWidths(CallbackResult2_1, RenderResult1)
			ExpectFunction(RailWidthsResult).toBe(RailWidthsResult2)
			ExpectFunction(RailWidthsResult).toBe(v18)
		end)
	end)
	ItFunction("draws a pushed header key's bar on its frame's first render", function()
		-- upvalues: Callback (upval), displayOptions (upval), PagesStringsModule (upval), SignalsModule (upval), t (upval), List (upval), CreateAppModule (upval), PagesRootModule (upval), ReactTestingLibraryModule (upval), inRoot (upval), TypedReactModule (upval), AppModule (upval), Callback1 (upval), ExpectFunction (upval)
		Callback(displayOptions(), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			}
		})
		local Signal2
		t.ready, Signal2 = SignalsModule.createSignal(false)
		table.insert(List, function()
			-- upvalues: t (upval)
			t.ready = nil
		end)
		local AppModule1 = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule1.destroy)
		local t1 = {}
		local HeaderBarOfFunction = AppModule1.chromeViewModels.headerBarOf
		
		function AppModule1.chromeViewModels.headerBarOf(Key)
			-- upvalues: HeaderBarOfFunction (copy), t1 (copy)
			local HeaderBarOfResult = HeaderBarOfFunction(Key)
			t1[Key] = t1[Key] or {}
			table.insert(t1[Key], HeaderBarOfResult ~= nil)
			
			return HeaderBarOfResult
		end
		
		ReactTestingLibraryModule.render(inRoot({
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		}))
		local ActiveHeaderKeyResult = AppModule1.chrome.activeHeaderKey(false)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), t1 (copy), ActiveHeaderKeyResult (copy)
			ExpectFunction(t1[ActiveHeaderKeyResult]).never.toBeNil()
		end)
		ExpectFunction(t1[ActiveHeaderKeyResult][1]).toBe(true)
		Signal2(true)
		local ActiveHeaderKeyResult1 = AppModule1.chrome.activeHeaderKey(false)
		ExpectFunction(ActiveHeaderKeyResult1).never.toBe(ActiveHeaderKeyResult)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), t1 (copy), ActiveHeaderKeyResult1 (copy)
			ExpectFunction(t1[ActiveHeaderKeyResult1]).never.toBeNil()
		end)
		ExpectFunction(t1[ActiveHeaderKeyResult1][1]).toBe(true)
		ReactTestingLibraryModule.act(function()
			-- upvalues: AppModule1 (copy)
			AppModule1.shell.commands.navigate("GamesList", { sortId = "sample" })
		end)
		local ActiveHeaderKeyResult2 = AppModule1.chrome.activeHeaderKey(false)
		ExpectFunction(ActiveHeaderKeyResult2).never.toBe(ActiveHeaderKeyResult1)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), t1 (copy), ActiveHeaderKeyResult2 (copy)
			ExpectFunction(t1[ActiveHeaderKeyResult2]).never.toBeNil()
		end)
		ExpectFunction(t1[ActiveHeaderKeyResult2][1]).toBe(true)
	end)
end)