local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
Jest.mock(Parent.AppShell.reportShellError, function()
	-- upvalues: List (copy)
	return function(p1)
		-- upvalues: List (upval)
		table.insert(List, p1)
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return false
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local ChromeExperimentsStateStoreModule = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore)
local DeriveNavBarModule = require(script.Parent.deriveNavBar)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateBumperNavigationModule = require(Parent.AppShell.createBumperNavigation)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellHealthTelemetryModule = require(Parent.AppShell.Generated.ShellHealthTelemetry)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local SignalsModule = require(Parent.Signals)
local List1 = {}
AfterEachFunction(function()
	-- upvalues: List1 (copy)
	for _, value in List1 do
		value()
	end
	table.clear(List1)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local TestMetricsModuleResult = TestMetricsModule()
local Policy = {
	isScrollAwayEnabled = function(): boolean
		return true
	end
}

local function setup(p1, SafeArea, p2, p3, Policy, AppArea, Callback1: (any) -> (), ShouldOpenPagesInWindows)
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), CreateAppShellModule (copy), SignalsModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), CreateAppChromeModule (copy), TestMetricsModuleResult (copy), CreateVisibleTabsModule (copy), List1 (copy)
	local ShellTestStructureModuleResult = ShellTestStructureModule(p2 or {
		bar = {
			{ route = "Home", labelKey = "Nav.Home", icon = "home" },
			{ route = "Chat", labelKey = "Nav.Chat" }
		},
		pageOptions = {
			Home = {
				header = {
					titleKey = "Home.Title",
					titleWidget = "brand",
					actions = {
						{ id = "search" },
						{ id = "share", icon = "icons/share" },
						{ id = "notifications" }
					}
				},
				chrome = { shouldScrollAway = true }
			},
			Chat = { header = { titleKey = "Chat.Title" } }
		},
		pages = {
			AppLayoutsModule.page("GameDetails", { header = { leadingAction = "back" } }),
			AppLayoutsModule.page("Prompt", {
				presentation = "overlay",
				header = { leadingAction = "back" }
			}),
			AppLayoutsModule.page("Fullscreen", { chrome = { hasHeaderBar = false, navBar = "hidden" } }),
			AppLayoutsModule.page("Detail", {
				header = { titleKey = "Detail.Title" },
				layout = { composition = "detail" }
			}),
			AppLayoutsModule.page("Bare", {
				header = { titleKey = "Bare.Title" },
				layout = { composition = "none" }
			}),
			AppLayoutsModule.page("NoComposition", { header = { titleKey = "Bare.Title" }, layout = {} }),
			AppLayoutsModule.page("Usual", { chrome = { navBar = "policy" } }),
			AppLayoutsModule.page("Rotating", {
				chrome = {
					navBar = function(p4): string
						return if p4.isPortrait then "hidden" else "visible"
					end
				}
			})
		},
		transients = {
			AppLayoutsModule.transient("Gate", {
				isDismissible = false,
				dialog = {},
				chrome = { navBar = "hidden" }
			})
		}
	})
	local CallbackResult, CallbackResult2 = Callback({
		viewport = Vector2.new(390, 844),
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	})
	
	if Callback1 then
		Callback1(CallbackResult2)
	end
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		policy = Policy,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	CallbackResult.navigation = AppShellModule.navigation
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(true)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local Copy = table.clone(p1 or { hasNavBar = true })
	Copy.contributions = Copy.contributions or { headerBelowRow = { getHeight = Signal1 } }
	local AppChromeModule = CreateAppChromeModule({
		metrics = p3 or TestMetricsModuleResult,
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(p4, p5)
			-- upvalues: Signal (copy)
			return p4.route ~= "Chat" or Signal(p5)
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = ChromeLayoutStoreModule,
		chromeLayoutOf = function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			return ChromeLayoutStoreModule
		end,
		entryWidthOf = function()
			return function(): number
				return 0
			end
		end,
		definition = Copy,
		policy = Policy,
		headerWidgetsOf = function()
			return {
				formsOf = function(p4)
					return if p4 == "search" then {
						{ name = "inline", slot = "center", min = 0, max = 400 },
						{ name = "icon", slot = "trailing", min = 40, rank = 10 }
					} else nil
				end,
				titleWidgetWidth = function(): number
					return 0
				end
			}
		end,
		safeArea = SafeArea,
		appArea = AppArea
	})
	table.insert(List1, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	
	return {
		host = CallbackResult,
		display = CallbackResult2,
		shell = AppShellModule,
		chrome = AppChromeModule,
		layout = ChromeLayoutStoreModule,
		input = FakeInputStoreModule,
		setBanner = function(p4)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p4)
		end,
		setChatVisible = function(p4)
			-- upvalues: Signal2 (copy)
			Signal2(p4)
		end
	}
end

