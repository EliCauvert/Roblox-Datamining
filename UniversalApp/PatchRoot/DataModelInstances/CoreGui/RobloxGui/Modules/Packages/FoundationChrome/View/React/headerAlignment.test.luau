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
local AppBackgroundModule = require(Parent.AppChrome.View.React.AppBackground)
local PlatformFlagsModule = require(Parent.PlatformFlags.PlatformFlags)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local FoundationModule = require(Parent.Foundation)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Widths = { 400, 900, 1300, 2560 }
local Scales = { 1, 1.5 }
local config = { [1] = 4, [1.5] = 6 }
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function Body(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = "Body", Size = UDim2.new(1, 0, 0, 2000) })
end

local function createViewModel(Entry, ShellContext, Composition)
	-- upvalues: CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), CreatePageFunction (copy), JsonAdapterModule (copy)
	return (CreateEntryViewModelModule({
		fieldReaders = TestFieldReadersModule,
		entry = Entry,
		shellContext = ShellContext,
		resource = CreatePageFunction({
			definition = table.freeze({
				name = Entry.name,
				layout = { content = "scroll", composition = Composition }
			}),
			adapter = JsonAdapterModule
		}),
		create = function()
			return {}
		end
	}))
end

local function Screen(p1)
	-- upvalues: TypedReactModule (copy), CreatePageFunction (copy), JsonAdapterModule (copy), PageFrameModule (copy), TestFieldReadersModule (copy), Body (copy)
	return TypedReactModule.createElement(PageFrameModule, {
		fieldReaders = TestFieldReadersModule,
		entry = p1.entry,
		resource = TypedReactModule.useMemo(function()
			-- upvalues: CreatePageFunction (upval), p1 (copy), JsonAdapterModule (upval)
			return (CreatePageFunction({
				definition = table.freeze({
					name = p1.entry.name,
					layout = { content = "scroll", composition = p1.composition }
				}),
				adapter = JsonAdapterModule
			}))
		end, {}),
		body = Body,
		viewModel = p1.entry.viewModel
	})
end

local function SubtabRenderer()
	-- upvalues: TypedReactModule (copy), GetRuntimeHostFunction (copy), FoundationModule (copy)
	local Fill, Fill2 = TypedReactModule.useState("Fill")
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "auto-y",
		testId = "--tabs-container",
		Size = UDim2.fromScale(1, 0),
		onAbsoluteSizeChanged = TypedReactModule.useCallback(function(Frame)
			-- upvalues: GetRuntimeHostFunction (upval), Fill2 (copy)
			Fill2(if Frame.AbsoluteSize.X / GetRuntimeHostFunction().getDisplayStore().getPlatformScale(false) <= 600 then "Fill" else "Fit")
		end, {})
	}, {
		Tabs = TypedReactModule.createElement(FoundationModule.Tabs, {
			activeTabId = "Shelf",
			testId = "--tabs",
			tabs = {
				{ id = "Shelf", text = "Shelf" },
				{ id = "Queue", text = "Queue" }
			},
			onActivated = function() end,
			size = FoundationModule.Enums.InputSize.Medium,
			fillBehavior = FoundationModule.Enums.FillBehavior[Fill]
		})
	})
end

local v2 = nil

