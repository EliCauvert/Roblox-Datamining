local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local AffixedChromeModule = require(Parent.AppChrome.View.React.AffixedChrome)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local LayoutSamplerModule = require(Parent.Dev.LayoutCoreDev.layoutSampler)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local OtterModule = require(Parent.Otter)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local list = { "notifications", "buyRobux", "friends" }
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function Action(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.form)
	
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = if UseSignalStateResult == "inline" then UDim2.new(1, 0, 0, 40) else UDim2.fromOffset(40, 40),
		[TypedReactModule.Tag] = `data-testid=Action-{p1.action}-{UseSignalStateResult}`
	})
end

local Count = 0

local function ViewTab()
	-- upvalues: TypedReactModule (copy), Count (ref)
	return TypedReactModule.createElement("TextButton", {
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Text = "",
		[TypedReactModule.Event.Activated] = function()
			-- upvalues: Count (upval)
			Count += 1
		end,
		[TypedReactModule.Tag] = "data-testid=ViewTab"
	})
end

local function mount(X, Others, p1, p2, PreferredTextSize, p3, Enabled, p4)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), list (copy), SignalsModule (copy), AppLayoutsModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), InstallFunction (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), CreateFoundationChromeMetricsModule (copy), CreateAppChromeModule (copy), CreateVisibleTabsModule (copy), ReactTestingLibraryModule (copy), List (copy), ViewTab (copy), SignalsReactModule (copy), TypedReactModule (copy), Action (copy), CreateTestChromeRenderersModule (copy), FoundationModule (copy), AppShellRootModule (copy), AffixedChromeModule (copy), GetStoreModule (copy), ActFunction (copy)
	local _Vector2 = Vector2.new(X, 600)
	local CallbackResult, CallbackResult2 = Callback({
		viewport = _Vector2,
		orientation = if Enabled then Enum.ScreenOrientation.Portrait else Enum.ScreenOrientation.LandscapeLeft
	}, {
		localeTables = { ["en-us"] = { ["Nav.Page"] = "Tab" } },
		createTransientRequests = CreateTransientRequestsModule
	})
	local Actions = { { id = "search" } }
	
	for i = 1, Others do
		table.insert(Actions, { id = list[i] })
	end
	local Signal, Signal2 = SignalsModule.createSignal(p2 or "")
	local Config = if p2 then {
		titleKey = "Nav.Page",
		titleAlignment = "leading",
		actions = Actions
	} else {
		titleWidget = "logo",
		titleAlignment = "leading",
		actions = Actions
	}
	local Pages = {
		AppLayoutsModule.page("Detail", {
			header = {
				titleKey = "Nav.Page",
				leadingAction = "back",
				actions = { { id = "search" } }
			}
		})
	}
	
	if p3 then
		table.insert(Pages, AppLayoutsModule.page("Page", { header = Config }))
	else
		table.insert(Pages, AppLayoutsModule.page("Page", { header = Config }, nil, nil, if p2 then function()
			-- upvalues: Signal (copy)
			return { headerTitle = Signal }
		end else nil))
	end
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = {
			{
				labelKey = "Nav.Page",
				route = if p3 then "Views" else "Page"
			}
		},
		containers = if p3 then {
			Views = { views = { { route = "Page", labelKey = "Nav.Page" } } }
		} else nil,
		pages = Pages,
		transients = {
			AppLayoutsModule.transient("AnchoredSearch", { spotlight = { anchorAction = "search" } })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local InstallResult = InstallFunction()
	InstallResult.setTouchEnabled(Enabled == true)
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = CreateChromeLayoutStoreModule(),
		overscanMargin = function()
			return { left = 0, top = 0, right = 0, bottom = 0 }
		end,
		safeArea = function()
			return {
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}
		end
	})
	local Signal1, Signal2_1 = SignalsModule.createSignal(p1)
	local FoundationChromeMetricsModule = CreateFoundationChromeMetricsModule(CallbackResult2)
	local AppChromeModule = CreateAppChromeModule({
		metrics = FoundationChromeMetricsModule,
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = InstallResult,
		chromeLayout = RootLayoutModule.chromeLayout,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		entryWidthOf = RootLayoutModule.entryWidthOf,
		closingSpotlights = RootLayoutModule.closingSpotlights,
		headerWidgetsOf = function()
			-- upvalues: p4 (copy), Signal1 (copy)
			return {
				formsOf = function(p5)
					-- upvalues: p4 (upval)
					return if p5 == "search" then {
						{
							name = "inline",
							slot = "center",
							min = 300,
							max = p4 or 1e999
						},
						{ name = "icon", slot = "trailing", min = 40, rank = 10 }
					} else { { name = "icon", slot = "trailing", min = 40 } }
				end,
				titleWidgetWidth = function(_, p5)
					-- upvalues: Signal1 (upval)
					return Signal1(p5)
				end
			}
		end,
		definition = {
			hasNavBar = true,
			contributions = if p3 then {
				subtab = {
					getHeight = function(): number
						return 40
					end
				}
			} else nil
		}
	})
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y)
	Frame.Parent = ReactTestingLibraryModule.document
	local ScreenGui = ReactTestingLibraryModule.document:FindFirstAncestorWhichIsA("ScreenGui")
	local ZIndexBehavior = ScreenGui.ZIndexBehavior
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	table.insert(List, function()
		-- upvalues: ScreenGui (copy), ZIndexBehavior (copy), Frame (copy), AppChromeModule (copy), RootLayoutModule (copy), AppShellModule (copy), CallbackResult2 (copy)
		ScreenGui.ZIndexBehavior = ZIndexBehavior
		Frame:Destroy()
		AppChromeModule.destroy()
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	local ChromeProps = {
		shell = AppShellModule,
		chrome = AppChromeModule,
		contributionRenderers = if p3 then { subtab = ViewTab } else nil,
		headerBarWidgets = {
			TitleWidget = function()
				-- upvalues: SignalsReactModule (upval), Signal1 (copy), TypedReactModule (upval)
				return TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(SignalsReactModule.useSignalState(Signal1), 40),
					[TypedReactModule.Tag] = "data-testid=Title"
				})
			end,
			HeaderBarAction = Action
		}
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	
	return {
		result = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {
			overlayGui = Frame,
			preferences = { scale = 1, preferredTextSize = PreferredTextSize }
		}, {
			Root = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y) }, {
				Root = TypedReactModule.createElement(AppShellRootModule, {
					layout = RootLayoutModule,
					affixedLayer = TypedReactModule.createElement(AffixedChromeModule, {
						chromeProps = ChromeProps,
						navigationBar = TestChromeRenderersModule.NavigationBar,
						navigationRail = TestChromeRenderersModule.NavigationRail
					}),
					renderHeader = function(HeaderKey)
						-- upvalues: TypedReactModule (upval), TestChromeRenderersModule (copy)
						return TypedReactModule.createElement(TestChromeRenderersModule.HeaderBar, { headerKey = HeaderKey })
					end,
					spotlightField = function(p5)
						-- upvalues: TypedReactModule (upval)
						return TypedReactModule.createElement("Frame", {
							BackgroundTransparency = 1,
							ref = p5.focusRef,
							Size = UDim2.fromScale(1, 1)
						})
					end,
					renderEntry = function(p5)
						-- upvalues: TypedReactModule (upval)
						return if p5.name == "AnchoredSearch" then TypedReactModule.createElement("Frame", {
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 200)
						}, {
							Flex = TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink })
						}) else nil
					end
				})
			})
		})),
		iconTokens = function()
			-- upvalues: GetStoreModule (upval)
			return GetStoreModule().getTokens(false)
		end,
		chrome = AppChromeModule,
		metrics = FoundationChromeMetricsModule,
		layout = RootLayoutModule,
		setTitleWidth = function(p5)
			-- upvalues: ActFunction (upval), Signal2_1 (copy)
			ActFunction(function()
				-- upvalues: Signal2_1 (upval), p5 (copy)
				Signal2_1(p5)
			end)
		end,
		setViewportWidth = function(X)
			-- upvalues: ActFunction (upval), CallbackResult2 (copy), _Vector2 (copy)
			ActFunction(function()
				-- upvalues: CallbackResult2 (upval), X (copy), _Vector2 (upval)
				CallbackResult2.setViewportSize(Vector2.new(X, _Vector2.Y))
			end)
		end,
		setTitle = function(p5)
			-- upvalues: ActFunction (upval), Signal2 (copy)
			ActFunction(function()
				-- upvalues: Signal2 (upval), p5 (copy)
				Signal2(p5)
			end)
		end,
		openSpotlight = function()
			-- upvalues: ActFunction (upval), AppShellModule (copy)
			ActFunction(function()
				-- upvalues: AppShellModule (upval)
				AppShellModule.navigation.navigate("AnchoredSearch", {})
			end)
		end,
		closeSpotlight = function()
			-- upvalues: ActFunction (upval), AppShellModule (copy)
			ActFunction(function()
				-- upvalues: AppShellModule (upval)
				AppShellModule.navigation.goBack()
			end)
		end,
		pushDetail = function()
			-- upvalues: ActFunction (upval), AppShellModule (copy)
			ActFunction(function()
				-- upvalues: AppShellModule (upval)
				AppShellModule.navigation.navigate("Detail", {})
			end)
		end,
		pressBack = function(): boolean
			-- upvalues: ActFunction (upval), AppShellModule (copy)
			local HandleBackButtonResult = false
			ActFunction(function()
				-- upvalues: HandleBackButtonResult (ref), AppShellModule (upval)
				HandleBackButtonResult = AppShellModule.commands.handleBackButton()
			end)
			
			return HandleBackButtonResult
		end,
		routes = function()
			-- upvalues: AppShellModule (copy)
			local List = {}
			
			for _, value in AppShellModule.state.contexts(false) do
				for _, value1 in value.pageStack do
					table.insert(List, value1.name)
				end
			end
			for _, value2 in AppShellModule.state.transients(false) do
				table.insert(List, value2.name)
			end
			return List
		end,
		spotlightStep = function()
			-- upvalues: AppShellModule (copy), RootLayoutModule (copy)
			for _, value in AppShellModule.state.transients(false) do
				if value.name == "AnchoredSearch" then
					return RootLayoutModule.transientPresentation.spotlight(value.key, value.name).reveal
				end
			end
			return nil
		end
	}