DescribeFunction("top bar", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), SignalsModule (copy), AppLayoutsModule (copy), CreateRootLayoutModule (copy)
	ItFunction("gives an action's availability the input store's TV-remote state", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ hasNavBar = true }, nil, {
			bar = { "Home" },
			pageOptions = {
				Home = {
					header = { titleKey = "Home.Title", actions = { { id = "share" } } }
				}
			}
		}, nil, {
			isActionAvailable = function(p1, p2, p3)
				return p1 == "share" and (p2.preferredInput(p3) ~= "Directional" or p2.isTvRemote(p3))
			end
		}, nil, function(p1)
			p1.setViewportSize(Vector2.new(1200, 720), Enum.ScreenOrientation.LandscapeLeft)
		end)
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		
		local function _()
			-- upvalues: SetupResult (copy), ActiveHeaderKeyResult (copy)
			return SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false).actions
		end
		
		ExpectFunction(table.find(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false).actions, "share")).never.toBeNil()
		SetupResult.input.setPreferredInput("Directional")
		ExpectFunction(table.find(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false).actions, "share")).toBeNil()
		SetupResult.input.setIsTvRemote(true)
		ExpectFunction(table.find(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false).actions, "share")).never.toBeNil()
		SetupResult.input.setIsTvRemote(false)
		ExpectFunction(table.find(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false).actions, "share")).toBeNil()
	end)
	ItFunction("lists a header key's declared app actions before the policy, memoized per header key", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ hasNavBar = true }, nil, nil, nil, {
			isActionAvailable = function(p1): boolean
				return p1 ~= "notifications"
			end
		})
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		local DeclaredActionsOfResult = SetupResult.chrome.declaredActionsOf(ActiveHeaderKeyResult)
		ExpectFunction(DeclaredActionsOfResult(false)).toEqual(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false).declaredActions)
		ExpectFunction(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false).actions).never.toContain("notifications")
		ExpectFunction(DeclaredActionsOfResult(false)).toContain("notifications")
		ExpectFunction(SetupResult.chrome.declaredActionsOf(ActiveHeaderKeyResult)).toBe(DeclaredActionsOfResult)
	end)
	ItFunction("a key's first declared-actions read adds no computed, signal or effect", function()
		-- upvalues: setup (upval), SignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup({ hasNavBar = true })
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false)
		local t = {}
		local config = { createComputed = 0, createSignal = 0, createEffect = 0 }
		
		for i in config do
			t[i] = SignalsModule[i]
			
			SignalsModule[i] = function(...)
				-- upvalues: config (copy), i (copy), t (copy)
				config[i] += 1
				
				return t[i](...)
			end
		end
		local Success, Result = pcall(function()
			-- upvalues: SetupResult (copy), ActiveHeaderKeyResult (copy)
			SetupResult.chrome.declaredActionsOf(ActiveHeaderKeyResult)(false)
		end)
		
		for i1, value in t do
			SignalsModule[i1] = value
		end
		assert(Success, (tostring(Result)))
		ExpectFunction(config).toEqual({ createComputed = 0, createSignal = 0, createEffect = 0 })
	end)
	ItFunction("resolves title, back and the actions the host can show", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ hasNavBar = true }, nil, nil, nil, {
			isActionAvailable = function(p1): boolean
				return p1 ~= "notifications"
			end
		})
		local v1 = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v1.visible).toBe(true)
		ExpectFunction(v1.titleKey).toBe("Home.Title")
		ExpectFunction(v1.titleWidget).toBe("brand")
		ExpectFunction(v1.leadingAction).toBe("none")
		ExpectFunction(v1.titleAlignment).toBe("leading")
		ExpectFunction(v1.actions).toEqual({ "search" })
		SetupResult.host.navigation.navigate("GameDetails")
		local v2 = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v2.titleKey).toBe("Home.Title")
		ExpectFunction(v2.titleWidget).toBeNil()
		ExpectFunction(v2.leadingAction).toBe("back")
		ExpectFunction(v2.titleAlignment).toBe("center")
		ExpectFunction(v2.actions).toEqual({})
	end)
	ItFunction("draws a custom action once its ViewModel binds it", function()
		-- upvalues: SignalsModule (upval), setup (upval), AppLayoutsModule (upval), CreateRootLayoutModule (upval), ExpectFunction (upval)
		local Count = 0
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local Chats, Chats2 = SignalsModule.createSignal("Chats")
		local Header = nil
		local SetupResult = setup(nil, nil, {
			bar = { "Home" },
			pageOptions = { Home = { header = { titleKey = "Home.Title" } } },
			pages = {
				AppLayoutsModule.page("Compose", {
					header = {
						titleKey = "Compose.Title",
						actions = {
							{ id = "search" },
							{ id = "createChat", icon = "PencilSquare" },
							{ id = "notifications" }
						}
					}
				}, nil, nil, function(_, p1)
					-- upvalues: Header (ref), Count (ref), Signal (copy), Chats (copy)
					Header = p1.header
					
					return {
						headerActions = {
							createChat = {
								onActivated = function()
									-- upvalues: Count (upval)
									Count += 1
								end,
								isVisible = Signal
							}
						},
						headerTitle = Chats
					}
				end)
			}
		})
		local RootLayoutModule = CreateRootLayoutModule({
			shell = SetupResult.shell,
			display = SetupResult.display,
			chromeLayout = SetupResult.layout,
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		SetupResult.shell.commands.navigate("Compose")
		local v1 = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v1.titleText).toBe("Chats")
		ExpectFunction(v1.actions).toEqual({ "search", "notifications" })
		ExpectFunction(#v1.trailing).toBe(3)
		ExpectFunction(v1.trailing[1].id).toBe("search")
		local TrailingEntry = v1.trailing[2]
		ExpectFunction(TrailingEntry.kind).toBe("custom")
		ExpectFunction(TrailingEntry.id).toBe("createChat")
		ExpectFunction(TrailingEntry.icon).toBe("PencilSquare")
		TrailingEntry.onActivated()
		ExpectFunction(Count).toBe(1)
		ExpectFunction(v1.trailing[3].id).toBe("notifications")
		Chats2("Messages")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).titleText).toBe("Messages")
		Signal2(false)
		ExpectFunction(#SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).trailing).toBe(2)
		Signal2(true)
		local Header1 = Header
		Header1.addAction({
			id = "extra",
			icon = "Plus",
			onActivated = function() end
		}, { before = "search" })
		Header1.removeAction("notifications")
		local Trailing = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).trailing
		ExpectFunction(#Trailing).toBe(3)
		ExpectFunction(Trailing[1].id).toBe("extra")
		ExpectFunction(Trailing[2].id).toBe("search")
		ExpectFunction(Trailing[3].id).toBe("createChat")
		RootLayoutModule.destroy()
	end)
	ItFunction("falls back to the route's title when headerTitle returns nil", function()
		-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, {
			bar = { "Home" },
			pageOptions = { Home = { header = { titleKey = "Home.Title" } } },
			pages = {
				AppLayoutsModule.page("Compose", { header = { titleKey = "Compose.Title" } }, nil, nil, function()
					return {
						headerActions = nil,
						headerTitle = function()
							return nil
						end
					}
				end)
			}
		})
		SetupResult.shell.commands.navigate("Compose")
		local v1 = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v1.titleText).toBe(nil)
		ExpectFunction(v1.titleKey).toBe("Compose.Title")
	end)
	ItFunction("hides back at the stack root even past an overlay", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.shell.commands.navigate("Prompt")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe("none")
		SetupResult.host.navigation.navigate("GameDetails")
		SetupResult.shell.commands.navigate("Prompt")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe("back")
	end)
	ItFunction("takes the route's layout composition, discovery by default", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).composition).toBe("discovery")
		SetupResult.host.navigation.navigate("Detail")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).composition).toBe("detail")
		SetupResult.host.navigation.navigate("Bare")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).composition).toBe("none")
		SetupResult.host.navigation.navigate("NoComposition")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).composition).toBe("discovery")
		SetupResult.host.navigation.navigate("Fullscreen")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).composition).toBe("discovery")
	end)
	ItFunction("draws no bar and reserves no top inset for a route that owns its header", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("Fullscreen")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).visible).toBe(false)
		ExpectFunction(SetupResult.layout.getHeight(false)).toBe(0)
	end)
end)
local config = {
	bar = { { route = "Feed", labelKey = "Nav.Feed" } },
	containers = {
		Feed = {
			initial = "ForYou",
			views = {
				{ route = "ForYou", labelKey = "Feed.ForYou" },
				{ route = "Charts", labelKey = "Feed.Charts" },
				{ route = "Clips", labelKey = "Feed.Clips" }
			}
		}
	},
	pageOptions = {
		Feed = {
			header = {
				titleKey = "Feed.Title",
				leadingAction = "close",
				actions = { { id = "search" } }
			}
		},
		ForYou = {
			header = {
				titleKey = "ForYou.Title",
				isSticky = true,
				actions = { { id = "notifications" } }
			},
			chrome = { shouldScrollAway = true }
		},
		Charts = {
			header = { titleKey = "Charts.Title" },
			layout = { composition = "detail" }
		},
		Clips = { header = {}, chrome = { hasHeaderBar = false } }
	},
	pages = {
		AppLayoutsModule.page("GameDetails", {
			header = { leadingAction = "back", actions = { { id = "share" } } }
		})
	}
}
DescribeFunction("header actions and the support pane", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("reads the mode in force: collapsed while nothing splits, so the user badge stays at Large", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, {
			bar = { "Home" },
			roles = { Home = { region = "content" } },
			pageOptions = {
				Home = {
					header = {
						titleKey = "Home.Title",
						actions = { { id = "userInfo" } }
					}
				}
			}
		}, nil, {
			isActionAvailable = function(p1, p2, p3): boolean
				return p1 ~= "userInfo" or p2.supportPaneMode(p3) == "collapsed"
			end
		}, nil, function(p1)
			p1.setViewportSize(Vector2.new(1200, 720))
		end)
		ExpectFunction(SetupResult.shell.basePanes(false).mode).toBe("single")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).actions).toEqual({ "userInfo" })
	end)