local function mount(p1, p2)
	-- upvalues: Callback (copy), TokenScaleAtPreferenceModule (copy), createViewModel (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), CreatePageFunction (copy), JsonAdapterModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), InstallFunction (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), CreateFoundationChromeMetricsModule (copy), v2 (ref), CreateAppChromeModule (copy), CreateVisibleTabsModule (copy), ReactTestingLibraryModule (copy), List (copy), TypedReactModule (copy), SubtabRenderer (copy), CreateTestChromeRenderersModule (copy), FoundationModule (copy), AppShellRootModule (copy), AppBackgroundModule (copy), AffixedChromeModule (copy), Screen (copy)
	local _Vector2: Vector2 = if p1.hasRail then Vector2.new(p1.width, 600) else Vector2.new(p1.width, p1.width + 600)
	local CallbackResult, CallbackResult2 = Callback({
		viewport = _Vector2,
		orientation = if p1.hasRail then Enum.ScreenOrientation.LandscapeLeft else Enum.ScreenOrientation.Portrait,
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	}, {
		localeTables = {
			["en-us"] = {
				["Page.Title"] = p1.title or "Page",
				["Nav.Page"] = "Tab"
			}
		}
	})
	CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(p1.scale))
	local Header = {
		titleKey = "Page.Title",
		titleAlignment = p1.alignment or "leading",
		leadingAction = p1.leadingAction,
		actions = if p1.bare then {} else { { id = "search" }, { id = "share" } }
	}
	local HeaderActions = {}
	
	for i = 1, p1.custom or 0 do
		table.insert(Header.actions, { icon = "X", id = `custom{i}` })
		HeaderActions[`custom{i}`] = { onActivated = function() end }
	end
	local function viewModelOf(Entry, ShellContext)
		-- upvalues: p1 (copy), createViewModel (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), CreatePageFunction (upval), JsonAdapterModule (upval), HeaderActions (copy)
		return if p1.custom == nil then createViewModel(Entry, ShellContext, p1.composition) else CreateEntryViewModelModule({
			fieldReaders = TestFieldReadersModule,
			entry = Entry,
			shellContext = ShellContext,
			resource = CreatePageFunction({
				definition = table.freeze({
					name = Entry.name,
					layout = { content = "scroll", composition = p1.composition }
				}),
				adapter = JsonAdapterModule
			}),
			create = function()
				-- upvalues: HeaderActions (upval)
				return { headerActions = HeaderActions }
			end
		})
	end
	
	local function createViewModelOfComposition(p3, ShellContext)
		-- upvalues: createViewModel (upval), p1 (copy)
		return (createViewModel(p3, ShellContext, p1.composition))
	end
	
	local ShellTestStructureModuleResult = if p2 then ShellTestStructureModule({
		bar = { { route = "Page", labelKey = "Nav.Page" } },
		containers = {
			Page = {
				initial = "Shelf",
				views = {
					{ route = "Shelf", labelKey = "Nav.Page" },
					{ route = "Queue", labelKey = "Nav.Page" }
				}
			}
		},
		pages = {
			AppLayoutsModule.page("Page", { header = Header }, nil, nil, createViewModelOfComposition),
			AppLayoutsModule.page("Shelf", {
				header = Header,
				layout = { composition = p1.composition }
			}, nil, nil, createViewModelOfComposition),
			AppLayoutsModule.page("Queue", {
				header = Header,
				layout = { composition = p1.composition }
			}, nil, nil, createViewModelOfComposition)
		}
	}) else ShellTestStructureModule({
		bar = { { route = "Page", labelKey = "Nav.Page" } },
		pages = {
			AppLayoutsModule.page("Page", {
				header = Header,
				layout = { composition = p1.composition }
			}, nil, nil, viewModelOf)
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local InstallResult = InstallFunction()
	InstallResult.setTouchEnabled(not p1.hasRail)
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
	v2 = FoundationChromeMetricsModule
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
			return {
				titleWidgetWidth = function(): number
					return 0
				end
			}
		end,
		definition = {
			hasNavBar = true,
			contributions = if p2 then {
				subtab = {
					getHeight = function(): number
						return 48
					end
				}
			} else nil
		}
	})
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y)
	Frame.Parent = ReactTestingLibraryModule.document
	table.insert(List, function()
		-- upvalues: Frame (copy), AppChromeModule (copy), RootLayoutModule (copy), AppShellModule (copy), CallbackResult2 (copy)
		Frame:Destroy()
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
			HeaderBarAction = function(p3)
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("Frame", {
					Size = UDim2.fromOffset(40, 40),
					[TypedReactModule.Tag] = `data-testid=Action-{p3.action}`
				})
			end
		},
		contributionRenderers = if p2 then { subtab = SubtabRenderer } else nil
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame, preferences = { scale = p1.scale } }, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y),
			[TypedReactModule.Tag] = "data-testid=Root"
		}, {
			Root = TypedReactModule.createElement(AppShellRootModule, {
				layout = RootLayoutModule,
				backgroundLayer = TypedReactModule.createElement(AppBackgroundModule, { zIndex = 0, chromeProps = ChromeProps }),
				affixedLayer = TypedReactModule.createElement(AffixedChromeModule, {
					chromeProps = ChromeProps,
					navigationBar = TestChromeRenderersModule.NavigationBar,
					navigationRail = TestChromeRenderersModule.NavigationRail
				}),
				renderHeader = function(HeaderKey)
					-- upvalues: TypedReactModule (upval), TestChromeRenderersModule (copy)
					return TypedReactModule.createElement(TestChromeRenderersModule.HeaderBar, { headerKey = HeaderKey })
				end,
				renderEntry = function(Entry)
					-- upvalues: TypedReactModule (upval), Screen (upval), p1 (copy)
					return TypedReactModule.createElement(Screen, { entry = Entry, composition = p1.composition })
				end
			})
		})
	}))
end

local function _(Frame: Frame)
	return {
		left = Frame.AbsolutePosition.X,
		right = Frame.AbsolutePosition.X + Frame.AbsoluteSize.X
	}
end

local _ = function(p3)
	local PageCanvasByTestId = p3.getByTestId("PageCanvas")
	local config = {
		left = PageCanvasByTestId.AbsolutePosition.X,
		right = PageCanvasByTestId.AbsolutePosition.X + PageCanvasByTestId.AbsoluteSize.X
	}
	local PageCanvasPadding = p3.queryByTestId("PageCanvas--padding")
	
	if PageCanvasPadding then
		config.left += PageCanvasPadding.PaddingLeft.Offset
		config.right -= PageCanvasPadding.PaddingRight.Offset
	end
	return config
end

local function drawnAbove(AppTopBarByTestId, PageCanvasByTestId): boolean
	local Parent = AppTopBarByTestId.Parent
	while Parent and not PageCanvasByTestId:IsDescendantOf(Parent) do
		Parent = Parent.Parent
	end
	local function _(Parent1)
		-- upvalues: Parent (ref)
		local Parent2 = Parent1
		while Parent2.Parent ~= Parent do
			Parent2 = Parent2.Parent
		end
		return Parent2
	end
	
	local Parent1 = AppTopBarByTestId
	while Parent1.Parent ~= Parent do
		Parent1 = Parent1.Parent
	end
	local ZIndex = Parent1.ZIndex
	local Parent2 = PageCanvasByTestId
	while Parent2.Parent ~= Parent do
		Parent2 = Parent2.Parent
	end
	return Parent2.ZIndex < ZIndex
end

local _ = function(p3): string
	return `{p3.width} wide, scale {p3.scale}, {if p3.hasRail then "rail" else "bottom bar"}`
end