end

local function _(Frame: Frame)
	return {
		left = Frame.AbsolutePosition.X,
		right = Frame.AbsolutePosition.X + Frame.AbsoluteSize.X
	}
end

local function drawnForm(Games, Others): string
	-- upvalues: ExpectFunction (copy), list (copy)
	local Result = Games.result
	local ActionSearchInline = Result.queryByTestId("Action-search-inline")
	
	if ActionSearchInline == nil then
		ExpectFunction(Result.getByTestId("Action-search-icon"):IsDescendantOf(Result.getByTestId("--foundation-header-bar--trailing"))).toBe(true)
		
		return "icon"
	end
	ExpectFunction(ActionSearchInline:IsDescendantOf(Result.getByTestId("--foundation-header-bar--content"))).toBe(true)
	local HeaderFitOfResult = Games.chrome.headerFitOf(Games.chrome.activeHeaderKey(false))
	local FoundationHeaderBarByTestId = Result.getByTestId("--foundation-header-bar")
	local config = {
		left = FoundationHeaderBarByTestId.AbsolutePosition.X,
		right = FoundationHeaderBarByTestId.AbsolutePosition.X + FoundationHeaderBarByTestId.AbsoluteSize.X
	}
	local config1 = {
		left = ActionSearchInline.AbsolutePosition.X,
		right = ActionSearchInline.AbsolutePosition.X + ActionSearchInline.AbsoluteSize.X
	}
	local Search = HeaderFitOfResult.actionAnchor("search", false)
	ExpectFunction(math.abs((config1.left + config1.right) / 2 - (config.left + config.right) / 2) <= 1).toBe(true)
	ExpectFunction(config1.right - config1.left).toBe(HeaderFitOfResult.inlineWidth(false))
	ExpectFunction(HeaderFitOfResult.inlineWidth(false)).toBe((math.max(Search.room, 300)))
	local Title = Result.queryByTestId("Title")
	
	if Title then
		ExpectFunction(({
			left = Title.AbsolutePosition.X,
			right = Title.AbsolutePosition.X + Title.AbsoluteSize.X
		}).right <= config1.left).toBe(true)
	end
	for i = 1, Others do
		local ByTestId = Result.getByTestId(`Action-{list[i]}-icon`)
		ExpectFunction(config1.right <= ({
			left = ByTestId.AbsolutePosition.X,
			right = ByTestId.AbsolutePosition.X + ByTestId.AbsoluteSize.X
		}).left).toBe(true)
	end
	return "inline"