end)
DescribeFunction("a covered header bar and the support pane", function()
	-- upvalues: ItFunction (copy), setup (copy), AppLayoutsModule (copy), ExpectFunction (copy)
	ItFunction("keeps its items and is unchanged when a page that cannot split is pushed over it", function()
		-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, {
			defaultSupport = "Avatar",
			bar = { "Home" },
			roles = { Home = { region = "content" } },
			pageOptions = {
				Home = {
					header = {
						titleKey = "Home.Title",
						actions = { { id = "userInfo" } }
					}
				}
			},
			pages = {
				AppLayoutsModule.page("Plain", { header = { leadingAction = "back" } })
			}
		}, nil, {
			isActionAvailable = function(p1, p2, p3): boolean
				return p1 ~= "userInfo" or p2.supportPaneMode(p3) == "collapsed"
			end
		}, nil, function(p1)
			p1.setViewportSize(Vector2.new(1200, 720))
		end)
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		local v1 = SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false)
		ExpectFunction(SetupResult.shell.basePanes(false).mode).toBe("split")
		ExpectFunction(v1.actions).toEqual({})
		SetupResult.host.navigation.navigate("Plain")
		ExpectFunction(SetupResult.shell.basePanes(false).mode).toBe("single")
		ExpectFunction(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false)).toBe(v1)
		SetupResult.host.navigation.goBack()
		ExpectFunction(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false)).toBe(v1)
	end)
end)
DescribeFunction("a covered header bar without the support slot", function()
	-- upvalues: ItFunction (copy), setup (copy), AppLayoutsModule (copy), ExpectFunction (copy)
	ItFunction("is unchanged when a support route is pushed over it: the route opens as a page, not in the pane", function()
		-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, {
			bar = { "Home" },
			roles = {
				Home = { region = "content" },
				Fallback = { region = "support" }
			},
			pageOptions = {
				Home = {
					header = { titleKey = "Home.Title", actions = { { id = "share" } } }
				}
			},
			pages = {
				AppLayoutsModule.page("Fallback", { header = { leadingAction = "back" } })
			}
		}, nil, {
			getSplitPanePolicy = function()
				return {
					name = "noSupportSlot",
					isDefaultOpen = true,
					shouldAutoExpandOnSupportOpen = false,
					isSupportSlotEligible = false,
					isSupportPaneAlwaysExpanded = false
				}
			end,
			isActionAvailable = function(p1, p2, p3)
				return p1 ~= "share" or p2.canSplit(p3)
			end
		}, nil, function(p1)
			p1.setViewportSize(Vector2.new(1200, 720), Enum.ScreenOrientation.LandscapeLeft)
		end)
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		local v1 = SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false)
		ExpectFunction(#v1.actions).toBe(1)
		SetupResult.host.navigation.navigate("Fallback")
		ExpectFunction(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false)).toBe(v1)
	end)
end)
DescribeFunction("a covered header bar with default support and no support slot", function()
	-- upvalues: ItFunction (copy), setup (copy), AppLayoutsModule (copy), ExpectFunction (copy)
	ItFunction("keeps its mode and actions when a support route opens as a page over it", function()
		-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, {
			defaultSupport = "Avatar",
			bar = { "Home" },
			roles = {
				Home = { region = "content" },
				Avatar = { region = "support" },
				Fallback = { region = "support" }
			},
			pageOptions = {
				Home = {
					header = {
						titleKey = "Home.Title",
						actions = { { id = "userInfo" } }
					}
				}
			},
			pages = {
				AppLayoutsModule.page("Fallback", { header = { leadingAction = "back" } })
			}
		}, nil, {
			getSplitPanePolicy = function()
				return {
					name = "noSupportSlot",
					isDefaultOpen = true,
					shouldAutoExpandOnSupportOpen = false,
					isSupportSlotEligible = false,
					isSupportPaneAlwaysExpanded = false
				}
			end,
			isActionAvailable = function(p1, p2, p3): boolean
				return p1 ~= "userInfo" or p2.supportPaneMode(p3) == "collapsed"
			end
		}, nil, function(p1)
			p1.setViewportSize(Vector2.new(1200, 720), Enum.ScreenOrientation.LandscapeLeft)
		end)
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		local v1 = SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false)
		ExpectFunction(SetupResult.shell.basePanes(false).mode).toBe("split")
		ExpectFunction(v1.actions).toEqual({})
		SetupResult.host.navigation.navigate("Fallback")
		ExpectFunction(SetupResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false)).toBe(v1)
	end)
end)
DescribeFunction("a window header bar and the support pane", function()
	-- upvalues: ItFunction (copy), setup (copy), AppLayoutsModule (copy), ExpectFunction (copy)
	ItFunction("reads the mode collapsed: a window never splits, so nothing is drawn beside its page", function()
		-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, {
			defaultSupport = "Avatar",
			bar = { "Home" },
			roles = {
				Home = { region = "content" },
				Charts = { region = "content" }
			},
			pageOptions = { Home = { header = { titleKey = "Home.Title" } } },
			pages = {
				AppLayoutsModule.page("Charts", {
					header = { titleKey = "Charts", actions = { { id = "userInfo" } } }
				})
			}
		}, nil, {
			isActionAvailable = function(p1, p2, p3): boolean
				return p1 ~= "userInfo" or p2.supportPaneMode(p3) == "collapsed"
			end
		}, nil, function(p1)
			p1.setViewportSize(Vector2.new(1200, 720))
		end, true)
		SetupResult.host.navigation.navigate("Charts")
		ExpectFunction(SetupResult.shell.active(false).context.isWindow).toBe(true)
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).actions).toEqual({ "userInfo" })
	end)