DescribeFunction("header alignment", function()
	-- upvalues: Widths (copy), Scales (copy), ItFunction (copy), mount (copy), Callback1 (copy), config (copy), TokenScaleAtPreferenceModule (copy), ExpectFunction (copy)
	for _, Composition in { "discovery", "detail", "none" } do
		for _, HasRail in { true, false } do
			local WithTheRail: string = if HasRail then "with the rail" else "with the bottom bar"
			local SpansThePaneWithTheBody: string = if Composition == "none" then "spans the pane with the Body" else "takes the Body's margin, max width and centring"
			for _, width in Widths do
				for _, scale in Scales do
					ItFunction(`{SpansThePaneWithTheBody} ({Composition}, {WithTheRail}, {width} wide, scale {scale})`, function()
						-- upvalues: width (copy), scale (copy), HasRail (copy), Composition (copy), mount (upval), Callback1 (upval), config (upval), TokenScaleAtPreferenceModule (upval), ExpectFunction (upval)
						local config1 = {
							width = width,
							scale = scale,
							hasRail = HasRail,
							composition = Composition
						}
						local MountResult = mount(config1)
						Callback1(function()
							-- upvalues: MountResult (copy), Composition (upval), config (upval), TokenScaleAtPreferenceModule (upval), scale (upval), ExpectFunction (upval), config1 (copy)
							local FoundationHeaderBarByTestId = MountResult.getByTestId("--foundation-header-bar")
							local config2 = {
								left = FoundationHeaderBarByTestId.AbsolutePosition.X,
								right = FoundationHeaderBarByTestId.AbsolutePosition.X + FoundationHeaderBarByTestId.AbsoluteSize.X
							}
							local PageCanvasByTestId = MountResult.getByTestId("PageCanvas")
							local Body = {
								left = PageCanvasByTestId.AbsolutePosition.X,
								right = PageCanvasByTestId.AbsolutePosition.X + PageCanvasByTestId.AbsoluteSize.X
							}
							local PageCanvasPadding = MountResult.queryByTestId("PageCanvas--padding")
							
							if PageCanvasPadding then
								Body.left += PageCanvasPadding.PaddingLeft.Offset
								Body.right -= PageCanvasPadding.PaddingRight.Offset
							end
							local LeftDelta = Body.left - config2.left
							ExpectFunction({
								at = `{config1.width} wide, scale {config1.scale}, {if config1.hasRail then "rail" else "bottom bar"}`,
								overhang = config2.right - Body.right - LeftDelta,
								outward = LeftDelta >= 0
							}).toEqual({
								outward = true,
								at = `{config1.width} wide, scale {config1.scale}, {if config1.hasRail then "rail" else "bottom bar"}`,
								overhang = if Composition == "none" then 0 else config[TokenScaleAtPreferenceModule(scale)]
							})
							
							if Composition == "none" then
								local ContentPaneByTestId = MountResult.getByTestId("ContentPane")
								ExpectFunction({
									at = `{config1.width} wide, scale {config1.scale}, {if config1.hasRail then "rail" else "bottom bar"}`,
									body = Body
								}).toEqual({
									at = `{config1.width} wide, scale {config1.scale}, {if config1.hasRail then "rail" else "bottom bar"}`,
									body = {
										left = ContentPaneByTestId.AbsolutePosition.X,
										right = ContentPaneByTestId.AbsolutePosition.X + ContentPaneByTestId.AbsoluteSize.X
									}
								})
							end
						end)
					end)
				end
			end
		end
	end
end)

local _ = function(p4, p5)
	local ByText = p4.getByText(p5)
	
	return {
		left = ByText.AbsolutePosition.X,
		right = ByText.AbsolutePosition.X + ByText.AbsoluteSize.X
	}
end

DescribeFunction("title inset compensation", function()
	-- upvalues: Widths (copy), Scales (copy), ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy), config (copy), TokenScaleAtPreferenceModule (copy)
	for _, Composition in { "discovery", "detail", "none" } do
		for _, width in Widths do
			for _, scale in Scales do
				ItFunction(`puts the title on the Body's left content edge and the trailing edge Size_100 past its right ({Composition}, {width} wide, scale {scale})`, function()
					-- upvalues: width (copy), scale (copy), Composition (copy), mount (upval), Callback1 (upval), ExpectFunction (upval), config (upval), TokenScaleAtPreferenceModule (upval)
					local config1 = {
						hasRail = true,
						width = width,
						scale = scale,
						composition = Composition
					}
					local MountResult = mount(config1)
					Callback1(function()
						-- upvalues: MountResult (copy), Composition (upval), ExpectFunction (upval), config1 (copy), config (upval), TokenScaleAtPreferenceModule (upval), scale (upval)
						local PageCanvasByTestId = MountResult.getByTestId("PageCanvas")
						local config2 = {
							left = PageCanvasByTestId.AbsolutePosition.X,
							right = PageCanvasByTestId.AbsolutePosition.X + PageCanvasByTestId.AbsoluteSize.X
						}
						local PageCanvasPadding = MountResult.queryByTestId("PageCanvas--padding")
						
						if PageCanvasPadding then
							config2.left += PageCanvasPadding.PaddingLeft.Offset
							config2.right -= PageCanvasPadding.PaddingRight.Offset
						end
						local FoundationHeaderBarByTestId = MountResult.getByTestId("--foundation-header-bar")
						local config3 = {
							left = FoundationHeaderBarByTestId.AbsolutePosition.X,
							right = FoundationHeaderBarByTestId.AbsolutePosition.X + FoundationHeaderBarByTestId.AbsoluteSize.X
						}
						local PageByText = MountResult.getByText("Page")
						local config4 = {
							left = PageByText.AbsolutePosition.X,
							right = PageByText.AbsolutePosition.X + PageByText.AbsoluteSize.X
						}
						local LeftDelta = config4.left - config3.left
						local LeftDelta1 = config4.left - config2.left
						local RightDelta = config2.right - (config3.right - LeftDelta)
						
						if Composition == "none" then
							ExpectFunction({
								at = `{config1.width} wide, scale {config1.scale}, {if config1.hasRail then "rail" else "bottom bar"}`,
								left = LeftDelta1,
								right = RightDelta,
								padding = LeftDelta > 0
							}).toEqual({
								padding = true,
								at = `{config1.width} wide, scale {config1.scale}, {if config1.hasRail then "rail" else "bottom bar"}`,
								left = LeftDelta,
								right = LeftDelta
							})
							
							return
						else
							ExpectFunction({
								at = `{config1.width} wide, scale {config1.scale}, {if config1.hasRail then "rail" else "bottom bar"}`,
								left = LeftDelta1,
								right = RightDelta
							}).toEqual({
								left = 0,
								at = `{config1.width} wide, scale {config1.scale}, {if config1.hasRail then "rail" else "bottom bar"}`,
								right = -config[TokenScaleAtPreferenceModule(scale)]
							})
						end
					end)
				end)
			end
		end
	end