end

DescribeFunction("header fit", function()
	-- upvalues: ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy), drawnForm (copy), ReactTestingLibraryModule (copy), LayoutSamplerModule (copy), List (copy), DescribeFunction (copy), ActFunction (copy), OtterModule (copy), StepFramesModule (copy), Count (ref), WaitUntilModule (copy)
	for _, Width in { 480, 1400 } do
		for i = 0, 3 do
			ItFunction(`draws the inline form centered, filling its room, exactly from its derived threshold, else the icon ({Width} wide, {i} other actions)`, function()
				-- upvalues: mount (upval), Width (copy), i (copy), Callback1 (upval), ExpectFunction (upval), drawnForm (upval)
				local MountResult = mount(Width, i, 40)
				Callback1(function()
					-- upvalues: Width (upval), ExpectFunction (upval), i (upval), MountResult (copy), drawnForm (upval)
					local Icon: string = if Width == 480 then "icon" else "inline"
					ExpectFunction({
						width = Width,
						others = i,
						form = MountResult.chrome.headerFitOf(MountResult.chrome.activeHeaderKey(false)).formOf("search", false)
					}).toEqual({ width = Width, others = i, form = Icon })
					ExpectFunction((drawnForm(MountResult, i))).toBe(Icon)
				end)
			end)
		end
		for i1 = 2, 3 do
			ItFunction(`{i1} other actions need a wider row inline than {i1 - 1} ({Width} wide)`, function()
				-- upvalues: mount (upval), Width (copy), Callback1 (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), i1 (copy)
				local function _(p5): number
					-- upvalues: mount (upval), Width (upval), Callback1 (upval), ReactTestingLibraryModule (upval)
					local MountResult = mount(Width, p5, 40)
					local Threshold = 0
					Callback1(function()
						-- upvalues: Threshold (ref), MountResult (copy)
						Threshold = MountResult.chrome.headerFitOf(MountResult.chrome.activeHeaderKey(false)).fit(false).thresholds[1]
					end)
					ReactTestingLibraryModule.cleanup()
					
					return Threshold
				end
				
				local MountResult = mount(Width, i1, 40)
				local Threshold = 0
				Callback1(function()
					-- upvalues: Threshold (ref), MountResult (copy)
					Threshold = MountResult.chrome.headerFitOf(MountResult.chrome.activeHeaderKey(false)).fit(false).thresholds[1]
				end)
				ReactTestingLibraryModule.cleanup()
				local Threshold1: number = Threshold
				local MountResult1 = mount(Width, i1 - 1, 40)
				local Threshold2 = 0
				Callback1(function()
					-- upvalues: Threshold2 (ref), MountResult1 (copy)
					Threshold2 = MountResult1.chrome.headerFitOf(MountResult1.chrome.activeHeaderKey(false)).fit(false).thresholds[1]
				end)
				ReactTestingLibraryModule.cleanup()
				ExpectFunction(Threshold2 < Threshold1).toBe(true)
			end)
		end
	end
	ItFunction("shrinks the inline form as the leading title widens, never flipping it", function()
		-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), drawnForm (upval)
		local MountResult = mount(1400, 2, 40)
		local HeaderFitOfResult = MountResult.chrome.headerFitOf(MountResult.chrome.activeHeaderKey(false))
		
		local function _()
			-- upvalues: HeaderFitOfResult (copy)
			return HeaderFitOfResult.actionAnchor("search", false).room
		end
		
		local Room = 0
		Callback1(function()
			-- upvalues: ExpectFunction (upval), drawnForm (upval), MountResult (copy), Room (ref), HeaderFitOfResult (copy)
			ExpectFunction((drawnForm(MountResult, 2))).toBe("inline")
			Room = HeaderFitOfResult.actionAnchor("search", false).room
		end)
		MountResult.setTitleWidth(300)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), drawnForm (upval), MountResult (copy), HeaderFitOfResult (copy), Room (ref)
			ExpectFunction((drawnForm(MountResult, 2))).toBe("inline")
			ExpectFunction(HeaderFitOfResult.actionAnchor("search", false).room < Room).toBe(true)
		end)
		MountResult.setTitleWidth(40)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), drawnForm (upval), MountResult (copy), HeaderFitOfResult (copy), Room (ref)
			ExpectFunction((drawnForm(MountResult, 2))).toBe("inline")
			ExpectFunction(HeaderFitOfResult.actionAnchor("search", false).room).toBe(Room)
		end)
	end)
	ItFunction("draws the shrunken inline form at its settled size on its first frame", function()
		-- upvalues: LayoutSamplerModule (upval), List (upval), mount (upval), Callback1 (upval), ExpectFunction (upval), drawnForm (upval)
		local v2 = nil
		local List1 = {}
		local OnLayoutFramesResult: () -> () = LayoutSamplerModule.onLayoutFrames(function()
			-- upvalues: v2 (ref), List1 (copy)
			local v3 = v2
			local ActionSearchInline = if v3 == nil then nil else v3.result.queryByTestId("Action-search-inline")
			
			if ActionSearchInline ~= nil then
				table.insert(List1, ActionSearchInline.Parent.Parent.AbsoluteSize.X)
			end
		end)
		table.insert(List, OnLayoutFramesResult)
		local MountResult = mount(1400, 3, 440, nil, nil, nil, nil, 400)
		v2 = MountResult
		local HeaderFitOfResult = MountResult.chrome.headerFitOf(MountResult.chrome.activeHeaderKey(false))
		local InlineWidthResult = 0
		Callback1(function()
			-- upvalues: InlineWidthResult (ref), HeaderFitOfResult (copy), ExpectFunction (upval), drawnForm (upval), MountResult (copy), List1 (copy)
			InlineWidthResult = HeaderFitOfResult.inlineWidth(false)
			ExpectFunction(InlineWidthResult < 400).toBe(true)
			ExpectFunction((drawnForm(MountResult, 3))).toBe("inline")
			ExpectFunction(#List1 > 0).toBe(true)
		end)
		OnLayoutFramesResult()
		
		for _, value in List1 do
			ExpectFunction(value).toBe(InlineWidthResult)
		end
	end)
	ItFunction("publishes the frame it draws for search as the Spotlight's anchor: the inline slot, then the icon's, then none", function()
		-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval)
		local MountResult = mount(1400, 1, 40)
		
		local function place()
			-- upvalues: MountResult (copy)
			return MountResult.layout.spotlightAnchorPlaceOf("AnchoredSearch")(false)
		end
		
		Callback1(function()
			-- upvalues: MountResult (copy), ExpectFunction (upval)
			ExpectFunction(MountResult.layout.spotlightAnchorPlaceOf("AnchoredSearch")(false).frame).toBe(MountResult.result.getByTestId("Action-search-inline").Parent.Parent)
			ExpectFunction(MountResult.layout.spotlightAnchorPlaceOf("AnchoredSearch")(false).isInline).toBe(true)
		end)
		MountResult.setViewportWidth(480)
		Callback1(function()
			-- upvalues: MountResult (copy), ExpectFunction (upval)
			ExpectFunction(MountResult.layout.spotlightAnchorPlaceOf("AnchoredSearch")(false).frame).toBe(MountResult.result.getByTestId("Action-search-icon").Parent.Parent)
			ExpectFunction(MountResult.layout.spotlightAnchorPlaceOf("AnchoredSearch")(false).isInline).toBe(false)
		end)
		MountResult.result.unmount()
		ExpectFunction(place()).toBeNil()
	end)
	ItFunction("opens the Spotlight against the published frame and follows it as the bar changes width", function()
		-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), drawnForm (upval)
		local Games = mount(1400, 1, 40, "Games")
		
		local function slotRect()
			-- upvalues: Games (copy)
			local Parent = Games.result.getByTestId("Action-search-inline").Parent.Parent
			local AbsolutePosition = Parent.AbsolutePosition
			local AbsoluteSize = Parent.AbsoluteSize
			
			return {
				x = AbsolutePosition.X,
				y = AbsolutePosition.Y,
				width = AbsoluteSize.X,
				height = AbsoluteSize.Y
			}
		end
		
		Callback1(function()
			-- upvalues: ExpectFunction (upval), drawnForm (upval), Games (copy)
			ExpectFunction((drawnForm(Games, 1))).toBe("inline")
		end)
		ExpectFunction(Games.spotlightStep()).toBeNil()
		Games.openSpotlight()
		local SpotlightStepResult = Games.spotlightStep()
		ExpectFunction(SpotlightStepResult).never.toBeNil()
		local SlotRectResult = slotRect()
		Callback1(function()
			-- upvalues: ExpectFunction (upval), SpotlightStepResult (copy), SlotRectResult (copy)
			ExpectFunction(SpotlightStepResult.isShown(false)).toBe(true)
			ExpectFunction(SpotlightStepResult.anchorRect(false)).toEqual(SlotRectResult)
		end)
		Games.setViewportWidth(1200)
		Callback1(function()
			-- upvalues: slotRect (copy), ExpectFunction (upval), SlotRectResult (copy), SpotlightStepResult (copy)
			local SlotRectResult1 = slotRect()
			ExpectFunction(SlotRectResult1.width < SlotRectResult.width).toBe(true)
			ExpectFunction(SpotlightStepResult.anchorRect(false)).toEqual(SlotRectResult1)
		end)
	end)
	DescribeFunction("an anchored Spotlight", function()
		-- upvalues: ActFunction (upval), OtterModule (upval), ItFunction (upval), mount (upval), Callback1 (upval), ExpectFunction (upval), drawnForm (upval), StepFramesModule (upval), Count (upval), WaitUntilModule (upval)
		local function rectOf(Frame: Frame): Rect
			return Rect.new(Frame.AbsolutePosition, Frame.AbsolutePosition + Frame.AbsoluteSize)
		end
		
		local function _()
			-- upvalues: ActFunction (upval), OtterModule (upval)
			ActFunction(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
		end
		
		ItFunction("keeps the title, Leading and Trailing drawn while open", function()
			-- upvalues: mount (upval), rectOf (copy), Callback1 (upval), ExpectFunction (upval), drawnForm (upval), StepFramesModule (upval), ActFunction (upval), OtterModule (upval)
			local Games = mount(1400, 1, 40, "Games")
			
			local function items()
				-- upvalues: Games (copy), rectOf (upval)
				local List = {}
				
				for _, value in Games.result.queryAllByText("Games") do
					table.insert(List, rectOf(value))
				end
				for _, value1 in { "Action-notifications-icon" } do
					table.insert(List, rectOf((Games.result.getByTestId(value1))))
				end
				return List
			end
			
			local t = {}
			Callback1(function()
				-- upvalues: ExpectFunction (upval), drawnForm (upval), Games (copy), t (ref), items (copy)
				ExpectFunction((drawnForm(Games, 1))).toBe("inline")
				t = items()
				ExpectFunction(#t).toBe(2)
			end)
			Games.openSpotlight()
			ExpectFunction((items())).toEqual(t)
			StepFramesModule(10, "the chrome items hold while the Spotlight opens", {
				step = function()
					-- upvalues: ActFunction (upval), OtterModule (upval)
					ActFunction(function()
						-- upvalues: OtterModule (upval)
						OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
					end)
					task.wait()
				end,
				eachFrame = function()
					-- upvalues: ExpectFunction (upval), items (copy), t (ref)
					ExpectFunction((items())).toEqual(t)
				end
			})
		end)
		ItFunction("closes the Spotlight on Back then leaves the page", function()
			-- upvalues: mount (upval), ExpectFunction (upval)
			local MountResult = mount(1400, 1, 40)
			MountResult.pushDetail()
			MountResult.openSpotlight()
			ExpectFunction(MountResult.routes()).toEqual({ "Page", "Detail", "AnchoredSearch" })
			ExpectFunction(MountResult.pressBack()).toBe(true)
			ExpectFunction(MountResult.routes()).toEqual({ "Page", "Detail" })
			ExpectFunction(MountResult.pressBack()).toBe(true)
			ExpectFunction(MountResult.routes()).toEqual({ "Page" })
		end)
		
		local function pressAt(Vector, Callback: () -> ())
			-- upvalues: ActFunction (upval)
			local VirtualInputManager = game:GetService("VirtualInputManager")
			ActFunction(function()
				-- upvalues: VirtualInputManager (copy), Vector (copy)
				VirtualInputManager:SendMouseButtonEvent(Vector.X, Vector.Y, 0, true, nil, 1)
				VirtualInputManager:WaitForInputEventsProcessed()
			end)
			
			if Callback then
				Callback()
			end
			ActFunction(function()
				-- upvalues: VirtualInputManager (copy), Vector (copy)
				VirtualInputManager:SendMouseButtonEvent(Vector.X, Vector.Y, 0, false, nil, 1)
				VirtualInputManager:WaitForInputEventsProcessed()
			end)
			VirtualInputManager:SendMouseMoveEvent(0, 0, game)
		end
		
		local _ = function(Frame: Frame)
			return Frame.AbsolutePosition + Frame.AbsoluteSize / 2
		end
		
		local _ = function(p5)
			-- upvalues: Callback1 (upval), ExpectFunction (upval)
			Callback1(function()
				-- upvalues: p5 (copy), ExpectFunction (upval)
				ExpectFunction(p5.result.getByTestId("SpotlightSurface").Parent.Visible).toBe(true)
			end)
		end
		
		ItFunction("a real press on a subtab tab hits the scrim and runs Back; the tab does not activate", function()
			-- upvalues: Count (upval), mount (upval), Callback1 (upval), ExpectFunction (upval), pressAt (copy)
			Count = 0
			local MountResult = mount(1000, 1, 40, nil, nil, true)
			local ViewTabByTestId = nil
			Callback1(function()
				-- upvalues: ViewTabByTestId (ref), MountResult (copy), ExpectFunction (upval)
				ViewTabByTestId = MountResult.result.getByTestId("ViewTab")
				ExpectFunction(ViewTabByTestId.AbsoluteSize.Y > 0).toBe(true)
			end)
			local Frame = ViewTabByTestId
			pressAt(Frame.AbsolutePosition + Frame.AbsoluteSize / 2)
			ExpectFunction(Count).toBe(1)
			MountResult.openSpotlight()
			Callback1(function()
				-- upvalues: MountResult (copy), ExpectFunction (upval)
				ExpectFunction(MountResult.result.getByTestId("SpotlightSurface").Parent.Visible).toBe(true)
			end)
			ExpectFunction(MountResult.routes()).toEqual({ "Views", "AnchoredSearch" })
			local Frame1 = ViewTabByTestId
			pressAt(Frame1.AbsolutePosition + Frame1.AbsoluteSize / 2)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), MountResult (copy)
				ExpectFunction(MountResult.routes()).toEqual({ "Views" })
			end)
			ExpectFunction(Count).toBe(1)
		end)
		ItFunction("a real press on empty bar space hits the scrim and runs Back", function()
			-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), pressAt (copy)
			local Games = mount(1000, 1, 40, "Games")
			Games.openSpotlight()
			Callback1(function()
				-- upvalues: Games (copy), ExpectFunction (upval)
				ExpectFunction(Games.result.getByTestId("SpotlightSurface").Parent.Visible).toBe(true)
			end)
			local FoundationHeaderBarByTestId = Games.result.getByTestId("--foundation-header-bar")
			pressAt(Vector2.new(FoundationHeaderBarByTestId.AbsolutePosition.X + 2, (FoundationHeaderBarByTestId.AbsolutePosition + FoundationHeaderBarByTestId.AbsoluteSize / 2).Y))
			Callback1(function()
				-- upvalues: ExpectFunction (upval), Games (copy)
				ExpectFunction(Games.routes()).toEqual({ "Page" })
			end)
		end)
		ItFunction("keeps the header row's slots in place while open, and back where they were on close", function()
			-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), drawnForm (upval), StepFramesModule (upval)
			local Games = mount(1400, 1, 40, "Games")
			
			local function slots()
				-- upvalues: Games (copy)
				local t = {}
				
				for _, value in { "leading", "content", "trailing" } do
					local QueryByTestIdResult = Games.result.queryByTestId(`--foundation-header-bar--{value}`)
					
					if QueryByTestIdResult then
						t[value] = Rect.new(QueryByTestIdResult.AbsolutePosition, QueryByTestIdResult.AbsolutePosition + QueryByTestIdResult.AbsoluteSize)
					end
				end
				return t
			end
			
			local t = {}
			Callback1(function()
				-- upvalues: ExpectFunction (upval), drawnForm (upval), Games (copy), t (ref), slots (copy)
				ExpectFunction((drawnForm(Games, 1))).toBe("inline")
				t = slots()
			end)
			Games.openSpotlight()
			Callback1(function()
				-- upvalues: Games (copy), ExpectFunction (upval)
				ExpectFunction(Games.result.getByTestId("SpotlightSurface").Parent.Visible).toBe(true)
			end)
			local SlotsResult = slots()
			StepFramesModule(10, "the slots hold while the Spotlight is open", {
				step = function()
					task.wait()
				end,
				eachFrame = function()
					-- upvalues: ExpectFunction (upval), slots (copy), SlotsResult (copy)
					ExpectFunction((slots())).toEqual(SlotsResult)
				end
			})
			Games.closeSpotlight()
			Callback1(function()
				-- upvalues: ExpectFunction (upval), slots (copy), t (ref)
				ExpectFunction((slots())).toEqual(t)
			end)
		end)
		
		local _ = function(Frame: Frame)
			local AbsolutePosition = Frame.AbsolutePosition
			local AbsoluteSize = Frame.AbsoluteSize
			
			return {
				x = AbsolutePosition.X,
				y = AbsolutePosition.Y,
				width = AbsoluteSize.X,
				height = AbsoluteSize.Y
			}
		end
		
		local _ = function(Vector, Vector1): boolean
			return Vector.x == Vector1.x and (Vector.y == Vector1.y and Vector.width == Vector1.width) and Vector.height == Vector1.height
		end
		
		local function drawn(ActionSearchIcon): boolean
			if ActionSearchIcon == nil or not ActionSearchIcon:IsDescendantOf(game) then
				return false
			end
			local Parent = ActionSearchIcon
			while Parent ~= nil and (Parent.ClassName ~= "ScreenGui" and Parent.ClassName ~= "Folder" and Parent ~= game) do
				if not Parent.Visible then
					return false
				end
				Parent = Parent.Parent
			end
			return true
		end
		
		local function startOf(Games)
			local v3 = Games.layout.spotlightAnchorPlaceOf("AnchoredSearch")(false)
			assert(v3 ~= nil, "the anchor action is drawn")
			local Frame = v3.frame
			local config = {
				x = Frame.AbsolutePosition.X,
				y = Frame.AbsolutePosition.Y,
				width = Frame.AbsoluteSize.X,
				height = Frame.AbsoluteSize.Y
			}
			local Start = Games.layout.spotlightFieldOf("AnchoredSearch", function()
				-- upvalues: config (copy)
				return config
			end)(false).start
			assert(Start ~= nil, "the anchor action has a start rect")
			
			return {
				x = Start.x,
				y = Start.y,
				width = Start.width,
				height = Start.height
			}
		end
		
		local function handOff(Games, ActionSearchInlineByTestId, p5)
			-- upvalues: drawn (copy), ExpectFunction (upval), ActFunction (upval), OtterModule (upval), WaitUntilModule (upval)
			local function oneField()
				-- upvalues: p5 (copy), Games (copy), ActionSearchInlineByTestId (copy), drawn (upval), ExpectFunction (upval)
				local ActionSearchIcon = if p5 then Games.result.queryByTestId("Action-search-icon") else ActionSearchInlineByTestId
				ExpectFunction((if drawn(ActionSearchIcon) then 1 else 0) + (if drawn((Games.result.queryByTestId("SpotlightField"))) then 1 else 0)).toBe(1)
			end
			
			local function stepSpring()
				-- upvalues: ActFunction (upval), OtterModule (upval)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end
			
			return function()
				-- upvalues: Games (copy)
				return (Games.result.queryByTestId("SpotlightField"))
			end, oneField, function(Callback)
				-- upvalues: ActFunction (upval), OtterModule (upval), WaitUntilModule (upval), oneField (copy), stepSpring (copy)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
				WaitUntilModule(function()
					-- upvalues: oneField (upval), Callback (copy)
					oneField()
					
					return Callback()
				end, "the field came to rest", 599, stepSpring)
			end, function()
				-- upvalues: Games (copy)
				local v3 = nil
				local v4 = 0
				
				return function(): boolean
					-- upvalues: Games (upval), v4 (ref), v3 (ref)
					local SpotlightField = Games.result.queryByTestId("SpotlightField")
					local SpotlightSurface = Games.result.queryByTestId("SpotlightSurface")
					local Parent = if SpotlightSurface then SpotlightSurface.Parent else nil
					
					if SpotlightField == nil or Parent ~= nil and not Parent.Visible then
						return false
					end
					local AbsolutePosition = SpotlightField.AbsolutePosition
					local AbsoluteSize = SpotlightField.AbsoluteSize
					local config = {
						x = AbsolutePosition.X,
						y = AbsolutePosition.Y,
						width = AbsoluteSize.X,
						height = AbsoluteSize.Y
					}
					local v5 = nil
					repeat
						if v3 ~= nil then
							local Vector = v3
							
							if Vector.x == config.x and (Vector.y == config.y and (Vector.width == config.width and Vector.height == config.height)) then
								v5 = v4 + 1
								break
							end
						end
						v5 = 0
					until true
					v4 = v5
					v3 = config
					
					return v4 >= 5
				end
			end
		end
		
		ItFunction("draws one search field on every frame: the Spotlight's from the bar's field's rect, and back to it", function()
			-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), drawnForm (upval), startOf (copy), handOff (copy), drawn (copy)
			local Games = mount(1400, 1, 40, "Games")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), drawnForm (upval), Games (copy)
				ExpectFunction((drawnForm(Games, 1))).toBe("inline")
			end)
			local ActionSearchInlineByTestId = Games.result.getByTestId("Action-search-inline")
			local AbsolutePosition = ActionSearchInlineByTestId.AbsolutePosition
			local AbsoluteSize = ActionSearchInlineByTestId.AbsoluteSize
			local config = {
				x = AbsolutePosition.X,
				y = AbsolutePosition.Y,
				width = AbsoluteSize.X,
				height = AbsoluteSize.Y
			}
			ExpectFunction((startOf(Games))).toEqual(config)
			local HandOffResult, HandOffResult2, HandOffResult3, HandOffResult4 = handOff(Games, ActionSearchInlineByTestId)
			HandOffResult2()
			Games.openSpotlight()
			HandOffResult2()
			ExpectFunction((drawn(HandOffResult()))).toBe(true)
			local Callback = ExpectFunction
			local HandOffResultResult = HandOffResult()
			local AbsolutePosition1 = HandOffResultResult.AbsolutePosition
			local AbsoluteSize1 = HandOffResultResult.AbsoluteSize
			Callback({
				x = AbsolutePosition1.X,
				y = AbsolutePosition1.Y,
				width = AbsoluteSize1.X,
				height = AbsoluteSize1.Y
			}).toEqual(config)
			HandOffResult3(HandOffResult4())
			Games.closeSpotlight()
			HandOffResult2()
			local Config = nil
			HandOffResult3(function(): boolean
				-- upvalues: HandOffResult (copy), Config (ref)
				local HandOffResultResult = HandOffResult()
				
				if HandOffResultResult == nil then
					return true
				else
					local AbsolutePosition = HandOffResultResult.AbsolutePosition
					local AbsoluteSize = HandOffResultResult.AbsoluteSize
					Config = {
						x = AbsolutePosition.X,
						y = AbsolutePosition.Y,
						width = AbsoluteSize.X,
						height = AbsoluteSize.Y
					}
					
					return false
				end
			end)
			ExpectFunction(Config).toEqual(config)
			ExpectFunction((drawn(ActionSearchInlineByTestId))).toBe(true)
		end)
		ItFunction("ends the field's spring back at once on a navigation, the bar's field shown in that frame", function()
			-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), drawnForm (upval), handOff (copy), StepFramesModule (upval), ActFunction (upval), OtterModule (upval)
			local Games = mount(1400, 1, 40, "Games")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), drawnForm (upval), Games (copy)
				ExpectFunction((drawnForm(Games, 1))).toBe("inline")
			end)
			local ActionSearchInlineByTestId = Games.result.getByTestId("Action-search-inline")
			local HandOffResult, HandOffResult2, HandOffResult3, HandOffResult4 = handOff(Games, ActionSearchInlineByTestId)
			Games.openSpotlight()
			HandOffResult3(HandOffResult4())
			Games.closeSpotlight()
			StepFramesModule(3, "one search field after the Spotlight closes", {
				step = function()
					-- upvalues: ActFunction (upval), OtterModule (upval)
					ActFunction(function()
						-- upvalues: OtterModule (upval)
						OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
					end)
					task.wait()
				end,
				eachFrame = function()
					-- upvalues: HandOffResult2 (copy)
					HandOffResult2()
				end
			})
			ExpectFunction(HandOffResult()).never.toBeNil()
			Games.pushDetail()
			ExpectFunction(HandOffResult()).toBeNil()
			ExpectFunction(ActionSearchInlineByTestId.Parent.Visible).toBe(true)
			ExpectFunction(Games.layout.closingSpotlights(false)).toEqual({})
		end)
		ItFunction("starts the Spotlight's field at the bar's field capped by its inline maximum, centered in Content", function()
			-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), startOf (copy), handOff (copy)
			local Games = mount(1400, 1, 40, "Games", nil, nil, nil, 400)
			local ActionSearchInlineByTestId = nil
			Callback1(function()
				-- upvalues: ActionSearchInlineByTestId (ref), Games (copy), ExpectFunction (upval)
				ActionSearchInlineByTestId = Games.result.getByTestId("Action-search-inline")
				ExpectFunction(Games.chrome.headerFitOf(Games.chrome.activeHeaderKey(false)).actionAnchor("search", false).room > 400).toBe(true)
				ExpectFunction(ActionSearchInlineByTestId.AbsoluteSize.X).toBe(400)
			end)
			local Frame = ActionSearchInlineByTestId
			local AbsolutePosition = Frame.AbsolutePosition
			local AbsoluteSize = Frame.AbsoluteSize
			local config = {
				x = AbsolutePosition.X,
				y = AbsolutePosition.Y,
				width = AbsoluteSize.X,
				height = AbsoluteSize.Y
			}
			ExpectFunction((startOf(Games))).toEqual(config)
			local HandOffResult, HandOffResult2 = handOff(Games, ActionSearchInlineByTestId)
			Games.openSpotlight()
			HandOffResult2()
			local HandOffResultResult = HandOffResult()
			local AbsolutePosition1 = HandOffResultResult.AbsolutePosition
			local AbsoluteSize1 = HandOffResultResult.AbsoluteSize
			ExpectFunction({
				x = AbsolutePosition1.X,
				y = AbsolutePosition1.Y,
				width = AbsoluteSize1.X,
				height = AbsoluteSize1.Y
			}).toEqual(config)
		end)
		ItFunction("starts the full-screen Spotlight's field with its icon on the bar's search icon", function()
			-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), drawnForm (upval), startOf (copy), handOff (copy)
			local Games = mount(480, 1, 40, "Games", nil, nil, true)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), drawnForm (upval), Games (copy)
				ExpectFunction((drawnForm(Games, 1))).toBe("icon")
			end)
			local ActionSearchIconByTestId = Games.result.getByTestId("Action-search-icon")
			local StartOfResult = startOf(Games)
			local HandOffResult, HandOffResult2 = handOff(Games, ActionSearchIconByTestId, true)
			HandOffResult2()
			Games.openSpotlight()
			HandOffResult2()
			local HandOffResultResult = HandOffResult()
			local AbsolutePosition = HandOffResultResult.AbsolutePosition
			local AbsoluteSize = HandOffResultResult.AbsoluteSize
			ExpectFunction({
				x = AbsolutePosition.X,
				y = AbsolutePosition.Y,
				width = AbsoluteSize.X,
				height = AbsoluteSize.Y
			}).toEqual(StartOfResult)
		end)
		ItFunction("draws one search field on every frame of the narrow close, ending at the bar's search icon", function()
			-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), drawnForm (upval), startOf (copy), drawn (copy), handOff (copy), ActFunction (upval), OtterModule (upval), WaitUntilModule (upval)
			local Games = mount(480, 1, 40, "Games", nil, nil, true)
			Callback1(function()
				-- upvalues: ExpectFunction (upval), drawnForm (upval), Games (copy)
				ExpectFunction((drawnForm(Games, 1))).toBe("icon")
			end)
			local ActionSearchIconByTestId = Games.result.getByTestId("Action-search-icon")
			local AbsolutePosition = ActionSearchIconByTestId.AbsolutePosition
			local AbsoluteSize = ActionSearchIconByTestId.AbsoluteSize
			local config = {
				x = AbsolutePosition.X,
				y = AbsolutePosition.Y,
				width = AbsoluteSize.X,
				height = AbsoluteSize.Y
			}
			local StartOfResult = startOf(Games)
			
			local function _()
				-- upvalues: Games (copy)
				return (Games.result.queryByTestId("Action-search-icon"))
			end
			
			local _ = function()
				-- upvalues: Games (copy)
				return (Games.result.queryByTestId("SpotlightField"))
			end
			
			local _ = function()
				-- upvalues: ExpectFunction (upval), drawn (upval), Games (copy)
				ExpectFunction((if drawn((Games.result.queryByTestId("Action-search-icon"))) then 1 else 0) + (if drawn((Games.result.queryByTestId("SpotlightField"))) then 1 else 0)).toBe(1)
			end
			
			local _, _, _, HandOffResult4 = handOff(Games, Games.result.queryByTestId("Action-search-icon"), true)
			Games.openSpotlight()
			local Callback = HandOffResult4()
			
			local function stepSpring()
				-- upvalues: ActFunction (upval), OtterModule (upval)
				ActFunction(function()
					-- upvalues: OtterModule (upval)
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end)
				task.wait()
			end
			
			ActFunction(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			task.wait()
			WaitUntilModule(function()
				-- upvalues: ExpectFunction (upval), drawn (upval), Games (copy), Callback (copy)
				ExpectFunction((if drawn((Games.result.queryByTestId("Action-search-icon"))) then 1 else 0) + (if drawn((Games.result.queryByTestId("SpotlightField"))) then 1 else 0)).toBe(1)
				
				return Callback()
			end, "the field came to rest", 599, stepSpring)
			Games.closeSpotlight()
			ExpectFunction((if drawn((Games.result.queryByTestId("Action-search-icon"))) then 1 else 0) + (if drawn((Games.result.queryByTestId("SpotlightField"))) then 1 else 0)).toBe(1)
			local Config = nil
			ActFunction(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			task.wait()
			WaitUntilModule(function(): boolean
				-- upvalues: ExpectFunction (upval), drawn (upval), Games (copy), Config (ref)
				ExpectFunction((if drawn((Games.result.queryByTestId("Action-search-icon"))) then 1 else 0) + (if drawn((Games.result.queryByTestId("SpotlightField"))) then 1 else 0)).toBe(1)
				local SpotlightField = Games.result.queryByTestId("SpotlightField")
				
				if SpotlightField == nil then
					return true
				else
					local AbsolutePosition = SpotlightField.AbsolutePosition
					local AbsoluteSize = SpotlightField.AbsoluteSize
					Config = {
						x = AbsolutePosition.X,
						y = AbsolutePosition.Y,
						width = AbsoluteSize.X,
						height = AbsoluteSize.Y
					}
					
					return false
				end
			end, "the Spotlight's field gone", 599, stepSpring)
			ExpectFunction(Config).toEqual(StartOfResult)
			ExpectFunction((drawn((Games.result.queryByTestId("Action-search-icon"))))).toBe(true)
			local ActionSearchIcon = Games.result.queryByTestId("Action-search-icon")
			local AbsolutePosition1 = ActionSearchIcon.AbsolutePosition
			local AbsoluteSize1 = ActionSearchIcon.AbsoluteSize
			ExpectFunction({
				x = AbsolutePosition1.X,
				y = AbsolutePosition1.Y,
				width = AbsoluteSize1.X,
				height = AbsoluteSize1.Y
			}).toEqual(config)
		end)
	end)
end)