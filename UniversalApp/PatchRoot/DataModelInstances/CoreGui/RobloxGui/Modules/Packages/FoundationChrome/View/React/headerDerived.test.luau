local Parent = script:FindFirstAncestor("FoundationChrome").Parent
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
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local RunLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).runLayoutFrames
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local CreateViewportOverlayModule = require(Parent.Dev.LayoutCoreDev.createViewportOverlay)
local SignalsReactModule = require(Parent.SignalsReact)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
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

local function mount(X, p1, p2, p3)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), AwaitFontsPreloadedModule (copy), TokenScaleAtPreferenceModule (copy), CreateAppShellModule (copy), InstallFunction (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), CreateFoundationChromeMetricsModule (copy), CreateAppChromeModule (copy), CreateVisibleTabsModule (copy), CreateViewportOverlayModule (copy), ReactTestingLibraryModule (copy), List (copy), SignalsReactModule (copy), TypedReactModule (copy), CreateTestChromeRenderersModule (copy), FoundationModule (copy), AppShellRootModule (copy), AffixedChromeModule (copy), ActFunction (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(X, 800) }, {
		localeTables = {
			["en-us"] = { ["Nav.Games"] = "Games", ["Detail.Title"] = "Detail" }
		}
	})
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { { route = "Games", labelKey = "Nav.Games" } },
		pageOptions = {
			Games = {
				header = { titleKey = "Nav.Games", actions = { { id = "search" } } }
			}
		},
		pages = {
			AppLayoutsModule.page("Detail", {
				header = {
					titleKey = "Detail.Title",
					leadingAction = "back",
					actions = { { id = "search" } }
				}
			})
		}
	})
	AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
	local P0 = p1 or 1
	CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(P0))
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local InstallResult = InstallFunction()
	InstallResult.setTouchEnabled(false)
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
		headerWidgetsOf = function()
			-- upvalues: p3 (copy)
			return {
				formsOf = function(_)
					-- upvalues: p3 (upval)
					return if p3 then {
						{ name = "inline", slot = "center", min = 300, max = 1e999 },
						{ name = "icon", slot = "trailing", min = 40, rank = 10 }
					} else { { name = "icon", slot = "trailing", min = 40 } }
				end,
				titleWidgetWidth = function(): number
					return 0
				end
			}
		end,
		definition = { hasNavBar = true }
	})
	local ViewportOverlayModule = CreateViewportOverlayModule(ReactTestingLibraryModule.document, Vector2.new(X, 800))
	local Overlay = ViewportOverlayModule.overlay
	
	if not p2 then
		ViewportOverlayModule.learnViewport()
	end
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(X, 800)
	Frame.BackgroundTransparency = 1
	table.insert(List, function()
		-- upvalues: Overlay (copy), AppChromeModule (copy), RootLayoutModule (copy), AppShellModule (copy), CallbackResult2 (copy)
		Overlay:Destroy()
		AppChromeModule.destroy()
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	local ChromeProps = {
		shell = AppShellModule,
		chrome = AppChromeModule,
		headerBarWidgets = {
			TitleWidget = function()
				return nil
			end,
			HeaderBarAction = function(p4)
				-- upvalues: SignalsReactModule (upval), TypedReactModule (upval)
				local UseSignalStateResult = SignalsReactModule.useSignalState(p4.form)
				
				return TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					Name = `Action-{UseSignalStateResult}`,
					Size = if UseSignalStateResult == "inline" then UDim2.new(1, 0, 0, 40) else UDim2.fromOffset(40, 40)
				})
			end
		}
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	local Frame1 = nil
	local v2 = nil
	
	if p2 then
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame11 = Instance.new("Frame")
		Frame11.BackgroundTransparency = 1
		Frame11.Size = UDim2.fromOffset(X, 800)
		Frame11.Parent = ScreenGui
		Frame1 = Frame11
		v2 = { container = Frame11 }
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
	end
	local Element = TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Overlay, preferences = { scale = P0 } }, {
		Root = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(X, 800) }, {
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
				renderEntry = function()
					return nil
				end
			})
		})
	})
	local v3 = nil
	v3 = {
		result = nil,
		holder = Frame1,
		render = function()
			-- upvalues: v3 (ref), ReactTestingLibraryModule (upval), Element (copy), v2 (ref)
			v3.result = ReactTestingLibraryModule.render(Element, v2)
		end,
		learnViewport = ViewportOverlayModule.learnViewport,
		chrome = AppChromeModule,
		metrics = FoundationChromeMetricsModule,
		navigate = function(p4)
			-- upvalues: ActFunction (upval), CallbackResult (copy)
			ActFunction(function()
				-- upvalues: CallbackResult (upval), p4 (copy)
				CallbackResult.navigation.navigate(p4)
			end)
		end,
		pop = function()
			-- upvalues: ActFunction (upval), CallbackResult (copy)
			ActFunction(function()
				-- upvalues: CallbackResult (upval)
				CallbackResult.navigation.goBack()
			end)
		end,
		resize = function(XOffset)
			-- upvalues: ActFunction (upval), Overlay (copy), CallbackResult2 (copy)
			ActFunction(function()
				-- upvalues: Overlay (upval), XOffset (copy), CallbackResult2 (upval)
				Overlay.Size = UDim2.fromOffset(XOffset, 800)
				CallbackResult2.setViewportSize(Vector2.new(XOffset, 800))
			end)
		end
	}
	
	if not p2 then
		v3.result = ReactTestingLibraryModule.render(Element, v2)
	end
	return v3