end)
DescribeFunction("header background", function()
	-- upvalues: Widths (copy), ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy), drawnAbove (copy)
	for _, width in Widths do
		for _, HasRail in { true, false } do
			ItFunction(`is full bleed: opaque, the pane's width and above its page, with HeaderBar unpainted ({width} wide, {if HasRail then "rail" else "bottom bar"})`, function()
				-- upvalues: width (copy), HasRail (copy), mount (upval), Callback1 (upval), ExpectFunction (upval), drawnAbove (upval)
				local config = {
					scale = 1,
					composition = "detail",
					width = width,
					hasRail = HasRail
				}
				local MountResult = mount(config)
				local AppTopBarByTestId = MountResult.getByTestId("AppTopBar")
				local ContentPaneByTestId = MountResult.getByTestId("ContentPane")
				Callback1(function()
					-- upvalues: ExpectFunction (upval), config (copy), AppTopBarByTestId (copy), ContentPaneByTestId (copy), MountResult (copy)
					ExpectFunction({
						at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
						background = {
							left = AppTopBarByTestId.AbsolutePosition.X,
							right = AppTopBarByTestId.AbsolutePosition.X + AppTopBarByTestId.AbsoluteSize.X
						}
					}).toEqual({
						at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
						background = {
							left = ContentPaneByTestId.AbsolutePosition.X,
							right = ContentPaneByTestId.AbsolutePosition.X + ContentPaneByTestId.AbsoluteSize.X
						}
					})
					ExpectFunction(AppTopBarByTestId:GetStyled("BackgroundTransparency")).toBe(0)
					ExpectFunction(MountResult.getByTestId("--foundation-header-bar"):GetStyled("BackgroundTransparency")).toBe(1)
				end)
				ExpectFunction((drawnAbove(AppTopBarByTestId, (MountResult.getByTestId("PageCanvas"))))).toBe(true)
			end)
		end
	end
end)
DescribeFunction("trailing actions", function()
	-- upvalues: Scales (copy), ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy), config (copy), TokenScaleAtPreferenceModule (copy), v2 (ref)
	for _, scale in Scales do
		ItFunction(`sit Size_100 apart, in declared order (scale {scale})`, function()
			-- upvalues: mount (upval), scale (copy), Callback1 (upval), ExpectFunction (upval), config (upval), TokenScaleAtPreferenceModule (upval), v2 (upval)
			local MountResult = mount({
				width = 900,
				hasRail = true,
				composition = "discovery",
				scale = scale
			})
			Callback1(function()
				-- upvalues: MountResult (copy), ExpectFunction (upval), scale (upval), config (upval), TokenScaleAtPreferenceModule (upval), v2 (upval)
				local ActionSearchByTestId = MountResult.getByTestId("Action-search")
				local config1 = {
					left = ActionSearchByTestId.AbsolutePosition.X,
					right = ActionSearchByTestId.AbsolutePosition.X + ActionSearchByTestId.AbsoluteSize.X
				}
				local ActionShareByTestId = MountResult.getByTestId("Action-share")
				local config2 = {
					left = ActionShareByTestId.AbsolutePosition.X,
					right = ActionShareByTestId.AbsolutePosition.X + ActionShareByTestId.AbsoluteSize.X
				}
				ExpectFunction({ scale = scale, gap = config2.left - config1.right }).toEqual({
					scale = scale,
					gap = config[TokenScaleAtPreferenceModule(scale)]
				})
				ExpectFunction(config2.left - config1.right).toBe(v2.headerRow.trailingGap(false))
			end)
		end)
	end
	for _, Custom in { 1, 3 } do
		for _, scale1 in Scales do
			ItFunction(`count a run of {Custom} custom actions at its drawn width (scale {scale1})`, function()
				-- upvalues: mount (upval), scale1 (copy), Custom (copy), Callback1 (upval), ExpectFunction (upval), v2 (upval)
				local MountResult = mount({
					width = 1300,
					hasRail = true,
					composition = "discovery",
					scale = scale1,
					custom = Custom
				})
				Callback1(function()
					-- upvalues: MountResult (copy), ExpectFunction (upval), Custom (upval), v2 (upval)
					local FoundationHeaderBarActionsByTestId = MountResult.getByTestId("--foundation-header-bar--actions")
					ExpectFunction(#MountResult.queryAllByTestId(`--foundation-header-bar--actions--custom{Custom}`)).toBe(1)
					ExpectFunction(FoundationHeaderBarActionsByTestId.AbsoluteSize.X).toBe(v2.headerRow.iconRun(Custom, false))
				end)
			end)
		end
	end
end)
DescribeFunction("header row", function()
	-- upvalues: PlatformFlagsModule (copy), Scales (copy), ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy), v2 (ref)
	local FFlagFoundationHeaderBarSlotSizing = PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing
	
	for _, Width in { 400, 1300, 2560 } do
		for _, scale in Scales do
			ItFunction(`equals headerRow.row (slot sizing {FFlagFoundationHeaderBarSlotSizing}, {Width} wide, scale {scale})`, function()
				-- upvalues: mount (upval), Width (copy), scale (copy), Callback1 (upval), FFlagFoundationHeaderBarSlotSizing (copy), ExpectFunction (upval), v2 (upval)
				local MountResult = mount({
					hasRail = true,
					composition = "discovery",
					width = Width,
					scale = scale
				})
				Callback1(function()
					-- upvalues: MountResult (copy), FFlagFoundationHeaderBarSlotSizing (upval), ExpectFunction (upval), v2 (upval)
					local FoundationHeaderBarByTestId = MountResult.getByTestId("--foundation-header-bar")
					local Leading = FoundationHeaderBarByTestId:FindFirstChild("Leading")
					local config = {
						left = Leading.AbsolutePosition.X,
						right = Leading.AbsolutePosition.X + Leading.AbsoluteSize.X
					}
					local Content = FoundationHeaderBarByTestId:FindFirstChild("Content")
					local config1 = {
						left = Content.AbsolutePosition.X,
						right = Content.AbsolutePosition.X + Content.AbsoluteSize.X
					}
					local Trailing = FoundationHeaderBarByTestId:FindFirstChild("Trailing")
					local config2 = {
						left = Trailing.AbsolutePosition.X,
						right = Trailing.AbsolutePosition.X + Trailing.AbsoluteSize.X
					}
					local RightDelta = if FFlagFoundationHeaderBarSlotSizing then config.right - config.left else config.right - config.left + (config1.right - config1.left) + (config2.right - config2.left)
					
					if FFlagFoundationHeaderBarSlotSizing then
						ExpectFunction({ config1, config2 }).toEqual({ config, config })
					end
					ExpectFunction(RightDelta).toBe(v2.headerRow.row(FoundationHeaderBarByTestId.AbsoluteSize.X, false))
				end)
			end)
		end
	end