end)
DescribeFunction("top bar on a container's subtab", function()
	-- upvalues: ItFunction (copy), setup (copy), config (copy), Policy (copy), ExpectFunction (copy)
	ItFunction("merges the active view's actions into the container's order", function()
		-- upvalues: setup (upval), config (upval), Policy (upval), ExpectFunction (upval)
		local SetupResult = setup({ hasNavBar = true }, nil, config, nil, Policy)
		local v1 = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v1.visible).toBe(true)
		ExpectFunction(v1.titleKey).toBe("Feed.Title")
		ExpectFunction(v1.leadingAction).toBe("close")
		ExpectFunction(v1.titleAlignment).toBe("center")
		ExpectFunction(v1.actions).toEqual({ "notifications", "search" })
		ExpectFunction(v1.entryKey).toBe(SetupResult.shell.active(false).activePage.key)
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(true)
		ExpectFunction(SetupResult.chrome.scrollAwayRules(false).shouldDisableHeaderScrollAway).toBe(true)
		SetupResult.shell.commands.navigate("Charts")
		local v2 = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(SetupResult.host.navigation.currentRoute(false)).toBe("Charts")
		ExpectFunction(v2.titleKey).toBe("Feed.Title")
		ExpectFunction(v2.leadingAction).toBe("close")
		ExpectFunction(v2.actions).toEqual({ "search" })
		ExpectFunction(v2.composition).toBe("detail")
		ExpectFunction(v2.entryKey).toBe(SetupResult.shell.active(false).activePage.key)
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(false)
		ExpectFunction(SetupResult.chrome.scrollAwayRules(false).shouldDisableHeaderScrollAway).toBe(false)
	end)
	ItFunction("keeps the view's chrome.headerBar", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, config)
		SetupResult.shell.commands.navigate("Clips")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).visible).toBe(false)
		ExpectFunction(SetupResult.layout.getHeight(false)).toBe(0)
	end)
	ItFunction("gives a page pushed above the container its own header, with the view's title as the root title", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, config)
		SetupResult.host.navigation.navigate("GameDetails")
		local v1 = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v1.titleKey).toBe("ForYou.Title")
		ExpectFunction(v1.leadingAction).toBe("back")
		ExpectFunction(v1.actions).toEqual({ "share" })
	end)