end

local function snapshot(p1)
	local Chrome = p1.chrome
	local ActiveHeaderKeyResult = Chrome.activeHeaderKey(false)
	local HeaderFitOfResult = Chrome.headerFitOf(ActiveHeaderKeyResult)
	local TopBars = {}
	
	for _, Frame in p1.result.getAllByTestId("AppTopBar") do
		table.insert(TopBars, Frame.AbsoluteSize)
	end
	return {
		topBars = TopBars,
		insets = Chrome.insetsOf(ActiveHeaderKeyResult)(false),
		bar = Chrome.headerBarOf(ActiveHeaderKeyResult)(false),
		step = HeaderFitOfResult.step(false),
		widths = HeaderFitOfResult.widths(false),
		form = HeaderFitOfResult.formOf("search", false)
	}
end

local function _(p2)
	-- upvalues: WaitForLayoutModule (copy), snapshot (copy)
	WaitForLayoutModule(p2.holder or p2.result.container)
	
	return (snapshot(p2))
end

DescribeFunction("derived top bar sizes", function()
	-- upvalues: ItFunction (copy), mount (copy), RunLayoutFramesFunction (copy), ActFunction (copy), CreateStepFrameModule (copy), ExpectFunction (copy), snapshot (copy), WaitForLayoutModule (copy), ReactTestingLibraryModule (copy)
	ItFunction("draws a title at the width the header fit counts, the same on every frame", function()
		-- upvalues: mount (upval), RunLayoutFramesFunction (upval), ActFunction (upval), CreateStepFrameModule (upval), ExpectFunction (upval)
		local MountResult = mount(1200, nil, true)
		local Count = 0
		local RunLayoutFramesResult = RunLayoutFramesFunction(MountResult.holder, {
			step = function()
				-- upvalues: ActFunction (upval), MountResult (copy)
				ActFunction(MountResult.render)
			end,
			waitFrame = CreateStepFrameModule(ActFunction),
			tick = function(): boolean
				-- upvalues: Count (ref), MountResult (copy)
				Count += 1
				
				if Count == 2 then
					MountResult.learnViewport()
				end
				return Count < 10
			end
		})
		local AppTopBarAllByTestIdEntry = MountResult.result.getAllByTestId("AppTopBar")[1]
		local v2 = nil
		
		for _, value in MountResult.result.getAllByText("Games") do
			if value:IsDescendantOf(AppTopBarAllByTestIdEntry) then
				v2 = value
			end
		end
		local Games = MountResult.metrics.headerRow.titleWidth("Games", false, false)
		ExpectFunction(#RunLayoutFramesResult.frames).toBeGreaterThan(1)
		
		for i, frame in RunLayoutFramesResult.frames do
			local ByInstanceEntry = frame.byInstance[v2]
			ExpectFunction({ i, ByInstanceEntry and ByInstanceEntry.rect.width }).toEqual({ i, Games })
		end
	end)
	
	for _, value in { "Games", "Detail" } do
		for _, value1 in {
			400,
			800,
			1200,
			1600,
			2400
		} do
			ItFunction(`draws the {value} header's slot content on its first frame where it settles ({value1} wide)`, function()
				-- upvalues: mount (upval), value1 (copy), RunLayoutFramesFunction (upval), ActFunction (upval), value (copy), CreateStepFrameModule (upval), ExpectFunction (upval)
				local MountResult = mount(value1, nil, true, true)
				local Count = 0
				local RunLayoutFramesResult = RunLayoutFramesFunction(MountResult.holder, {
					step = function()
						-- upvalues: ActFunction (upval), MountResult (copy), value (upval)
						ActFunction(MountResult.render)
						
						if value == "Detail" then
							MountResult.navigate("Detail")
						end
					end,
					waitFrame = CreateStepFrameModule(ActFunction),
					tick = function(): boolean
						-- upvalues: Count (ref), MountResult (copy)
						Count += 1
						
						if Count == 2 then
							MountResult.learnViewport()
						end
						return Count < 10
					end
				})
				local AppTopBarAllByTestId = MountResult.result.getAllByTestId("AppTopBar")
				local AppTopBarAllByTestIdEntry = AppTopBarAllByTestId[#AppTopBarAllByTestId]
				local Count1 = 0
				local List = {}
				
				for i, value2 in RunLayoutFramesResult.settled.byInstance do
					local ByInstanceEntry = RunLayoutFramesResult.frames[1].byInstance[i]
					
					if value2.isSelfDrawing and i:IsDescendantOf(AppTopBarAllByTestIdEntry) then
						Count1 += 1
						
						if ByInstanceEntry == nil or not ByInstanceEntry.isSelfDrawing then
							table.insert(List, `{i.Name} not drawn on the first frame`)
						elseif math.round(ByInstanceEntry.rect.x) ~= math.round(value2.rect.x) or math.round(ByInstanceEntry.rect.y) ~= math.round(value2.rect.y) then
							table.insert(List, `{i.Name} y {math.round(ByInstanceEntry.rect.y)} -> {math.round(value2.rect.y)}`)
						end
					end
				end
				ExpectFunction(Count1).toBeGreaterThan(0)
				ExpectFunction(List).toEqual({})
			end)
		end
	end
	ItFunction("has a pushed page's header fit right on its first frame", function()
		-- upvalues: mount (upval), snapshot (upval), ExpectFunction (upval), WaitForLayoutModule (upval)
		local MountResult = mount(1200)
		MountResult.navigate("Detail")
		task.wait()
		local ToEqualFunction: (any) -> () = ExpectFunction((snapshot(MountResult))).toEqual
		WaitForLayoutModule(MountResult.holder or MountResult.result.container)
		ToEqualFunction((snapshot(MountResult)))
	end)
	ItFunction("draws a leading-action title at the counted width at a fractional token scale", function()
		-- upvalues: mount (upval), WaitForLayoutModule (upval), snapshot (upval), ExpectFunction (upval)
		local MountResult = mount(1200, 1.0667)
		MountResult.navigate("Detail")
		WaitForLayoutModule(MountResult.holder or MountResult.result.container)
		local _ = snapshot(MountResult)
		local AppTopBarAllByTestId = MountResult.result.getAllByTestId("AppTopBar")
		local AppTopBarAllByTestIdEntry = AppTopBarAllByTestId[#AppTopBarAllByTestId]
		local X = nil
		
		for _, Frame in MountResult.result.getAllByText("Detail") do
			if Frame:IsDescendantOf(AppTopBarAllByTestIdEntry) then
				X = Frame.AbsoluteSize.X
			end
		end
		ExpectFunction(X).toBe(MountResult.metrics.headerRow.titleWidth("Detail", true, false))
	end)
	ItFunction("restores a covered page's bar after a resize across 600 as a fresh mount has it (D-53)", function()
		-- upvalues: mount (upval), snapshot (upval), ReactTestingLibraryModule (upval), WaitForLayoutModule (upval), ExpectFunction (upval)
		local MountResult = mount(1200)
		MountResult.navigate("Detail")
		task.wait()
		MountResult.resize(500)
		task.wait()
		MountResult.pop()
		task.wait()
		local SnapshotResult = snapshot(MountResult)
		ReactTestingLibraryModule.cleanup()
		local MountResult1 = mount(500)
		WaitForLayoutModule(MountResult1.holder or MountResult1.result.container)
		ExpectFunction(SnapshotResult).toEqual((snapshot(MountResult1)))
	end)
	
	for _, value2 in { { from = 500, to = 1200 }, { from = 1200, to = 500 } } do
		ItFunction(`has our top bar frame and insets right on the first frame after {value2.from} to {value2.to}`, function()
			-- upvalues: mount (upval), value2 (copy), snapshot (upval), ReactTestingLibraryModule (upval), WaitForLayoutModule (upval), ExpectFunction (upval)
			local MountResult = mount(value2.from)
			task.wait()
			MountResult.resize(value2.to)
			task.wait()
			local SnapshotResult = snapshot(MountResult)
			ReactTestingLibraryModule.cleanup()
			local MountResult1 = mount(value2.to)
			WaitForLayoutModule(MountResult1.holder or MountResult1.result.container)
			local SnapshotResult1 = snapshot(MountResult1)
			ExpectFunction({
				topBars = SnapshotResult.topBars,
				insets = SnapshotResult.insets
			}).toEqual({
				topBars = SnapshotResult1.topBars,
				insets = SnapshotResult1.insets
			})
		end)
	end
end)