end)
DescribeFunction("narrow widths", function()
	-- upvalues: ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy)
	for _, HasRail in { true, false } do
		for _, Width in {
			1280,
			800,
			600,
			400,
			320
		} do
			ItFunction(`keeps the trailing actions in their slot, right of the title and on screen ({Width} wide, {if HasRail then "rail" else "bottom bar"})`, function()
				-- upvalues: Width (copy), HasRail (copy), mount (upval), Callback1 (upval), ExpectFunction (upval)
				local config = {
					scale = 1,
					composition = "discovery",
					width = Width,
					hasRail = HasRail
				}
				local MountResult = mount(config)
				Callback1(function()
					-- upvalues: MountResult (copy), ExpectFunction (upval), config (copy)
					local FoundationHeaderBarTrailingByTestId = MountResult.getByTestId("--foundation-header-bar--trailing")
					local config1 = {
						left = FoundationHeaderBarTrailingByTestId.AbsolutePosition.X,
						right = FoundationHeaderBarTrailingByTestId.AbsolutePosition.X + FoundationHeaderBarTrailingByTestId.AbsoluteSize.X
					}
					local ActionSearchByTestId = MountResult.getByTestId("Action-search")
					local config2 = {
						left = ActionSearchByTestId.AbsolutePosition.X,
						right = ActionSearchByTestId.AbsolutePosition.X + ActionSearchByTestId.AbsoluteSize.X
					}
					local ActionShareByTestId = MountResult.getByTestId("Action-share")
					local config3 = {
						left = ActionShareByTestId.AbsolutePosition.X,
						right = ActionShareByTestId.AbsolutePosition.X + ActionShareByTestId.AbsoluteSize.X
					}
					local AppTopBarByTestId = MountResult.getByTestId("AppTopBar")
					local PageByText = MountResult.getByText("Page")
					ExpectFunction({
						at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
						inSlot = config1.left <= config2.left and config3.right <= config1.right,
						afterTitle = ({
							left = PageByText.AbsolutePosition.X,
							right = PageByText.AbsolutePosition.X + PageByText.AbsoluteSize.X
						}).right <= config2.left,
						onScreen = config3.right <= ({
							left = AppTopBarByTestId.AbsolutePosition.X,
							right = AppTopBarByTestId.AbsolutePosition.X + AppTopBarByTestId.AbsoluteSize.X
						}).right
					}).toEqual({
						inSlot = true,
						afterTitle = true,
						onScreen = true,
						at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`
					})
				end)
			end)
		end
	end
end)
DescribeFunction("HeaderBar height drift", function()
	-- upvalues: Scales (copy), ItFunction (copy), SetTestPreferredTextSizeModule (copy), List (copy), mount (copy), TokenScaleAtPreferenceModule (copy), ExpectFunction (copy), Callback1 (copy)
	local config = { [400] = 56, [900] = 64, [1600] = 72 }
	
	for _, Width in { 400, 900, 1600 } do
		for _, value in {
			Enum.PreferredTextSize.Medium,
			Enum.PreferredTextSize.Largest
		} do
			for _, scale in Scales do
				ItFunction(`settles at the chrome's reserved headerBarHeight at {Width} wide, scale {scale}, {value.Name} text`, function()
					-- upvalues: SetTestPreferredTextSizeModule (upval), value (copy), List (upval), mount (upval), Width (copy), scale (copy), config (copy), TokenScaleAtPreferenceModule (upval), ExpectFunction (upval), Callback1 (upval)
					table.insert(List, (SetTestPreferredTextSizeModule(value)))
					local MountResult = mount({
						hasRail = true,
						composition = "discovery",
						width = Width,
						scale = scale
					})
					local ScaledEntry = config[Width] * TokenScaleAtPreferenceModule(scale)
					ExpectFunction(MountResult.getByTestId("AppTopBar").AbsoluteSize.Y).toBe(ScaledEntry)
					Callback1(function()
						-- upvalues: MountResult (copy), ExpectFunction (upval), scale (upval), ScaledEntry (copy)
						ExpectFunction({
							scale = scale,
							height = MountResult.getByTestId("--foundation-header-bar").AbsoluteSize.Y
						}).toEqual({ scale = scale, height = ScaledEntry })
					end)
				end)
			end
		end
	end
end)
DescribeFunction("header secondary slot", function()
	-- upvalues: Widths (copy), Scales (copy), ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	for _, Composition in { "discovery", "detail" } do
		for _, HasRail in { true, false } do
			local WithTheRail: string = if HasRail then "with the rail" else "with the bottom bar"
			for _, width in Widths do
				for _, scale in Scales do
					ItFunction(`puts the first tab on the title's and the Body's left content edge ({Composition}, {WithTheRail}, {width} wide, scale {scale})`, function()
						-- upvalues: width (copy), scale (copy), HasRail (copy), Composition (copy), mount (upval), Callback1 (upval), ExpectFunction (upval)
						local config = {
							width = width,
							scale = scale,
							hasRail = HasRail,
							composition = Composition
						}
						local MountResult = mount(config, true)
						Callback1(function()
							-- upvalues: MountResult (copy), ExpectFunction (upval), config (copy)
							local PageCanvasByTestId = MountResult.getByTestId("PageCanvas")
							local config1 = {
								left = PageCanvasByTestId.AbsolutePosition.X,
								right = PageCanvasByTestId.AbsolutePosition.X + PageCanvasByTestId.AbsoluteSize.X
							}
							local PageCanvasPadding = MountResult.queryByTestId("PageCanvas--padding")
							
							if PageCanvasPadding then
								config1.left += PageCanvasPadding.PaddingLeft.Offset
								config1.right -= PageCanvasPadding.PaddingRight.Offset
							end
							local PageByText = MountResult.getByText("Page")
							local config2 = {
								left = PageByText.AbsolutePosition.X,
								right = PageByText.AbsolutePosition.X + PageByText.AbsoluteSize.X
							}
							local TabsItemShelfByTestId = MountResult.getByTestId("--tabs--item-Shelf")
							ExpectFunction({
								at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
								tab = ({
									left = TabsItemShelfByTestId.AbsolutePosition.X,
									right = TabsItemShelfByTestId.AbsolutePosition.X + TabsItemShelfByTestId.AbsoluteSize.X
								}).left,
								title = config2.left
							}).toEqual({
								at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
								tab = config1.left,
								title = config1.left
							})
						end)
					end)
				end
			end
		end
	end
	for _, HasRail1 in { true, false } do
		for _, width1 in Widths do
			for _, scale1 in Scales do
				ItFunction(`keeps the slot the pane's full width and Tabs' own border within the inset row, no extra divider ({width1} wide, scale {scale1}, {if HasRail1 then "rail" else "bottom bar"})`, function()
					-- upvalues: width1 (copy), scale1 (copy), HasRail1 (copy), mount (upval), Callback1 (upval), ExpectFunction (upval)
					local config = {
						composition = "detail",
						width = width1,
						scale = scale1,
						hasRail = HasRail1
					}
					local MountResult = mount(config, true)
					Callback1(function()
						-- upvalues: MountResult (copy), ExpectFunction (upval), config (copy)
						local ContentPaneByTestId = MountResult.getByTestId("ContentPane")
						local Slot = {
							left = ContentPaneByTestId.AbsolutePosition.X,
							right = ContentPaneByTestId.AbsolutePosition.X + ContentPaneByTestId.AbsoluteSize.X
						}
						local HeaderSubtabsSlotByTestId = MountResult.getByTestId("HeaderSubtabsSlot")
						local TabsBorderByTestId = MountResult.getByTestId("--tabs--border")
						local config1 = {
							left = TabsBorderByTestId.AbsolutePosition.X,
							right = TabsBorderByTestId.AbsolutePosition.X + TabsBorderByTestId.AbsoluteSize.X
						}
						local TabsContainerByTestId = MountResult.getByTestId("--tabs-container")
						local config2 = {
							left = TabsContainerByTestId.AbsolutePosition.X,
							right = TabsContainerByTestId.AbsolutePosition.X + TabsContainerByTestId.AbsoluteSize.X
						}
						ExpectFunction(MountResult.queryByTestId("HeaderSubtabsSlot--divider")).toBeNil()
						ExpectFunction({
							at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
							slot = {
								left = HeaderSubtabsSlotByTestId.AbsolutePosition.X,
								right = HeaderSubtabsSlotByTestId.AbsolutePosition.X + HeaderSubtabsSlotByTestId.AbsoluteSize.X
							}
						}).toEqual({
							at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
							slot = Slot
						})
						ExpectFunction(HeaderSubtabsSlotByTestId.AbsoluteSize.Y).toBe(48)
						ExpectFunction({
							at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
							within = config2.left <= config1.left and config1.right <= config2.right
						}).toEqual({
							within = true,
							at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`
						})
					end)
				end)
			end
		end
	end
	local function margin(Width): number
		-- upvalues: mount (upval), Callback1 (upval), ReactTestingLibraryModule (upval)
		local MountResult = mount({
			scale = 1,
			hasRail = true,
			composition = "discovery",
			width = Width
		}, true)
		local LeftDelta = 0
		Callback1(function()
			-- upvalues: LeftDelta (ref), MountResult (copy)
			local PageCanvasByTestId = MountResult.getByTestId("PageCanvas")
			local config = {
				left = PageCanvasByTestId.AbsolutePosition.X,
				right = PageCanvasByTestId.AbsolutePosition.X + PageCanvasByTestId.AbsoluteSize.X
			}
			local PageCanvasPadding = MountResult.queryByTestId("PageCanvas--padding")
			
			if PageCanvasPadding then
				config.left += PageCanvasPadding.PaddingLeft.Offset
				config.right -= PageCanvasPadding.PaddingRight.Offset
			end
			local ContentPaneByTestId = MountResult.getByTestId("ContentPane")
			LeftDelta = config.left - ({
				left = ContentPaneByTestId.AbsolutePosition.X,
				right = ContentPaneByTestId.AbsolutePosition.X + ContentPaneByTestId.AbsoluteSize.X
			}).left
		end)
		ReactTestingLibraryModule.cleanup()
		
		return LeftDelta
	end
	
	for _, value in { { extra = 0, fill = true }, { extra = 2, fill = false } } do
		ItFunction(`picks Fill when the inset row is 600 wide and Fit a pane 2 px wider ({if value.fill then "Fill" else "Fit"})`, function()
			-- upvalues: margin (copy), value (copy), mount (upval), Callback1 (upval), ExpectFunction (upval)
			local MarginResult: number = margin(800)
			local config = {
				scale = 1,
				hasRail = true,
				composition = "discovery",
				width = MarginResult * 2 + 600 + 72 + value.extra
			}
			local MountResult = mount(config, true)
			Callback1(function()
				-- upvalues: MountResult (copy), ExpectFunction (upval), config (copy), MarginResult (copy), value (upval)
				local ContentPaneByTestId = MountResult.getByTestId("ContentPane")
				local config1 = {
					left = ContentPaneByTestId.AbsolutePosition.X,
					right = ContentPaneByTestId.AbsolutePosition.X + ContentPaneByTestId.AbsoluteSize.X
				}
				local TabsContainerByTestId = MountResult.getByTestId("--tabs-container")
				local TabsListByTestId = MountResult.getByTestId("--tabs--list")
				local config2 = {
					left = TabsContainerByTestId.AbsolutePosition.X,
					right = TabsContainerByTestId.AbsolutePosition.X + TabsContainerByTestId.AbsoluteSize.X
				}
				ExpectFunction({
					at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
					pane = config1.right - config1.left,
					row = config2.right - config2.left
				}).toEqual({
					at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
					pane = MarginResult * 2 + 600 + value.extra,
					row = 600 + value.extra
				})
				ExpectFunction({
					at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
					fills = TabsListByTestId.AbsoluteSize.X == TabsContainerByTestId.AbsoluteSize.X
				}).toEqual({
					at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
					fills = value.fill
				})
			end)
		end)
	end
end)
DescribeFunction("title-only leading bar", function()
	-- upvalues: Widths (copy), ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy)
	for _, width in Widths do
		ItFunction(`keeps the title at the Body's left edge, uncut ({width} wide)`, function()
			-- upvalues: width (copy), mount (upval), Callback1 (upval), ExpectFunction (upval)
			local config = {
				scale = 1,
				hasRail = true,
				composition = "discovery",
				bare = true,
				width = width
			}
			local MountResult = mount(config)
			Callback1(function()
				-- upvalues: MountResult (copy), ExpectFunction (upval), config (copy)
				local PageCanvasByTestId = MountResult.getByTestId("PageCanvas")
				local config1 = {
					left = PageCanvasByTestId.AbsolutePosition.X,
					right = PageCanvasByTestId.AbsolutePosition.X + PageCanvasByTestId.AbsoluteSize.X
				}
				local PageCanvasPadding = MountResult.queryByTestId("PageCanvas--padding")
				
				if PageCanvasPadding then
					config1.left += PageCanvasPadding.PaddingLeft.Offset
					config1.right -= PageCanvasPadding.PaddingRight.Offset
				end
				local FoundationHeaderBarByTestId = MountResult.getByTestId("--foundation-header-bar")
				local config2 = {
					left = FoundationHeaderBarByTestId.AbsolutePosition.X,
					right = FoundationHeaderBarByTestId.AbsolutePosition.X + FoundationHeaderBarByTestId.AbsoluteSize.X
				}
				local PageByText = MountResult.getByText("Page")
				local config3 = {
					left = PageByText.AbsolutePosition.X,
					right = PageByText.AbsolutePosition.X + PageByText.AbsoluteSize.X
				}
				ExpectFunction({
					at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
					left = config3.left - config1.left,
					inside = config3.right <= config2.right,
					uncut = PageByText.TextBounds.X <= config3.right - config3.left
				}).toEqual({
					left = 0,
					inside = true,
					uncut = true,
					at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`
				})
			end)
		end)
	end
end)
DescribeFunction("wide title at 360, portrait, Largest text", function()
	-- upvalues: Scales (copy), ItFunction (copy), SetTestPreferredTextSizeModule (copy), List (copy), mount (copy), Callback1 (copy), ExpectFunction (copy)
	for _, Alignment in { "leading", "center" } do
		for _, value in { false, true } do
			for _, scale in Scales do
				ItFunction(`truncates the {Alignment} title {if value then "after the close action" else "alone"} to one line before the first action (scale {scale})`, function()
					-- upvalues: SetTestPreferredTextSizeModule (upval), List (upval), scale (copy), Alignment (copy), value (copy), mount (upval), Callback1 (upval), ExpectFunction (upval)
					table.insert(List, (SetTestPreferredTextSizeModule(Enum.PreferredTextSize.Largest)))
					local config = {
						width = 360,
						hasRail = false,
						composition = "discovery",
						title = "A very long page title that is wider than the Leading room",
						scale = scale,
						alignment = Alignment,
						leadingAction = if value then "close" else nil
					}
					local MountResult = mount(config)
					Callback1(function()
						-- upvalues: MountResult (copy), ExpectFunction (upval), config (copy)
						local AVeryLongPageTitleThatIsWiderThanTheLeadingRoomByText = MountResult.getByText("A very long page title that is wider than the Leading room")
						local config1 = {
							left = AVeryLongPageTitleThatIsWiderThanTheLeadingRoomByText.AbsolutePosition.X,
							right = AVeryLongPageTitleThatIsWiderThanTheLeadingRoomByText.AbsolutePosition.X + AVeryLongPageTitleThatIsWiderThanTheLeadingRoomByText.AbsoluteSize.X
						}
						local ActionSearchByTestId = MountResult.getByTestId("Action-search")
						local config2 = {
							left = ActionSearchByTestId.AbsolutePosition.X,
							right = ActionSearchByTestId.AbsolutePosition.X + ActionSearchByTestId.AbsoluteSize.X
						}
						local ActionShareByTestId = MountResult.getByTestId("Action-share")
						local config3 = {
							left = ActionShareByTestId.AbsolutePosition.X,
							right = ActionShareByTestId.AbsolutePosition.X + ActionShareByTestId.AbsoluteSize.X
						}
						ExpectFunction({
							at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
							endsBeforeAction = config1.right <= config2.left,
							inside = config1.left >= 0,
							actionsInside = config2.left >= 0 and config3.right <= config.width,
							truncated = AVeryLongPageTitleThatIsWiderThanTheLeadingRoomByText.TextTruncate == Enum.TextTruncate.AtEnd,
							oneLine = AVeryLongPageTitleThatIsWiderThanTheLeadingRoomByText.TextWrapped == false
						}).toEqual({
							endsBeforeAction = true,
							inside = true,
							actionsInside = true,
							truncated = true,
							oneLine = true,
							at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`
						})
					end)
				end)
			end
		end
	end
end)
DescribeFunction("fitting centred title", function()
	-- upvalues: ItFunction (copy), List (copy), SetTestPreferredTextSizeModule (copy), mount (copy), Callback1 (copy), ExpectFunction (copy)
	for _, Width in { 360, 500, 1200 } do
		for _, value in {
			Enum.PreferredTextSize.Medium,
			Enum.PreferredTextSize.Largest
		} do
			ItFunction(`stays centred on the bar ({Width} wide, {value.Name} text)`, function()
				-- upvalues: List (upval), SetTestPreferredTextSizeModule (upval), value (copy), Width (copy), mount (upval), Callback1 (upval), ExpectFunction (upval)
				table.insert(List, SetTestPreferredTextSizeModule(value))
				local Games = mount({
					scale = 1,
					hasRail = false,
					composition = "discovery",
					title = "Games",
					alignment = "center",
					leadingAction = "close",
					width = Width
				})
				Callback1(function()
					-- upvalues: Games (copy), ExpectFunction (upval)
					local GamesByText = Games.getByText("Games")
					local FoundationHeaderBarByTestId = Games.getByTestId("--foundation-header-bar")
					local config = {
						left = FoundationHeaderBarByTestId.AbsolutePosition.X,
						right = FoundationHeaderBarByTestId.AbsolutePosition.X + FoundationHeaderBarByTestId.AbsoluteSize.X
					}
					local config1 = {
						left = GamesByText.AbsolutePosition.X,
						right = GamesByText.AbsolutePosition.X + GamesByText.AbsoluteSize.X
					}
					ExpectFunction(config1.left < config1.right).toBe(true)
					ExpectFunction(math.abs((config1.left + config1.right) / 2 - (config.left + config.right) / 2) <= 0.5).toBe(true)
				end)
			end)
		end
	end
end)
DescribeFunction("centred title beside real-sized actions", function()
	-- upvalues: ItFunction (copy), List (copy), SetTestPreferredTextSizeModule (copy), mount (copy), Callback1 (copy), v2 (ref), ExpectFunction (copy)
	for _, Width in { 360, 450, 540 } do
		for _, value in {
			Enum.PreferredTextSize.Medium,
			Enum.PreferredTextSize.Largest
		} do
			ItFunction(`stays inside the room the bar leaves it ({Width} wide, {value.Name} text)`, function()
				-- upvalues: List (upval), SetTestPreferredTextSizeModule (upval), value (copy), Width (copy), mount (upval), Callback1 (upval), v2 (upval), ExpectFunction (upval)
				table.insert(List, SetTestPreferredTextSizeModule(value))
				local config = {
					scale = 1,
					hasRail = false,
					composition = "discovery",
					title = "Creation Center",
					alignment = "center",
					custom = 3,
					width = Width
				}
				local MountResult = mount(config)
				local Config = nil
				Callback1(function()
					-- upvalues: v2 (upval), MountResult (copy), config (copy), ExpectFunction (upval), Config (ref)
					local v3 = v2
					local ByText = MountResult.getByText(config.title)
					local FoundationHeaderBarByTestId = MountResult.getByTestId("--foundation-header-bar")
					local config1 = {
						left = ByText.AbsolutePosition.X,
						right = ByText.AbsolutePosition.X + ByText.AbsoluteSize.X
					}
					local ActionSearchByTestId = MountResult.getByTestId("Action-search")
					local config2 = {
						left = ActionSearchByTestId.AbsolutePosition.X,
						right = ActionSearchByTestId.AbsolutePosition.X + ActionSearchByTestId.AbsoluteSize.X
					}
					ExpectFunction(FoundationHeaderBarByTestId.AbsoluteSize.X > 0 and config2.left < config2.right).toBe(true)
					local Largest = math.max(0, v3.headerRow.row(FoundationHeaderBarByTestId.AbsoluteSize.X, false) - 2 * (2 * v3.headerRow.iconButton(false) + v3.headerRow.iconRun(3, false) + 2 * v3.headerRow.trailingGap(false)))
					ExpectFunction(Largest == 0 or ByText.AbsoluteSize.X > 0).toBe(true)
					Config = {
						at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`,
						endsBeforeAction = config1.right <= config2.left,
						withinRoom = ByText.AbsoluteSize.X <= Largest,
						oneLine = ByText.TextWrapped == false,
						truncated = ByText.TextTruncate == Enum.TextTruncate.AtEnd
					}
				end)
				ExpectFunction(Config).toEqual({
					endsBeforeAction = true,
					withinRoom = true,
					oneLine = true,
					truncated = true,
					at = `{config.width} wide, scale {config.scale}, {if config.hasRail then "rail" else "bottom bar"}`
				})
			end)
		end
	end
end)