end)
DescribeFunction("nav items", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("lists visible tabs with a nav item, the root tab selected, with host badges", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({
			hasNavBar = true,
			getBadge = function(p1)
				return if p1 == "Chat" then { value = 3 } else nil
			end
		})
		local NavItemsResult = SetupResult.chrome.navItems(false)
		ExpectFunction(#NavItemsResult).toBe(2)
		ExpectFunction(NavItemsResult[1]).toEqual({
			route = "Home",
			labelKey = "Nav.Home",
			icon = "home",
			isSelected = true,
			isSecondary = false
		})
		ExpectFunction(NavItemsResult[2].badge).toEqual({ value = 3 })
		SetupResult.host.navigation.navigate("GameDetails")
		ExpectFunction(SetupResult.chrome.navItems(false)[1].isSelected).toBe(true)
		SetupResult.shell.commands.pressTab("Chat")
		ExpectFunction(SetupResult.chrome.navItems(false)[2].isSelected).toBe(true)
		SetupResult.setChatVisible(false)
		ExpectFunction(#SetupResult.chrome.navItems(false)).toBe(1)
	end)
end)
DescribeFunction("nav bar", function()
	-- upvalues: ShellHealthTelemetryModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), List1 (copy), ItFunction (copy), setup (copy), ExpectFunction (copy), DeriveNavBarModule (copy), ChromeExperimentsStateStoreModule (copy), CreateBumperNavigationModule (copy), CreateVisibleTabsModule (copy), Policy (copy)
	local function _(p1): number
		-- upvalues: ShellHealthTelemetryModule (upval)
		local Count = 0
		
		for _, value in p1.host.recorded.telemetry do
			if value.config.eventName == ShellHealthTelemetryModule.eventNames.LuaAppLayout_CoveredRelayout then
				Count += 1
			end
		end
		return Count
	end
	
	local function withRootLayout(p2)
		-- upvalues: CreateRootLayoutModule (upval), SignalsModule (upval), List1 (upval)
		table.insert(List1, CreateRootLayoutModule({
			shell = p2.shell,
			display = p2.display,
			chromeLayout = p2.layout,
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		}).destroy)
	end
	
	ItFunction("does not count a covered page when a rotation moves the nav bar between bottom and rail", function()
		-- upvalues: setup (upval), withRootLayout (copy), ExpectFunction (upval), ShellHealthTelemetryModule (upval)
		local SetupResult = setup()
		withRootLayout(SetupResult)
		SetupResult.shell.commands.navigate("GameDetails")
		table.clear(SetupResult.host.recorded.telemetry)
		SetupResult.display.setViewportSize(Vector2.new(844, 390))
		ExpectFunction(SetupResult.chrome.navPlacement(false)).toBe("rail")
		ExpectFunction(SetupResult.layout.getLeftInset(false) > 0).toBe(true)
		local Count = 0
		
		for _, value in SetupResult.host.recorded.telemetry do
			if value.config.eventName == ShellHealthTelemetryModule.eventNames.LuaAppLayout_CoveredRelayout then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		SetupResult.display.setViewportSize(Vector2.new(390, 844))
		ExpectFunction(SetupResult.chrome.navPlacement(false)).toBe("bottom")
		ExpectFunction(SetupResult.layout.getLeftInset(false)).toBe(0)
		local Count1 = 0
		
		for _, value1 in SetupResult.host.recorded.telemetry do
			if value1.config.eventName == ShellHealthTelemetryModule.eventNames.LuaAppLayout_CoveredRelayout then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(0)
	end)
	ItFunction("counts a covered page when a transient hides the nav rail with the viewport fixed", function()
		-- upvalues: setup (upval), withRootLayout (copy), ExpectFunction (upval), ShellHealthTelemetryModule (upval)
		local SetupResult = setup()
		SetupResult.display.setViewportSize(Vector2.new(844, 390))
		withRootLayout(SetupResult)
		SetupResult.shell.commands.navigate("GameDetails")
		ExpectFunction(SetupResult.layout.getLeftInset(false) > 0).toBe(true)
		table.clear(SetupResult.host.recorded.telemetry)
		SetupResult.host.navigation.navigate("Gate")
		ExpectFunction(SetupResult.layout.getLeftInset(false)).toBe(0)
		local Count = 0
		
		for _, value in SetupResult.host.recorded.telemetry do
			if value.config.eventName == ShellHealthTelemetryModule.eventNames.LuaAppLayout_CoveredRelayout then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("is a bottom bar only on touch in portrait", function()
		-- upvalues: setup (upval), ExpectFunction (upval), DeriveNavBarModule (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.chrome.navPlacement(false)).toBe("bottom")
		SetupResult.display.setViewportSize(Vector2.new(844, 390))
		ExpectFunction(SetupResult.chrome.navPlacement(false)).toBe("rail")
		SetupResult.display.setViewportSize(Vector2.new(390, 844))
		SetupResult.input.setTouchEnabled(false)
		ExpectFunction(SetupResult.chrome.navPlacement(false)).toBe("rail")
		ExpectFunction(DeriveNavBarModule.resolvePlacement(true, true)).toBe("rail")
		ExpectFunction(DeriveNavBarModule.resolvePlacement(true, false)).toBe("bottom")
	end)
	ItFunction("starts the nav visibility measurement on each change, not for the first value", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ hasNavBar = true })
		local List = {}
		
		function SetupResult.chrome.navTelemetry.visibilityStart(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
		
		SetupResult.host.navigation.navigate("Fullscreen")
		SetupResult.host.navigation.goBack()
		ExpectFunction(List).toEqual({ false, true })
	end)
	ItFunction("starts the nav visibility measurement for route, transient, policy and viewport changes alike", function()
		-- upvalues: SignalsModule (upval), setup (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local SetupResult = setup({ hasNavBar = true, isNavBarUsuallyPresent = Signal })
		local List = {}
		
		function SetupResult.chrome.navTelemetry.visibilityStart(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
		
		SetupResult.host.navigation.navigate("Gate")
		SetupResult.host.navigation.goBack()
		SetupResult.host.navigation.navigate("Usual")
		Signal2(false)
		Signal2(true)
		SetupResult.host.navigation.navigate("Rotating")
		SetupResult.display.setViewportSize(Vector2.new(844, 390))
		ExpectFunction(List).toEqual({
			false, true, false, true, false, true
		})
	end)
	ItFunction("follows the top-most navBar intent, the host's usual for policy, none without a nav bar", function()
		-- upvalues: SignalsModule (upval), setup (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local SetupResult = setup({ hasNavBar = true, isNavBarUsuallyPresent = Signal })
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(true)
		SetupResult.host.navigation.navigate("Usual")
		Signal2(false)
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(false)
		SetupResult.host.navigation.navigate("Rotating")
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(false)
		SetupResult.display.setViewportSize(Vector2.new(844, 390))
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(true)
		local SetupResult1 = setup({ hasNavBar = false })
		ExpectFunction(SetupResult1.chrome.isNavBarVisible(false)).toBe(false)
		ExpectFunction(SetupResult1.layout.getBottomInset(false)).toBe(0)
	end)
	ItFunction("records in the ChromeExperiments store whether the root has a nav bar", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ChromeExperimentsStateStoreModule (upval)
		setup()
		ExpectFunction(ChromeExperimentsStateStoreModule.get().getIsNavBarAvailable(false)).toBe(true)
		setup({ hasNavBar = false })
		ExpectFunction(ChromeExperimentsStateStoreModule.get().getIsNavBarAvailable(false)).toBe(false)
	end)
	ItFunction("hides under a non-dismissible gate and the bumpers stop; Back leaves both", function()
		-- upvalues: setup (upval), SignalsModule (upval), CreateBumperNavigationModule (upval), CreateVisibleTabsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Focus = SignalsModule.createSignal("Focus")
		SetupResult.input.setTouchEnabled(false)
		local BumperNavigationModule = CreateBumperNavigationModule({
			shell = SetupResult.shell,
			visibleTabs = CreateVisibleTabsModule(SetupResult.shell.navigationStructure.structure, function(): boolean
				return true
			end),
			navBarVisible = SetupResult.chrome.isNavBarVisible,
			navBarIsRail = function(p2): boolean
				-- upvalues: SetupResult (copy)
				return SetupResult.chrome.navPlacement(p2) == "rail"
			end,
			inputMode = Focus,
			textBoxFocused = function(): boolean
				return false
			end,
			usesSpatialLayout = function(): boolean
				return false
			end
		})
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(true)
		ExpectFunction(BumperNavigationModule.isEnabled(false)).toBe(true)
		SetupResult.host.navigation.navigate("Gate")
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(false)
		ExpectFunction(BumperNavigationModule.isEnabled(false)).toBe(false)
		ExpectFunction(BumperNavigationModule.press("next")).toBe(false)
		ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(false)
		SetupResult.host.navigation.goBack()
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(true)
		ExpectFunction(BumperNavigationModule.isEnabled(false)).toBe(true)
	end)
	ItFunction("scrolls away only when the host enables it, the page opts in and the nav bar shows", function()
		-- upvalues: ExpectFunction (upval), setup (upval), Policy (upval)
		ExpectFunction(setup().layout.getScrollAway(false)).toBe(false)
		local SetupResult = setup({ hasNavBar = true }, nil, nil, nil, Policy)
		ExpectFunction(SetupResult.layout.getScrollAway(false)).toBe(true)
		SetupResult.host.navigation.navigate("GameDetails")
		ExpectFunction(SetupResult.layout.getScrollAway(false)).toBe(false)
	end)
end)
DescribeFunction("chrome insets", function()
	-- upvalues: ItFunction (copy), setup (copy), TestMetricsModuleResult (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("writes the metrics' header bar and navigation bar heights, then the rail width", function()
		-- upvalues: setup (upval), TestMetricsModuleResult (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local HeaderBarHeightResult: number = TestMetricsModuleResult.headerBarHeight(390, false)
		ExpectFunction(SetupResult.layout.getHeight(false)).toBe(20 + HeaderBarHeightResult)
		ExpectFunction(SetupResult.layout.getBottomInset(false)).toBe(TestMetricsModuleResult.navigationBarHeight(false, false))
		ExpectFunction(SetupResult.layout.getLeftInset(false)).toBe(0)
		SetupResult.setBanner(31.6)
		ExpectFunction(SetupResult.layout.getHeight(false)).toBe(20 + HeaderBarHeightResult + 32)
		SetupResult.display.setViewportSize(Vector2.new(844, 390))
		ExpectFunction(SetupResult.layout.getBottomInset(false)).toBe(0)
		ExpectFunction(SetupResult.layout.getLeftInset(false)).toBe(TestMetricsModuleResult.navigationRailWidth(false, false))
		SetupResult.host.navigation.navigate("Fullscreen")
		ExpectFunction(SetupResult.layout.getLeftInset(false)).toBe(0)
	end)
	ItFunction("takes the header bar's width from the viewport, the device side insets lying outside it", function()
		-- upvalues: TestMetricsModuleResult (upval), SignalsModule (upval), setup (upval), ExpectFunction (upval)
		local config = {
			headerBarHeight = function(p2)
				return p2
			end,
			headerRow = TestMetricsModuleResult.headerRow,
			navigationBarHeight = TestMetricsModuleResult.navigationBarHeight,
			navigationRailWidth = TestMetricsModuleResult.navigationRailWidth,
			containedNavWidth = TestMetricsModuleResult.containedNavWidth,
			panelMargin = TestMetricsModuleResult.panelMargin,
			navButtonHeight = TestMetricsModuleResult.navButtonHeight,
			navigationRailExpandsAt = TestMetricsModuleResult.navigationRailExpandsAt,
			navigationRailCaptionsFit = TestMetricsModuleResult.navigationRailCaptionsFit,
			subtabRowHeight = TestMetricsModuleResult.subtabRowHeight
		}
		local Signal, Signal2 = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		local SetupResult = setup(nil, Signal, nil, config)
		SetupResult.display.setViewportSize(Vector2.new(640, 844))
		ExpectFunction(SetupResult.layout.getHeight(false)).toBe(660)
		Signal2({ left = 24, top = 0, right = 24, bottom = 0 })
		ExpectFunction(SetupResult.layout.getHeight(false)).toBe(660)
	end)
end)
DescribeFunction("createAppChrome full-screen Spotlight field", function()
	-- upvalues: TestMetricsModuleResult (copy), ItFunction (copy), SignalsModule (copy), setup (copy), ExpectFunction (copy)
	local config = {
		headerBarHeight = function(p2)
			return p2
		end,
		headerRow = TestMetricsModuleResult.headerRow,
		navigationBarHeight = TestMetricsModuleResult.navigationBarHeight,
		navigationRailWidth = TestMetricsModuleResult.navigationRailWidth,
		containedNavWidth = TestMetricsModuleResult.containedNavWidth,
		panelMargin = TestMetricsModuleResult.panelMargin,
		navButtonHeight = TestMetricsModuleResult.navButtonHeight,
		navigationRailExpandsAt = TestMetricsModuleResult.navigationRailExpandsAt,
		navigationRailCaptionsFit = TestMetricsModuleResult.navigationRailCaptionsFit,
		subtabRowHeight = TestMetricsModuleResult.subtabRowHeight
	}
	local FieldHeightResult = TestMetricsModuleResult.headerRow.fieldHeight(false)
	ItFunction("lays out in the app area's width, not the gui's, when the shell gives an app area", function()
		-- upvalues: SignalsModule (upval), setup (upval), config (copy), ExpectFunction (upval), FieldHeightResult (copy)
		local SetupResult = setup(nil, nil, nil, config, nil, (SignalsModule.createSignal({ x = 96, y = 54, width = 1728, height = 972 })))
		SetupResult.display.setViewportSize(Vector2.new(1920, 1080))
		ExpectFunction(SetupResult.chrome.spotlightFieldOf(SetupResult.chrome.activeHeaderKey(false))(false).fullScreen.top).toBe((1728 - FieldHeightResult) / 2)
	end)
	ItFunction("lays out in the gui's width with no app area", function()
		-- upvalues: setup (upval), config (copy), ExpectFunction (upval), FieldHeightResult (copy)
		local SetupResult = setup(nil, nil, nil, config)
		SetupResult.display.setViewportSize(Vector2.new(640, 844))
		ExpectFunction(SetupResult.chrome.spotlightFieldOf(SetupResult.chrome.activeHeaderKey(false))(false).fullScreen.top).toBe((640 - FieldHeightResult) / 2)
	end)
end)

local function delegationRoutes()
	-- upvalues: AppLayoutsModule (copy)
	return {
		bar = {
			{ route = "Home", labelKey = "Nav.Home" },
			"Mirrored",
			"Trailing"
		},
		roles = {
			Mirrored = { region = "content" },
			Trailing = { region = "content" }
		},
		support = { "Support" },
		pageOptions = {
			Home = { header = { titleKey = "Home.Title" } },
			Mirrored = { split = "left", header = { titleKey = "Mirrored.Title" } },
			Trailing = {
				split = "right",
				header = { titleKey = "Trailing.Title" }
			},
			Support = { header = { titleKey = "Support.Title" } }
		},
		pages = {
			AppLayoutsModule.page("Detail", { header = { titleKey = "Detail.Title" } }),
			AppLayoutsModule.page("Fullscreen", { chrome = { hasHeaderBar = false, navBar = "hidden" } }),
			AppLayoutsModule.page("NoBanner", {
				header = { titleKey = "Detail.Title" },
				chrome = { shouldDisableTopBanner = true }
			})
		},
		transients = { AppLayoutsModule.transient("Menu", { sheet = {} }) }
	}
end

local function _(p2, Id)
	for _, value in p2.affixed do
		if value.id == Id then
			return value.expressed
		end
	end
	return false
end

local function delegationSetup(p3)
	-- upvalues: SignalsModule (copy), setup (copy), delegationRoutes (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	
	return setup({
		hasNavBar = true,
		contributions = {
			screenTop = if p3 then { getHeight = SignalsModule.createSignal(32) } else nil,
			screenBottom = {
				getShown = Signal,
				getHeight = SignalsModule.createSignal(40)
			}
		}
	}, nil, (delegationRoutes())), function(p4)
		-- upvalues: Signal2 (copy)
		Signal2(p4)
	end
end

DescribeFunction("UI Delegation", function()
	-- upvalues: ItFunction (copy), delegationSetup (copy), ExpectFunction (copy), List (copy), setup (copy), SignalsModule (copy), delegationRoutes (copy)
	ItFunction("expresses what the active Screen and Page declare (SPA-003, SPA-025)", function()
		-- upvalues: delegationSetup (upval), ExpectFunction (upval)
		local DelegationSetupResult, DelegationSetupResult2 = delegationSetup(true)
		local UiResult = DelegationSetupResult.chrome.ui(false)
		local Expressed = false
		
		for _, value in UiResult.affixed do
			if value.id == "headerBar" then
				Expressed = value.expressed
				break
			end
		end
		ExpectFunction(Expressed).toBe(true)
		local Expressed1 = false
		
		for _, value1 in UiResult.affixed do
			if value1.id == "navigationBar" then
				Expressed1 = value1.expressed
				break
			end
		end
		ExpectFunction(Expressed1).toBe(true)
		local Expressed2 = false
		
		for _, value2 in UiResult.affixed do
			if value2.id == "navigationRail" then
				Expressed2 = value2.expressed
				break
			end
		end
		ExpectFunction(Expressed2).toBe(false)
		local Expressed3 = false
		
		for _, value3 in UiResult.affixed do
			if value3.id == "screenTop" then
				Expressed3 = value3.expressed
				break
			end
		end
		ExpectFunction(Expressed3).toBe(true)
		local Expressed4 = false
		
		for _, value4 in UiResult.affixed do
			if value4.id == "screenBottom" then
				Expressed4 = value4.expressed
				break
			end
		end
		ExpectFunction(Expressed4).toBe(false)
		DelegationSetupResult2(true)
		local Expressed5 = false
		
		for _, value5 in DelegationSetupResult.chrome.ui(false).affixed do
			if value5.id == "screenBottom" then
				Expressed5 = value5.expressed
				break
			end
		end
		ExpectFunction(Expressed5).toBe(true)
		DelegationSetupResult.host.navigation.navigate("Fullscreen")
		local UiResult1 = DelegationSetupResult.chrome.ui(false)
		local Expressed6 = false
		
		for _, value7 in UiResult1.affixed do
			if value7.id == "headerBar" then
				Expressed6 = value7.expressed
				break
			end
		end
		ExpectFunction(Expressed6).toBe(false)
		local Expressed7 = false
		
		for _, value8 in UiResult1.affixed do
			if value8.id == "navigationBar" then
				Expressed7 = value8.expressed
				break
			end
		end
		ExpectFunction(Expressed7).toBe(false)
		local Expressed8 = false
		
		for _, value9 in UiResult1.affixed do
			if value9.id == "screenTop" then
				Expressed8 = value9.expressed
				break
			end
		end
		ExpectFunction(Expressed8).toBe(true)
		DelegationSetupResult.host.navigation.navigate("NoBanner")
		local Expressed11 = false
		
		for _, value6 in DelegationSetupResult.chrome.ui(false).affixed do
			if value6.id == "screenTop" then
				Expressed11 = value6.expressed
				break
			end
		end
		ExpectFunction(Expressed11).toBe(false)
	end)
	ItFunction("places every expressed element in a region that takes part (SPA-027)", function()
		-- upvalues: delegationSetup (upval), ExpectFunction (upval)
		local DelegationSetupResult = delegationSetup(true)
		
		local function expectRegionsTakePart()
			-- upvalues: DelegationSetupResult (copy), ExpectFunction (upval)
			local UiResult = DelegationSetupResult.chrome.ui(false)
			ExpectFunction(UiResult.regions.content).toBe(true)
			
			for _, value in UiResult.affixed do
				if value.expressed then
					ExpectFunction(if value.region == "navigation" then UiResult.regions.navigation else UiResult.regions.content).toBe(true)
				end
			end
			return UiResult
		end
		
		ExpectFunction(expectRegionsTakePart().regions.navigation).toBe(false)
		DelegationSetupResult.input.setTouchEnabled(false)
		local ExpectRegionsTakePartResult = expectRegionsTakePart()
		ExpectFunction(ExpectRegionsTakePartResult.regions.navigation).toBe(true)
		local Expressed = false
		
		for _, value in ExpectRegionsTakePartResult.affixed do
			if value.id == "navigationRail" then
				Expressed = value.expressed
				break
			end
		end
		ExpectFunction(Expressed).toBe(true)
		local Expressed1 = false
		
		for _, value1 in ExpectRegionsTakePartResult.affixed do
			if value1.id == "navigationBar" then
				Expressed1 = value1.expressed
				break
			end
		end
		ExpectFunction(Expressed1).toBe(false)
	end)
	ItFunction("changes with the Screen, the Page and the window, not with a transient (SPA-026)", function()
		-- upvalues: delegationSetup (upval), ExpectFunction (upval)
		local DelegationSetupResult = delegationSetup(true)
		local UiResult = DelegationSetupResult.chrome.ui(false)
		DelegationSetupResult.host.navigation.navigate("Detail")
		ExpectFunction(DelegationSetupResult.chrome.ui(false)).toBe(UiResult)
		DelegationSetupResult.host.navigation.navigate("Menu")
		ExpectFunction(DelegationSetupResult.chrome.ui(false)).toBe(UiResult)
		DelegationSetupResult.host.navigation.goBack()
		DelegationSetupResult.host.navigation.navigate("Fullscreen")
		ExpectFunction((DelegationSetupResult.chrome.ui(false))).never.toBe(UiResult)
		DelegationSetupResult.host.navigation.goBack()
		DelegationSetupResult.host.navigation.goBack()
		DelegationSetupResult.display.setViewportSize(Vector2.new(844, 390))
		local Expressed = false
		
		for _, value in DelegationSetupResult.chrome.ui(false).affixed do
			if value.id == "navigationRail" then
				Expressed = value.expressed
				break
			end
		end
		ExpectFunction(Expressed).toBe(true)
	end)
	ItFunction("reports the variant the Screen declares once the stack splits", function()
		-- upvalues: delegationSetup (upval), ExpectFunction (upval)
		local DelegationSetupResult = delegationSetup(true)
		ExpectFunction(DelegationSetupResult.chrome.ui(false).variant).toBe("default")
		DelegationSetupResult.display.setViewportSize(Vector2.new(1500, 720))
		DelegationSetupResult.host.navigation.navigate("Mirrored")
		ExpectFunction(DelegationSetupResult.chrome.ui(false).variant).toBe("default")
		DelegationSetupResult.host.navigation.navigate("Support")
		ExpectFunction(DelegationSetupResult.chrome.ui(false).variant).toBe("splitLeft")
		ExpectFunction(DelegationSetupResult.chrome.ui(false).regions.support).toBe(true)
		DelegationSetupResult.host.navigation.navigate("Trailing")
		DelegationSetupResult.host.navigation.navigate("Support")
		ExpectFunction(DelegationSetupResult.chrome.ui(false).variant).toBe("splitRight")
	end)
	ItFunction("keeps the elements across Page Navigation and writes no history (SPA-028)", function()
		-- upvalues: delegationSetup (upval), ExpectFunction (upval)
		local DelegationSetupResult, DelegationSetupResult2 = delegationSetup(true)
		
		local function layout()
			-- upvalues: DelegationSetupResult (copy)
			local List = {}
			
			for _, value in DelegationSetupResult.chrome.ui(false).affixed do
				table.insert(List, `{value.id}:{value.region}:{value.kind}`)
			end
			return List
		end
		
		local LayoutResult = layout()
		DelegationSetupResult.host.navigation.navigate("Detail")
		ExpectFunction((layout())).toEqual(LayoutResult)
		local RouteStackResult = DelegationSetupResult.shell.state.routeStack(false)
		DelegationSetupResult2(true)
		ExpectFunction(DelegationSetupResult.shell.state.routeStack(false)).toBe(RouteStackResult)
		ExpectFunction((layout())).toEqual(LayoutResult)
	end)
	ItFunction("ignores a request to hide a banner the host does not contribute, reporting it once (SPA-025)", function()
		-- upvalues: List (upval), delegationSetup (upval), ExpectFunction (upval)
		table.clear(List)
		local DelegationSetupResult = delegationSetup(false)
		DelegationSetupResult.host.navigation.navigate("NoBanner")
		ExpectFunction(DelegationSetupResult.chrome.ui(false).ignoredRequests).toEqual({ "screenTop" })
		DelegationSetupResult.host.navigation.goBack()
		DelegationSetupResult.host.navigation.navigate("NoBanner")
		ExpectFunction(#List).toBe(1)
		local DelegationSetupResult1 = delegationSetup(true)
		DelegationSetupResult1.host.navigation.navigate("NoBanner")
		ExpectFunction(DelegationSetupResult1.chrome.ui(false).ignoredRequests).toEqual({})
	end)
	ItFunction("refuses a contribution position that has no Affixed Element row", function()
		-- upvalues: ExpectFunction (upval), setup (upval), SignalsModule (upval), delegationRoutes (upval)
		local config = {
			hasNavBar = true,
			contributions = { unknownPosition = {} }
		}
		ExpectFunction(function()
			-- upvalues: setup (upval), config (copy), SignalsModule (upval), delegationRoutes (upval)
			setup(config, SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 }), (delegationRoutes()))
		end).toThrow("unknownPosition")
	end)
end)
DescribeFunction("floating bar", function()
	-- upvalues: ChromeExperimentsStateStoreModule (copy), ItFunction (copy), setup (copy), ExpectFunction (copy), TestMetricsModuleResult (copy)
	local function floating(_)
		-- upvalues: ChromeExperimentsStateStoreModule (upval)
		ChromeExperimentsStateStoreModule.get().setIsFloatingBarEnabled(true)
	end
	
	ItFunction("writes the capsule's height as the bottom inset on the first read, docked with the switch off", function()
		-- upvalues: setup (upval), ExpectFunction (upval), TestMetricsModuleResult (upval), floating (copy)
		local SetupResult = setup()
		ExpectFunction(SetupResult.chrome.isFloatingBar(false)).toBe(false)
		ExpectFunction(SetupResult.layout.getBottomInset(false)).toBe(TestMetricsModuleResult.navigationBarHeight(false, false))
		local SetupResult1 = setup(nil, nil, nil, nil, nil, nil, floating)
		ExpectFunction(SetupResult1.chrome.isFloatingBar(false)).toBe(true)
		ExpectFunction(SetupResult1.layout.getBottomInset(false)).toBe(TestMetricsModuleResult.navigationBarHeight(true, false))
	end)
	ItFunction("keeps the bottom inset across navigation to a route that hides the bar; a rail has none", function()
		-- upvalues: setup (upval), floating (copy), TestMetricsModuleResult (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, nil, nil, nil, nil, floating)
		local NavigationBarHeightResult = TestMetricsModuleResult.navigationBarHeight(true, false)
		SetupResult.host.navigation.navigate("Fullscreen")
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(false)
		ExpectFunction(SetupResult.layout.getBottomInset(false)).toBe(NavigationBarHeightResult)
		SetupResult.host.navigation.goBack()
		ExpectFunction(SetupResult.layout.getBottomInset(false)).toBe(NavigationBarHeightResult)
		SetupResult.display.setViewportSize(Vector2.new(844, 390))
		ExpectFunction(SetupResult.chrome.isFloatingBar(false)).toBe(false)
		ExpectFunction(SetupResult.layout.getBottomInset(false)).toBe(0)
	end)
end)
DescribeFunction("contained layout", function()
	-- upvalues: ChromeExperimentsStateStoreModule (copy), ItFunction (copy), ExpectFunction (copy), setup (copy), TestMetricsModuleResult (copy)
	local function contained(_)
		-- upvalues: ChromeExperimentsStateStoreModule (upval)
		ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
	end
	
	ItFunction("is on in the rail placement and off in the bottom placement or without a nav bar", function()
		-- upvalues: ChromeExperimentsStateStoreModule (upval), ExpectFunction (upval), setup (upval), contained (copy)
		local function rail(p3)
			-- upvalues: ChromeExperimentsStateStoreModule (upval)
			ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
			p3.setViewportSize(Vector2.new(844, 390), Enum.ScreenOrientation.LandscapeLeft)
		end
		
		ExpectFunction(setup(nil, nil, nil, nil, nil, nil, rail).chrome.isContained(false)).toBe(true)
		ExpectFunction(setup(nil, nil, nil, nil, nil, nil, contained).chrome.isContained(false)).toBe(false)
		ExpectFunction(setup({ hasNavBar = false }, nil, nil, nil, nil, nil, rail).chrome.isContained(false)).toBe(false)
	end)
	ItFunction("keeps the rail collapsed where the expanded rail would open", function()
		-- upvalues: ChromeExperimentsStateStoreModule (upval), setup (upval), ExpectFunction (upval), TestMetricsModuleResult (upval)
		ExpectFunction(setup(nil, nil, nil, nil, nil, nil, function(p3)
			-- upvalues: ChromeExperimentsStateStoreModule (upval)
			ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(true)
			p3.setViewportSize(Vector2.new(1920, 1080), Enum.ScreenOrientation.LandscapeLeft)
		end).chrome.sharedInsets(false).left).toBeGreaterThan(TestMetricsModuleResult.navigationRailWidth(false, false))
		local SetupResult = setup(nil, nil, nil, nil, nil, nil, function(p3)
			-- upvalues: ChromeExperimentsStateStoreModule (upval)
			ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(true)
			p3.setViewportSize(Vector2.new(1920, 1080), Enum.ScreenOrientation.LandscapeLeft)
			ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
		end)
		ExpectFunction(SetupResult.chrome.isContained(false)).toBe(true)
		ExpectFunction(SetupResult.chrome.sharedInsets(false).left).toBe(2 * TestMetricsModuleResult.panelMargin(false) + TestMetricsModuleResult.containedNavWidth(false))
	end)
end)
DescribeFunction("chrome experiments budget", function()
	-- upvalues: SignalsModule (copy), setup (copy), ItFunction (copy), ChromeExperimentsStateStoreModule (copy), ExpectFunction (copy)
	local function measure(Vector, p3, Callback)
		-- upvalues: SignalsModule (upval), setup (upval)
		local CreateComputedFunction = SignalsModule.createComputed
		local Count = 0
		local Count1 = 0
		
		function SignalsModule.createComputed(Callback, ...)
			-- upvalues: Count (ref), CreateComputedFunction (copy), Count1 (ref)
			Count += 1
			
			return CreateComputedFunction(function(...)
				-- upvalues: Count1 (upval), Callback (copy)
				Count1 += 1
				
				return Callback(...)
			end, ...)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: setup (upval), Vector (copy), Callback (copy), Count (ref), p3 (copy), Count1 (ref), SignalsModule (copy), CreateComputedFunction (copy)
			local SetupResult = setup(nil, nil, nil, nil, nil, nil, function(p4)
				-- upvalues: Vector (upval), Callback (upval)
				p4.setViewportSize(Vector, if Vector.Y < Vector.X then Enum.ScreenOrientation.LandscapeLeft else Enum.ScreenOrientation.Portrait)
				
				if Callback then
					Callback()
				end
			end)
			
			local function _()
				-- upvalues: SetupResult (copy)
				SetupResult.layout.getLeftInset(false)
				SetupResult.layout.getBottomInset(false)
			end
			
			SetupResult.layout.getLeftInset(false)
			SetupResult.layout.getBottomInset(false)
			SetupResult.chrome.headerFitOf(SetupResult.chrome.activeHeaderKey(false)).inlineWidth(false)
			local Created = Count
			
			for _, value in p3 do
				SetupResult.display.setViewportSize(Vector2.new(value, Vector.Y))
				SetupResult.layout.getLeftInset(false)
				SetupResult.layout.getBottomInset(false)
			end
			local MountAndResize = Count1
			SignalsModule.createComputed = CreateComputedFunction
			SetupResult.host.navigation.navigate("Chat")
			SetupResult.layout.getLeftInset(false)
			SetupResult.layout.getBottomInset(false)
			SetupResult.host.navigation.navigate("Home")
			SetupResult.layout.getLeftInset(false)
			SetupResult.layout.getBottomInset(false)
			
			return {
				created = Created,
				mountAndResize = MountAndResize,
				tabs = Count1 - MountAndResize
			}
		end)
		SignalsModule.createComputed = CreateComputedFunction
		
		if not Success then
			error((tostring(Result)))
		end
		return Result
	end
	
	local list = {
		1100, 1120, 1140, 1160, 1180, 1200, 1220, 1240, 1260, 1280, 1300
	}
	local list1 = {
		360, 364, 368, 372, 376, 380, 384, 388, 392, 396, 400
	}
	ItFunction("costs the rail and the floating bar what this records, switch off and on", function()
		-- upvalues: measure (copy), list (copy), ChromeExperimentsStateStoreModule (upval), list1 (copy), ExpectFunction (upval)
		ExpectFunction({
			railOff = measure(Vector2.new(1280, 720), list),
			railOn = measure(Vector2.new(1280, 720), list, function()
				-- upvalues: ChromeExperimentsStateStoreModule (upval)
				ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(true)
			end),
			barOff = measure(Vector2.new(390, 844), list1),
			barOn = measure(Vector2.new(390, 844), list1, function()
				-- upvalues: ChromeExperimentsStateStoreModule (upval)
				ChromeExperimentsStateStoreModule.get().setIsFloatingBarEnabled(true)
			end)
		}).toEqual({
			railOff = { created = 87, mountAndResize = 139, tabs = 30 },
			railOn = { created = 87, mountAndResize = 154, tabs = 30 },
			barOff = { created = 87, mountAndResize = 124, tabs = 30 },
			barOn = { created = 87, mountAndResize = 124, tabs = 30 }
		})
	end)
end)