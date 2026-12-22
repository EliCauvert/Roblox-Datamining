local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local SettleEntriesModule = require(Parent.Dev.AppShellDev.View.React.settleEntries)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateControlFocusModule = require(Parent.AppFocus.createControlFocus)
local CreateFocusManagerFunction = require(Parent.AppFocus.createFocusManager).createFocusManager
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local RecordSelectionsModule = require(Parent.Dev.AppFocusDev.recordSelections)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateShellFocusModule = require(Parent.AppShell.createShellFocus)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local InstallFunction = v1.install
local FoundationModule = require(Parent.Foundation)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local v2 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local SignalsModule = require(Parent.Signals)
local DialogContentModule = require(Parent.AppShell.dialogContent)
local SignalsReactModule = require(Parent.SignalsReact)

local function _(p1)
	-- upvalues: ReactTestingLibraryModule (copy), DeliverSignalsModule (copy)
	ReactTestingLibraryModule.act(p1)
	DeliverSignalsModule()
	ReactTestingLibraryModule.act(function() end)
end

local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local CoreGui = game:GetService("CoreGui")
local Tbl = {}
local DefaultFocusRefs = {}
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), Tbl (copy), DefaultFocusRefs (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
	table.clear(Tbl)
	table.clear(DefaultFocusRefs)
end)
local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home", "Games", "Discover" },
	roles = {
		Home = { region = "content" },
		Games = { region = "content" },
		Discover = { region = "content" },
		Details = { region = "content" }
	},
	transients = {
		AppLayoutsModule.transient("Notice", { dialog = { testId = "NoticeDialog" } }),
		AppLayoutsModule.transient("Choice", { dialog = { testId = "ChoiceDialog" } }),
		AppLayoutsModule.transient("LateChoice", { dialog = { testId = "LateChoiceDialog" } }),
		AppLayoutsModule.transient("LateDeferred", { dialog = { testId = "LateDeferredDialog" } }),
		AppLayoutsModule.transient("LateDeferredTall", { dialog = { testId = "LateDeferredTallDialog" } }),
		AppLayoutsModule.transient("PickDialog", { dialog = { testId = "PickDialog" } }),
		AppLayoutsModule.transient("RichContent", { dialog = { testId = "RichDialog" } }, nil, nil, function(p1)
			-- upvalues: DialogContentModule (copy), List (copy)
			table.insert(List, (DialogContentModule.hold(p1.key, function()
				return {
					title = "Server title",
					media = { image = "rbxassetid://1", aspectRatio = 2 },
					actions = {
						{
							text = "Primary",
							testId = "RichPrimary",
							onActivated = function() end
						},
						{
							text = "Secondary",
							onActivated = function() end
						}
					}
				}
			end)))
			
			return {}
		end),
		AppLayoutsModule.transient("Gate", {
			isDismissible = false,
			isAppWide = true,
			dialog = { testId = "GateDialog" }
		}),
		AppLayoutsModule.transient("Share", {
			sheet = { preferCenterSheet = true, testId = "ShareSheet" }
		}),
		AppLayoutsModule.transient("SheetChoice", {
			sheet = { preferCenterSheet = true, testId = "SheetChoiceSheet" },
			header = { titleKey = "InviteTitle" }
		}),
		AppLayoutsModule.transient("SheetPick", {
			sheet = { preferCenterSheet = true, testId = "SheetPickSheet" },
			header = { titleKey = "InviteTitle" }
		}, nil, nil, function(p1, p2)
			-- upvalues: DefaultFocusRefs (copy)
			DefaultFocusRefs[p1.key] = p2.defaultFocusRef
			
			return {}
		end),
		AppLayoutsModule.transient("Invite", {
			isAppWide = true,
			dialog = { testId = "InviteDialog" },
			header = { titleKey = "InviteTitle" }
		})
	}
})
local v3 = nil
local Items = {
	{ id = "alpha", text = "Alpha" },
	{ id = "beta", text = "Beta" },
	{ id = "gamma", text = "Gamma" }
}

local function PickScreen()
	-- upvalues: TypedReactModule (copy), CreateControlFocusModule (copy), v3 (ref), SignalsReactModule (copy), FoundationModule (copy), Items (copy)
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: CreateControlFocusModule (upval), v3 (upval)
		return CreateControlFocusModule(v3)
	end, {})
	TypedReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return UseMemoResult.destroy
	end, { UseMemoResult })
	
	return TypedReactModule.createElement(FoundationModule.Dropdown.Root, {
		value = "alpha",
		label = "Pick",
		maxHeight = 300,
		testId = "--pick",
		items = Items,
		onItemChanged = function() end,
		width = UDim.new(0, 200),
		scrollingFrameRef = UseMemoResult.onMenuScroller,
		ref = UseMemoResult.onControlRef,
		key = SignalsReactModule.useSignalState(UseMemoResult.instanceKey)
	})
end

local function LateChoiceScreen()
	-- upvalues: TypedReactModule (copy), GetRuntimeHostFunction (copy), FoundationModule (copy)
	local UseStateResult, UseStateResult2 = TypedReactModule.useState(false)
	TypedReactModule.useEffect(function()
		-- upvalues: GetRuntimeHostFunction (upval), UseStateResult2 (copy)
		return GetRuntimeHostFunction().clock.delay(2, function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(true)
		end)
	end, {})
	
	return if UseStateResult then TypedReactModule.createElement(FoundationModule.Button, {
		text = "Choose",
		testId = "LateChoiceAction",
		onActivated = function() end
	}) else TypedReactModule.createElement("TextLabel", { Text = "Loading", Size = UDim2.fromOffset(100, 40) })
end

local function LateDeferredScreen(p1)
	-- upvalues: TypedReactModule (copy), GetRuntimeHostFunction (copy)
	local UseRefResult = TypedReactModule.useRef(nil)
	TypedReactModule.useEffect(function()
		-- upvalues: GetRuntimeHostFunction (upval), UseRefResult (copy)
		local Object = nil
		local DelayResult = GetRuntimeHostFunction().clock.delay(2, function()
			-- upvalues: UseRefResult (upval), Object (ref)
			local Button = Instance.new("TextButton")
			Button.Text = "Choose"
			Button.Size = UDim2.fromOffset(100, 40)
			Button:AddTag("data-testid=LateDeferredAction")
			Button.Parent = UseRefResult.current
			Object = Button
		end)
		
		return function()
			-- upvalues: DelayResult (copy), Object (ref)
			DelayResult()
			
			if Object ~= nil then
				Object:Destroy()
			end
		end
	end, {})
	
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		ref = UseRefResult,
		Size = UDim2.fromOffset(100, if p1.isTall then 2000 else 40)
	}, {
		Loading = TypedReactModule.createElement("TextLabel", { Text = "Loading", Size = UDim2.fromOffset(100, 40) })
	})
end

local function DiscoverScreen(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(300, 40)
	}, {
		Layout = TypedReactModule.createElement("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal }),
		First = TypedReactModule.createElement(FoundationModule.Button, {
			LayoutOrder = 1,
			text = "First",
			testId = "DiscoverFirst",
			onActivated = function() end
		}),
		Second = TypedReactModule.createElement(FoundationModule.Button, {
			LayoutOrder = 2,
			text = "Second",
			testId = "DiscoverSecond",
			onActivated = function() end,
			ref = function(p2)
				-- upvalues: p1 (copy)
				if p2 ~= nil then
					p1.layout.focusFrames.setDefault(p1.entry.key, p2)
				end
			end
		})
	})
end

local function SheetPickScreen(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), DefaultFocusRefs (copy)
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(300, 40)
	}, {
		Layout = TypedReactModule.createElement("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal }),
		First = TypedReactModule.createElement(FoundationModule.Button, {
			LayoutOrder = 1,
			text = "First",
			testId = "SheetPickFirst",
			onActivated = function() end
		}),
		Second = TypedReactModule.createElement(FoundationModule.Button, {
			LayoutOrder = 2,
			text = "Second",
			testId = "SheetPickSecond",
			onActivated = function() end,
			ref = DefaultFocusRefs[p1.entry.key]
		})
	})
end

local function Screen(p1)
	-- upvalues: Tbl (copy), TypedReactModule (copy), FoundationModule (copy), PickScreen (copy), LateChoiceScreen (copy), LateDeferredScreen (copy), DiscoverScreen (copy), SheetPickScreen (copy)
	local Name = p1.entry.name
	Tbl[Name] = (Tbl[Name] or 0) + 1
	
	return if Name == "Home" then TypedReactModule.createElement(FoundationModule.Button, {
		text = "Page action",
		testId = "PageButton",
		onActivated = function()
			-- upvalues: p1 (copy)
			local PageActivations = p1.pageActivations
			PageActivations.count += 1
		end
	}) elseif Name == "PickDialog" then TypedReactModule.createElement(PickScreen) elseif Name == "LateChoice" then TypedReactModule.createElement(LateChoiceScreen) elseif Name == "LateDeferred" or Name == "LateDeferredTall" then TypedReactModule.createElement(LateDeferredScreen, { isTall = Name == "LateDeferredTall" }) elseif Name == "Discover" then TypedReactModule.createElement(DiscoverScreen, { entry = p1.entry, layout = p1.layout }) elseif Name == "Choice" then TypedReactModule.createElement(FoundationModule.Button, {
		text = "Choose",
		testId = "ChoiceAction",
		onActivated = function() end
	}) elseif Name == "SheetPick" then TypedReactModule.createElement(SheetPickScreen, { entry = p1.entry, layout = p1.layout }) elseif Name == "SheetChoice" then TypedReactModule.createElement(FoundationModule.Button, {
		text = "Choose",
		testId = "SheetChoiceAction",
		onActivated = function() end
	}) elseif Name == "Gate" then TypedReactModule.createElement(FoundationModule.Button, {
		text = "Continue",
		testId = "GateAction",
		onActivated = function() end
	}) else TypedReactModule.createElement("TextLabel", {
		Text = `{Name} {p1.entry.routeParameters.trigger or ""}`,
		Size = UDim2.fromOffset(100, 40),
		[TypedReactModule.Tag] = `data-testid=Screen-{Name}`
	})
end

local function setup()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CoreGui (copy), List (copy), TypedReactModule (copy), Screen (copy), AppShellRootModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), SettleEntriesModule (copy), v2 (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1180, 820) }, {
		createTransientRequests = CreateTransientRequestsModule,
		localeTables = {
			["en-us"] = {
				["CommonUI.Controls.Action.Confirm"] = "Confirm",
				["CommonUI.Controls.Action.Cancel"] = "Cancel",
				RemoveTitle = "Remove badge?",
				RemoveBody = "It leaves your profile.",
				InviteTitle = "Invite friends"
			}
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = CreateChromeLayoutStoreModule(),
		safeArea = SignalsModule.createSignal({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	local FoundationOverlay = Instance.new("ScreenGui")
	FoundationOverlay.Name = "FoundationOverlay"
	FoundationOverlay.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	FoundationOverlay.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy), FoundationOverlay (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		FoundationOverlay:Destroy()
	end)
	local PageActivations = { count = 0 }
	
	local function renderEntry(Entry)
		-- upvalues: TypedReactModule (upval), Screen (upval), RootLayoutModule (copy), PageActivations (copy)
		return TypedReactModule.createElement(Screen, {
			entry = Entry,
			layout = RootLayoutModule,
			pageActivations = PageActivations
		})
	end
	
	return {
		host = CallbackResult,
		shell = AppShellModule,
		layout = RootLayoutModule,
		overlay = FoundationOverlay,
		pageActivations = PageActivations,
		render = function()
			-- upvalues: TypedReactModule (upval), AppShellRootModule (upval), RootLayoutModule (copy), renderEntry (copy), ReactTestingLibraryModule (upval), FoundationModule (upval), FoundationOverlay (copy), OverlayStyleLinkModule (upval), SettleEntriesModule (upval), v2 (upval)
			local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {
				overlayGui = FoundationOverlay,
				preferences = { reducedMotion = true }
			}, {
				OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = FoundationOverlay }),
				Root = TypedReactModule.createElement(AppShellRootModule, {
					layout = RootLayoutModule,
					renderEntry = renderEntry,
					affixedLayer = TypedReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 1),
						[TypedReactModule.Tag] = "data-testid=Chrome"
					})
				})
			}))
			SettleEntriesModule(RootLayoutModule, v2)
			
			return RenderResult
		end
	}
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return ReactTestingLibraryModule.within(p1.overlay)
end

local _ = function()
	return { confirm = 0, cancel = 0, dismiss = 0 }
end

local function dataDialog(Calls, p1)
	-- upvalues: FoundationModule (copy)
	local config = {
		title = "RemoveTitle",
		body = "RemoveBody",
		actions = {
			{
				text = "CommonUI.Controls.Action.Confirm",
				variant = FoundationModule.Enums.ButtonVariant.Emphasis,
				onActivated = function()
					-- upvalues: Calls (copy)
					Calls.confirm += 1
				end
			},
			{
				text = "CommonUI.Controls.Action.Cancel",
				variant = FoundationModule.Enums.ButtonVariant.Standard,
				onActivated = function()
					-- upvalues: Calls (copy)
					Calls.cancel += 1
				end
			}
		},
		onDismiss = function()
			-- upvalues: Calls (copy)
			Calls.dismiss += 1
		end
	}
	local P12 = p1 or {}
	for i, value in P12 do
		config[i] = value
	end
	return config
end

local _ = function(p2, p3)
	-- upvalues: ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy)
	local ShowDialogResult = nil
	ReactTestingLibraryModule.act(function()
		-- upvalues: ShowDialogResult (ref), p2 (copy), p3 (copy)
		ShowDialogResult = p2.host.showDialog(p3)
	end)
	DeliverSignalsModule()
	ReactTestingLibraryModule.act(function() end)
	SettleEntriesModule(p2.layout, v2)
	
	return ShowDialogResult
end

local _ = function(p2)
	-- upvalues: ReactTestingLibraryModule (copy), DeliverSignalsModule (copy)
	ReactTestingLibraryModule.act(function()
		-- upvalues: p2 (copy)
		p2()
	end)
	DeliverSignalsModule()
	ReactTestingLibraryModule.act(function() end)
end

local _ = function(p2): boolean
	-- upvalues: ReactTestingLibraryModule (copy), DeliverSignalsModule (copy)
	local HandleBackButtonResult = false
	ReactTestingLibraryModule.act(function()
		-- upvalues: HandleBackButtonResult (ref), p2 (copy)
		HandleBackButtonResult = p2.shell.commands.handleBackButton()
	end)
	DeliverSignalsModule()
	ReactTestingLibraryModule.act(function() end)
	
	return HandleBackButtonResult
end

local _ = function(p2, p3)
	if p3 then
		local AppLayerResult = p2.shell.appLayer(false)
		
		return AppLayerResult[#AppLayerResult].entry.key
	else
		local Transients = p2.shell.state.activeContext(false).transients
		
		return Transients[#Transients].key
	end
end

local list = {
	{ name = "context layer", isAppWide = false },
	{ name = "app layer", isAppWide = true }
}
DescribeFunction("TransientLayer: full window", function()
	-- upvalues: list (copy), ItFunction (copy), setup (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy), Callback1 (copy)
	for _, value in list do
		ItFunction(`draws a {value.name} Dialog and Sheet in Foundation's overlay, outside the Shell frame and the chrome`, function()
			-- upvalues: setup (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local RenderResult = SetupResult.render()
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy), value (upval)
				SetupResult.host.showSheet("Share", nil, { isAppWide = value.isAppWide })
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local config = { route = "Notice", isAppWide = value.isAppWide }
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
				ShowDialogResult = SetupResult.host.showDialog(config)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			local Shell = RenderResult.container:FindFirstChild("Shell", true)
			
			for _, Object in {
				ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("ShareSheet--center-sheet-container"),
				ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NoticeDialog--backdrop"),
				ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("Screen-Notice")
			} do
				ExpectFunction(Object:IsDescendantOf(SetupResult.overlay)).toBe(true)
				ExpectFunction(Object:IsDescendantOf(Shell)).toBe(false)
			end
			ExpectFunction(RenderResult.getByTestId("Chrome"):IsDescendantOf(Shell)).toBe(true)
		end)
		ItFunction(`draws a {value.name} Dialog's backdrop full bleed, and it absorbs input`, function()
			-- upvalues: setup (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval), Callback1 (upval)
			local SetupResult = setup()
			local RenderResult = SetupResult.render()
			local config = { route = "Notice", isAppWide = value.isAppWide }
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
				ShowDialogResult = SetupResult.host.showDialog(config)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			local NoticeDialogBackdropByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NoticeDialog--backdrop")
			ExpectFunction(NoticeDialogBackdropByTestId.Size.X.Scale > 1).toBe(true)
			ExpectFunction(NoticeDialogBackdropByTestId.Size.Y.Scale > 1).toBe(true)
			ExpectFunction(function()
				-- upvalues: Callback1 (upval), RenderResult (copy)
				Callback1(RenderResult.getByTestId("PageButton"))
			end).toThrow("obscured by another clickable GuiObject")
			ExpectFunction(SetupResult.pageActivations.count).toBe(0)
		end)
	end
end)
DescribeFunction("TransientLayer: layers", function()
	-- upvalues: ItFunction (copy), setup (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy), dataDialog (copy), Tbl (copy), list (copy), CountNodesModule (copy)
	ItFunction("discards a page-owned Dialog and Sheet on Screen Switching and keeps app-wide ones (SPA-032)", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSheet("Share")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local config = { route = "Notice" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("ShareSheet--center-sheet-container")).never.toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Games")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-Share")).toBeNil()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-Notice")).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSheet("Share", nil, { isAppWide = true })
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local config1 = { route = "Invite" }
		local ShowDialogResult1 = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult1 (ref), SetupResult (copy), config1 (copy)
			ShowDialogResult1 = SetupResult.host.showDialog(config1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Home")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("TransientBody-Share")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("TransientBody-Invite")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("TransientBody-Invite").Interactable).toBe(true)
	end)
	ItFunction("restores the page on Screen Switching back without its page-owned Dialog and Sheet (Q1)", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSheet("Share")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local config = { route = "Notice" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Games")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Home")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Details")
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(RenderResult.getByTestId("Surface-Details").Visible).toBe(true)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-Share")).toBeNil()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-Notice")).toBeNil()
	end)
	ItFunction("draws the app layer's Dialog over a context Sheet, both mounted (NAV-041)", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), dataDialog (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local DataDialogResult = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { isAppWide = true })
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
			ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("ShareSheet--center-sheet-container")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-dialog--backdrop")).toBeDefined()
	end)
	ItFunction("does not re-render the mounted page when a transient opens or closes in either layer", function()
		-- upvalues: setup (upval), Tbl (upval), ExpectFunction (upval), list (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), dataDialog (upval)
		local SetupResult = setup()
		SetupResult.render()
		local Home = Tbl.Home
		ExpectFunction(Home).never.toBeNil()
		
		for _, value in list do
			local Share = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: Share (ref), SetupResult (copy), value (copy)
				Share = SetupResult.host.showSheet("Share", nil, { isAppWide = value.isAppWide })
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local config = { route = "Notice", isAppWide = value.isAppWide }
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
				ShowDialogResult = SetupResult.host.showDialog(config)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			local ShowDialogResult1 = ShowDialogResult
			local DataDialogResult = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { isAppWide = value.isAppWide })
			local ShowDialogResult2 = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult2 (ref), SetupResult (copy), DataDialogResult (copy)
				ShowDialogResult2 = SetupResult.host.showDialog(DataDialogResult)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			local ShowDialogResult3 = ShowDialogResult2
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult3 (copy)
				ShowDialogResult3()
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult1 (copy)
				ShowDialogResult1()
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local Share1 = Share
			ReactTestingLibraryModule.act(function()
				-- upvalues: Share1 (copy)
				Share1()
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
		end
		ExpectFunction(Tbl.Home).toBe(Home)
	end)
	ItFunction("SHOULD cost at most lua-apps' 1 render and 1 effect per overlay change (open and close counted apart), and mount no modal while closed", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Tbl (upval), CountNodesModule (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval)
		local SetupResult = setup()
		SetupResult.render()
		ExpectFunction(Tbl.Notice or 0).toBeLessThanOrEqual(1)
		local v4 = nil
		local Home = Tbl.Home
		ExpectFunction(CountNodesModule(function()
			-- upvalues: v4 (ref), SetupResult (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval)
			local config = { route = "Notice", isAppWide = true }
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
				ShowDialogResult = SetupResult.host.showDialog(config)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			v4 = ShowDialogResult
		end).effects).toBeLessThanOrEqual(1)
		ExpectFunction(Tbl.Home - Home).toBeLessThanOrEqual(1)
		local Home1 = Tbl.Home
		ExpectFunction(CountNodesModule(function()
			-- upvalues: v4 (ref), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval)
			local v5 = v4
			ReactTestingLibraryModule.act(function()
				-- upvalues: v5 (copy)
				v5()
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
		end).effects).toBeLessThanOrEqual(1)
		ExpectFunction(Tbl.Home - Home1).toBeLessThanOrEqual(1)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-Notice")).toBeNil()
	end)
end)
DescribeFunction("DataDialog", function()
	-- upvalues: list (copy), ItFunction (copy), setup (copy), dataDialog (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy), Callback1 (copy)
	for _, value in list do
		ItFunction(`draws a {value.name} DataDialog as Foundation Dialog: title, body, then its actions in order`, function()
			-- upvalues: setup (upval), dataDialog (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.render()
			local DataDialogResult = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { isAppWide = value.isAppWide })
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
				ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
			ExpectFunction(WithinResult.getByText("Remove badge?"):IsDescendantOf(WithinResult.getByTestId("--foundation-dialog--title"))).toBe(true)
			ExpectFunction(WithinResult.getByText("It leaves your profile.")).toBeDefined()
			local FoundationDialogActionsByTestId = WithinResult.getByTestId("--foundation-dialog--actions")
			local ConfirmByText = WithinResult.getByText("Confirm")
			local CancelByText = WithinResult.getByText("Cancel")
			ExpectFunction(ConfirmByText:IsDescendantOf(FoundationDialogActionsByTestId)).toBe(true)
			ExpectFunction(CancelByText:IsDescendantOf(FoundationDialogActionsByTestId)).toBe(true)
			ExpectFunction(ConfirmByText.Parent.Name).toBe("1-Confirm")
			ExpectFunction(CancelByText.Parent.Name).toBe("2-Cancel")
		end)
		ItFunction(`reports a {value.name} DataDialog's first action as its default focus frame`, function()
			-- upvalues: setup (upval), dataDialog (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.render()
			local DataDialogResult = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { isAppWide = value.isAppWide })
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
				ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			local ShowDialogResult1 = ShowDialogResult
			local Key = nil
			
			if value.isAppWide then
				local AppLayerResult = SetupResult.shell.appLayer(false)
				Key = AppLayerResult[#AppLayerResult].entry.key
			else
				local Transients = SetupResult.shell.state.activeContext(false).transients
				Key = Transients[#Transients].key
			end
			local DefaultsResultEntry = SetupResult.layout.focusFrames.defaults(false)[Key]
			ExpectFunction(DefaultsResultEntry).never.toBeNil()
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Confirm"):IsDescendantOf(DefaultsResultEntry)).toBe(true)
			local EntriesResultEntry = SetupResult.layout.focusFrames.entries(false)[Key]
			ExpectFunction(EntriesResultEntry).never.toBeNil()
			ExpectFunction(DefaultsResultEntry:IsDescendantOf(EntriesResultEntry)).toBe(true)
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult1 (copy)
				ShowDialogResult1()
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			ExpectFunction(SetupResult.layout.focusFrames.defaults(false)[Key]).toBeNil()
			ExpectFunction(SetupResult.layout.focusFrames.entries(false)[Key]).toBeNil()
		end)
	end
	ItFunction("renders one action, and the caller's texts raw when isLocalized", function()
		-- upvalues: setup (upval), dataDialog (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local DataDialogResult = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, {
			title = "Badge removed",
			body = "Done.",
			isLocalized = true,
			actions = {
				{
					text = "Close",
					onActivated = function() end
				}
			}
		})
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
			ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByText("Badge removed")).toBeDefined()
		ExpectFunction(WithinResult.getByText("Close")).toBeDefined()
		ExpectFunction(WithinResult.queryByText("Confirm")).toBeNil()
	end)
	ItFunction("draws a route Dialog's held title, media and actions, the first action its default focus", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { route = "RichContent" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByText("Server title")).toBeDefined()
		ExpectFunction(WithinResult.getByText("Secondary")).toBeDefined()
		local Transients = SetupResult.shell.state.activeContext(false).transients
		local DefaultsResultEntry = SetupResult.layout.focusFrames.defaults(false)[Transients[#Transients].key]
		ExpectFunction(DefaultsResultEntry).never.toBeNil()
		ExpectFunction(WithinResult.getByText("Primary"):IsDescendantOf(DefaultsResultEntry)).toBe(true)
	end)
	ItFunction("calls each action's onActivated (C-DIALOG-017)", function()
		-- upvalues: setup (upval), dataDialog (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), Callback1 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { confirm = 0, cancel = 0, dismiss = 0 }
		local DataDialogResult = dataDialog(config, { isAppWide = true })
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
			ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Confirm").Parent)
		ExpectFunction(config.confirm).toBe(1)
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Cancel").Parent)
		ExpectFunction(config.cancel).toBe(1)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByText("Remove badge?")).never.toBeNil()
	end)
	ItFunction("runs onDismiss on Back; the X shows only with showCloseButton and runs onDismiss", function()
		-- upvalues: setup (upval), dataDialog (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { confirm = 0, cancel = 0, dismiss = 0 }
		local DataDialogResult = dataDialog(config, { isAppWide = true })
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
			ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local ShowDialogResult1 = ShowDialogResult
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-dialog--close-affordance")).toBeNil()
		local HandleBackButtonResult = false
		ReactTestingLibraryModule.act(function()
			-- upvalues: HandleBackButtonResult (ref), SetupResult (copy)
			HandleBackButtonResult = SetupResult.shell.commands.handleBackButton()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(HandleBackButtonResult).toBe(true)
		ExpectFunction(config.dismiss).toBe(1)
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult1 (copy)
			ShowDialogResult1()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local DataDialogResult1 = dataDialog(config, { showCloseButton = true })
		local ShowDialogResult2 = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult2 (ref), SetupResult (copy), DataDialogResult1 (copy)
			ShowDialogResult2 = SetupResult.host.showDialog(DataDialogResult1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-dialog--close-affordance"))
		ExpectFunction(config.dismiss).toBe(2)
		ExpectFunction(config.cancel).toBe(0)
	end)
	ItFunction("draws a gate's X when the caller passes showCloseButton; Back is consumed and leaves it open", function()
		-- upvalues: setup (upval), dataDialog (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { confirm = 0, cancel = 0, dismiss = 0 }
		local DataDialogResult = dataDialog(config, { isDismissible = false, showCloseButton = true })
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
			ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-dialog--close-affordance")).toBeDefined()
		local HandleBackButtonResult = false
		ReactTestingLibraryModule.act(function()
			-- upvalues: HandleBackButtonResult (ref), SetupResult (copy)
			HandleBackButtonResult = SetupResult.shell.commands.handleBackButton()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(HandleBackButtonResult).toBe(true)
		ExpectFunction(config.dismiss).toBe(0)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByText("Remove badge?")).never.toBeNil()
	end)
	ItFunction("draws a gate with no X without showCloseButton", function()
		-- upvalues: setup (upval), dataDialog (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local DataDialogResult = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { isDismissible = false })
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
			ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-dialog--close-affordance")).toBeNil()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-dialog--backdrop")).toBeDefined()
	end)
	ItFunction("shows an entry queued behind a gate once the gate's owner closes it (NAV-039)", function()
		-- upvalues: setup (upval), dataDialog (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local DataDialogResult = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { isDismissible = false })
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
			ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local ShowDialogResult1 = ShowDialogResult
		local DataDialogResult1 = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { title = "Next", isLocalized = true, isAppWide = true })
		local ShowDialogResult2 = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult2 (ref), SetupResult (copy), DataDialogResult1 (copy)
			ShowDialogResult2 = SetupResult.host.showDialog(DataDialogResult1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByText("Next")).toBeNil()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Remove badge?")).toBeDefined()
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult1 (copy)
			ShowDialogResult1()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Next")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByText("Remove badge?")).toBeNil()
	end)
end)
DescribeFunction("TransientLayer: Sheet X", function()
	-- upvalues: list (copy), ItFunction (copy), setup (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy), Callback1 (copy)
	for _, value in list do
		ItFunction(`closes a {value.name} Sheet from host.showSheet when its X is pressed, and unmounts its body`, function()
			-- upvalues: setup (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval), Callback1 (upval)
			local SetupResult = setup()
			SetupResult.render()
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy), value (upval)
				SetupResult.host.showSheet("SheetChoice", nil, { isAppWide = value.isAppWide })
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SheetChoiceAction")).toBeDefined()
			Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SheetChoiceSheet--header--close-affordance"))
			SettleEntriesModule(SetupResult.layout, v2)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SheetChoiceAction")).toBeNil()
			
			if value.isAppWide then
				ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(0)
				
				return
			else
				ExpectFunction(#SetupResult.shell.state.activeContext(false).transients).toBe(0)
			end
		end)
	end
	ItFunction("closes a routed Sheet (navigate) when its X is pressed", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.render()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("SheetChoice")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SheetChoiceAction")).toBeDefined()
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SheetChoiceSheet--header--close-affordance"))
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SheetChoiceAction")).toBeNil()
	end)
end)
DescribeFunction("routed app-wide modal", function()
	-- upvalues: ItFunction (copy), setup (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy), Callback1 (copy), List (copy), InstallFunction (copy), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerFunction (copy), CreateShellFocusModule (copy), SignalsModule (copy)
	ItFunction("draws the route's screen, parameters and title in a Dialog; its own goBack closes it", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = {
			route = "Invite",
			routeParameters = { trigger = "GameDetailsMoreMenu" }
		}
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByTestId("Screen-Invite"):IsDescendantOf(WithinResult.getByTestId("InviteDialog--content"))).toBe(true)
		ExpectFunction(WithinResult.getByTestId("Screen-Invite").Text).toBe("Invite GameDetailsMoreMenu")
		ExpectFunction(WithinResult.getByText("Invite friends")).toBeDefined()
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(1)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.goBack()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(WithinResult.queryByTestId("TransientBody-Invite")).toBeNil()
	end)
	ItFunction("closes on the X and on the backdrop press", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), Callback1 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { route = "Invite" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("InviteDialog--close-affordance"))
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-Invite")).toBeNil()
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(0)
		local config1 = { route = "Invite" }
		local ShowDialogResult1 = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult1 (ref), SetupResult (copy), config1 (copy)
			ShowDialogResult1 = SetupResult.host.showDialog(config1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		SetupResult.overlay:FindFirstChild("DialogInner", true).Visible = false
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("InviteDialog--backdrop"))
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(0)
	end)
	ItFunction("runs the entry's dismiss handler on the X, the backdrop and Back, unless a back handler consumes Back (C-DIALOG-011)", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), List (upval), Callback1 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local Count = 0
		
		local function open()
			-- upvalues: SetupResult (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), List (upval), Count (ref)
			local config = { route = "Invite" }
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
				ShowDialogResult = SetupResult.host.showDialog(config)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			table.insert(List, SetupResult.shell.state.setDismissHandler(SetupResult.shell.appLayer(false)[1].entry.key, function()
				-- upvalues: Count (upval)
				Count += 1
			end))
		end
		
		open()
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("InviteDialog--close-affordance"))
		ExpectFunction(Count).toBe(1)
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(0)
		open()
		SetupResult.overlay:FindFirstChild("DialogInner", true).Visible = false
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("InviteDialog--backdrop"))
		ExpectFunction(Count).toBe(2)
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(0)
		open()
		local HandleBackButtonResult = false
		ReactTestingLibraryModule.act(function()
			-- upvalues: HandleBackButtonResult (ref), SetupResult (copy)
			HandleBackButtonResult = SetupResult.shell.commands.handleBackButton()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(HandleBackButtonResult).toBe(true)
		ExpectFunction(Count).toBe(3)
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(0)
		open()
		table.insert(List, SetupResult.shell.state.setBackHandler(SetupResult.shell.appLayer(false)[1].entry.key, function(): boolean
			return true
		end))
		local HandleBackButtonResult1 = false
		ReactTestingLibraryModule.act(function()
			-- upvalues: HandleBackButtonResult1 (ref), SetupResult (copy)
			HandleBackButtonResult1 = SetupResult.shell.commands.handleBackButton()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(HandleBackButtonResult1).toBe(true)
		ExpectFunction(Count).toBe(3)
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(1)
	end)
	ItFunction("closes on system back, B and Escape (the one Back chain); takes focus and returns it to the opener", function()
		-- upvalues: setup (upval), InstallFunction (upval), CreateFakeEngineInterfaceModule (upval), CreateFocusManagerFunction (upval), CreateShellFocusModule (upval), SignalsModule (upval), List (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local InstallResult = InstallFunction()
		InstallResult.setLastInputMode("Focus")
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		local FocusManager = CreateFocusManagerFunction({
			coreGui = FakeEngineInterfaceModule,
			playerGui = CreateFakeEngineInterfaceModule(),
			inputStore = InstallResult,
			clock = SetupResult.host.clock,
			onExperienceLeave = SetupResult.host.lifecycle.onExperienceLeave
		})
		local ShellFocusModule = CreateShellFocusModule({
			layout = SetupResult.layout,
			manager = FocusManager,
			inputStore = InstallResult,
			navigationBarShown = SignalsModule.createSignal(false)
		})
		table.insert(List, function()
			-- upvalues: ShellFocusModule (copy), FocusManager (copy)
			ShellFocusModule.destroy()
			FocusManager.destroy()
		end)
		local RenderResult = SetupResult.render()
		
		local function _()
			-- upvalues: SetupResult (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval)
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (upval)
				SetupResult.host.advance(0.1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
		end
		
		local config = { route = "Invite" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local HandleBackButtonResult = false
		ReactTestingLibraryModule.act(function()
			-- upvalues: HandleBackButtonResult (ref), SetupResult (copy)
			HandleBackButtonResult = SetupResult.shell.commands.handleBackButton()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(HandleBackButtonResult).toBe(true)
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(0)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local PageButtonByTestId = RenderResult.getByTestId("PageButton")
		
		for _, value in { Enum.KeyCode.ButtonB, Enum.KeyCode.Escape } do
			FakeEngineInterfaceModule.setSelection(PageButtonByTestId)
			DeliverSignalsModule()
			local config1 = { route = "Invite" }
			local ShowDialogResult1 = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult1 (ref), SetupResult (copy), config1 (copy)
				ShowDialogResult1 = SetupResult.host.showDialog(config1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local Selection = FakeEngineInterfaceModule.getSelection()
			ExpectFunction(Selection).never.toBeNil()
			ExpectFunction(Selection:IsDescendantOf(SetupResult.overlay)).toBe(true)
			ReactTestingLibraryModule.act(function()
				-- upvalues: FakeEngineInterfaceModule (copy), value (copy), DeliverSignalsModule (upval)
				FakeEngineInterfaceModule.press(value)
				DeliverSignalsModule()
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(0)
			ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(PageButtonByTestId)
		end
	end)
	ItFunction("registers the Dialog's frame as the entry's focus frame and releases it on close", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { route = "Invite" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local ShowDialogResult1 = ShowDialogResult
		local AppLayerResult = SetupResult.shell.appLayer(false)
		local Key = AppLayerResult[#AppLayerResult].entry.key
		local EntriesResultEntry = SetupResult.layout.focusFrames.entries(false)[Key]
		ExpectFunction(EntriesResultEntry).never.toBeNil()
		ExpectFunction(EntriesResultEntry:IsDescendantOf(SetupResult.overlay)).toBe(true)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("Screen-Invite"):IsDescendantOf(EntriesResultEntry)).toBe(true)
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult1 (copy)
			ShowDialogResult1()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(SetupResult.layout.focusFrames.entries(false)[Key]).toBeNil()
	end)
end)
DescribeFunction("TransientLayer: gate across a tab switch", function()
	-- upvalues: ItFunction (copy), setup (copy), InstallFunction (copy), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerFunction (copy), CreateShellFocusModule (copy), SignalsModule (copy), List (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy)
	ItFunction("stays mounted, Interactable and focused, and consumes Back, after navigate to another root", function()
		-- upvalues: setup (upval), InstallFunction (upval), CreateFakeEngineInterfaceModule (upval), CreateFocusManagerFunction (upval), CreateShellFocusModule (upval), SignalsModule (upval), List (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local InstallResult = InstallFunction()
		InstallResult.setLastInputMode("Focus")
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		local FocusManager = CreateFocusManagerFunction({
			coreGui = FakeEngineInterfaceModule,
			playerGui = CreateFakeEngineInterfaceModule(),
			inputStore = InstallResult,
			clock = SetupResult.host.clock,
			onExperienceLeave = SetupResult.host.lifecycle.onExperienceLeave
		})
		local ShellFocusModule = CreateShellFocusModule({
			layout = SetupResult.layout,
			manager = FocusManager,
			inputStore = InstallResult,
			navigationBarShown = SignalsModule.createSignal(false)
		})
		table.insert(List, function()
			-- upvalues: ShellFocusModule (copy), FocusManager (copy)
			ShellFocusModule.destroy()
			FocusManager.destroy()
		end)
		SetupResult.render()
		local config = { route = "Gate" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local AppLayerResult = SetupResult.shell.appLayer(false)
		local Key = AppLayerResult[#AppLayerResult].entry.key
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.navigation.navigate("Games")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByTestId("TransientBody-Gate").Interactable).toBe(true)
		local EntriesResultEntry = SetupResult.layout.focusFrames.entries(false)[Key]
		ExpectFunction(EntriesResultEntry).never.toBeNil()
		local Selection = FakeEngineInterfaceModule.getSelection()
		ExpectFunction(Selection).never.toBeNil()
		ExpectFunction(Selection == EntriesResultEntry or Selection:IsDescendantOf(EntriesResultEntry)).toBe(true)
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(1)
		local HandleBackButtonResult = false
		ReactTestingLibraryModule.act(function()
			-- upvalues: HandleBackButtonResult (ref), SetupResult (copy)
			HandleBackButtonResult = SetupResult.shell.commands.handleBackButton()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(HandleBackButtonResult).toBe(true)
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(1)
		ExpectFunction(WithinResult.getByTestId("TransientBody-Gate")).never.toBeNil()
	end)
end)

local function withShellFocus(p2, p3, p4, Clears)
	-- upvalues: InstallFunction (copy), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerFunction (copy), CreateShellFocusModule (copy), SignalsModule (copy), v3 (ref), List (copy)
	local InstallResult = InstallFunction()
	
	if p3 == "Directional" then
		InstallResult.setPreferredInput("Directional")
		InstallResult.setLastInput("Directional")
	end
	InstallResult.setLastInputMode(if p3 == "Cursor" then "Cursor" else "Focus")
	p2.input = InstallResult
	local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule({
		guiService = if p4 then game:GetService("GuiService") else nil,
		shouldClearRemovedSelection = Clears
	})
	local FocusManager = CreateFocusManagerFunction({
		coreGui = FakeEngineInterfaceModule,
		playerGui = CreateFakeEngineInterfaceModule(),
		inputStore = InstallResult,
		clock = p2.host.clock,
		onExperienceLeave = p2.host.lifecycle.onExperienceLeave
	})
	local ShellFocusModule = CreateShellFocusModule({
		layout = p2.layout,
		manager = FocusManager,
		inputStore = InstallResult,
		navigationBarShown = SignalsModule.createSignal(false)
	})
	v3 = FocusManager
	table.insert(List, function()
		-- upvalues: v3 (upval), ShellFocusModule (copy), FocusManager (copy), FakeEngineInterfaceModule (copy)
		v3 = nil
		ShellFocusModule.destroy()
		FocusManager.destroy()
		FakeEngineInterfaceModule.destroy()
	end)
	
	return FakeEngineInterfaceModule
end

DescribeFunction("TransientLayer: focus on show", function()
	-- upvalues: dataDialog (copy), ItFunction (copy), setup (copy), withShellFocus (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), RecordSelectionsModule (copy), List (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy)
	local list = {
		{
			name = "DataDialog",
			request = function()
				-- upvalues: dataDialog (upval)
				return (dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }))
			end
		},
		{
			name = "route Dialog",
			request = function()
				return { route = "Notice" }
			end
		}
	}
	
	for _, value in { "Focus", "Directional" } do
		for _, value1 in list do
			ItFunction(`{value}: from show to settle, every selection is inside the {value1.name}'s frame, the first at show`, function()
				-- upvalues: setup (upval), withShellFocus (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), value1 (copy), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
				local SetupResult = setup()
				local WithShellFocusResult = withShellFocus(SetupResult, value)
				local PageButtonByTestId = SetupResult.render().getByTestId("PageButton")
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				WithShellFocusResult.setSelection(PageButtonByTestId)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(WithShellFocusResult, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				local RequestResult = value1.request()
				local ShowDialogResult = nil
				ReactTestingLibraryModule.act(function()
					-- upvalues: ShowDialogResult (ref), SetupResult (copy), RequestResult (copy)
					ShowDialogResult = SetupResult.host.showDialog(RequestResult)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				SettleEntriesModule(SetupResult.layout, v2)
				local Transients = SetupResult.shell.state.activeContext(false).transients
				local Key = Transients[#Transients].key
				
				for _ = 1, 10 do
					ReactTestingLibraryModule.act(function()
						-- upvalues: SetupResult (copy)
						SetupResult.host.advance(0.1)
					end)
					DeliverSignalsModule()
					ReactTestingLibraryModule.act(function() end)
				end
				RecordSelectionsModuleResult.stop()
				local EntriesResultEntry = SetupResult.layout.focusFrames.entries(false)[Key]
				ExpectFunction(EntriesResultEntry).never.toBeNil()
				local List1 = {}
				local InsideNames = {}
				
				for _, value2 in RecordSelectionsModuleResult.log do
					local Selection = value2.selection
					table.insert(List1, `{string.format("%.1f", value2.at)}s {if Selection == nil then "nil" elseif Selection == PageButtonByTestId then "opener" elseif Selection == EntriesResultEntry or Selection:IsDescendantOf(EntriesResultEntry) then "inside" else Selection:GetFullName()}`)
					table.insert(InsideNames, `{if #InsideNames == 0 then "0.0" else string.format("%.1f", value2.at)}s inside`)
				end
				ExpectFunction(#List1).toBeGreaterThan(0)
				ExpectFunction(List1).toEqual(InsideNames)
			end)
		end
	end
end)
DescribeFunction("TransientLayer: Dialog default target (C-DIALOG-013)", function()
	-- upvalues: ReactTestingLibraryModule (copy), dataDialog (copy), ItFunction (copy), setup (copy), withShellFocus (copy), DeliverSignalsModule (copy), RecordSelectionsModule (copy), List (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy)
	local list = {
		{
			name = "route Dialog",
			closeTestId = "ChoiceDialog--close-affordance",
			request = function()
				return { route = "Choice" }
			end,
			action = function(p2)
				-- upvalues: ReactTestingLibraryModule (upval)
				return (ReactTestingLibraryModule.within(p2.overlay).getByTestId("ChoiceAction"))
			end
		},
		{
			name = "DataDialog (first action)",
			closeTestId = "--foundation-dialog--close-affordance",
			request = function()
				-- upvalues: dataDialog (upval)
				return (dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { showCloseButton = true }))
			end,
			action = function(p2)
				-- upvalues: ReactTestingLibraryModule (upval)
				return (ReactTestingLibraryModule.within(p2.overlay).getByText("Confirm"):FindFirstAncestorWhichIsA("GuiButton"))
			end
		}
	}
	
	for _, value in { "Focus", "Directional" } do
		for _, value1 in list do
			ItFunction(`{value}: a {value1.name}'s first selection is its default action, never the close affordance`, function()
				-- upvalues: setup (upval), withShellFocus (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), value1 (copy), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
				local SetupResult = setup()
				local WithShellFocusResult = withShellFocus(SetupResult, value)
				local PageButtonByTestId = SetupResult.render().getByTestId("PageButton")
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				WithShellFocusResult.setSelection(PageButtonByTestId)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(WithShellFocusResult, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				local RequestResult = value1.request()
				local ShowDialogResult = nil
				ReactTestingLibraryModule.act(function()
					-- upvalues: ShowDialogResult (ref), SetupResult (copy), RequestResult (copy)
					ShowDialogResult = SetupResult.host.showDialog(RequestResult)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				SettleEntriesModule(SetupResult.layout, v2)
				
				for _ = 1, 10 do
					ReactTestingLibraryModule.act(function()
						-- upvalues: SetupResult (copy)
						SetupResult.host.advance(0.1)
					end)
					DeliverSignalsModule()
					ReactTestingLibraryModule.act(function() end)
				end
				RecordSelectionsModuleResult.stop()
				local ActionResult = value1.action(SetupResult)
				local QueryByTestIdResult = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId(value1.closeTestId)
				local List1 = {}
				
				for _, value2 in RecordSelectionsModuleResult.log do
					local Selection = value2.selection
					table.insert(List1, if Selection == nil then "nil" elseif Selection == ActionResult then "action" elseif QueryByTestIdResult and (Selection == QueryByTestIdResult or Selection:IsDescendantOf(QueryByTestIdResult)) then "close" else Selection:GetFullName())
				end
				ExpectFunction(List1[1]).toBe("action")
				ExpectFunction(table.find(List1, "close")).toBeNil()
				ExpectFunction(WithShellFocusResult.getSelection()).toBe(ActionResult)
			end)
		end
	end
end)

local _ = function(p2)
	for _, value in p2.log do
		if value.selection ~= nil then
			return value.selection
		end
	end
	return nil
end

DescribeFunction("TransientLayer: Sheet default target", function()
	-- upvalues: list (copy), ItFunction (copy), setup (copy), withShellFocus (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), RecordSelectionsModule (copy), List (copy), ExpectFunction (copy)
	for _, value in { "Focus", "Directional" } do
		for _, value1 in list do
			ItFunction(`{value}: a {value1.name} Sheet's first selection is a body control, never its frame or close control`, function()
				-- upvalues: setup (upval), withShellFocus (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), value1 (copy), ExpectFunction (upval)
				local SetupResult = setup()
				local WithShellFocusResult = withShellFocus(SetupResult, value)
				local PageButtonByTestId = SetupResult.render().getByTestId("PageButton")
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				WithShellFocusResult.setSelection(PageButtonByTestId)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(WithShellFocusResult, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy), value1 (upval)
					SetupResult.host.showSheet("SheetChoice", nil, { isAppWide = value1.isAppWide })
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				
				for _ = 1, 10 do
					ReactTestingLibraryModule.act(function()
						-- upvalues: SetupResult (copy)
						SetupResult.host.advance(0.1)
					end)
					DeliverSignalsModule()
					ReactTestingLibraryModule.act(function() end)
				end
				RecordSelectionsModuleResult.stop()
				local SheetChoiceActionByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SheetChoiceAction")
				local Selection = nil
				
				for _, value2 in RecordSelectionsModuleResult.log do
					if value2.selection ~= nil then
						Selection = value2.selection
						break
					end
				end
				ExpectFunction(Selection).toBe(SheetChoiceActionByTestId)
				ExpectFunction(WithShellFocusResult.getSelection()).toBe(SheetChoiceActionByTestId)
			end)
		end
	end
end)
DescribeFunction("TransientLayer: Sheet screen default beats the body default", function()
	-- upvalues: ItFunction (copy), setup (copy), withShellFocus (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), RecordSelectionsModule (copy), List (copy), ExpectFunction (copy)
	for _, value in { "Focus", "Directional" } do
		ItFunction(`{value}: a Sheet whose screen declares a default takes the selection there`, function()
			-- upvalues: setup (upval), withShellFocus (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local WithShellFocusResult = withShellFocus(SetupResult, value)
			local PageButtonByTestId = SetupResult.render().getByTestId("PageButton")
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			WithShellFocusResult.setSelection(PageButtonByTestId)
			DeliverSignalsModule()
			local RecordSelectionsModuleResult = RecordSelectionsModule(WithShellFocusResult, SetupResult.host.clock)
			table.insert(List, RecordSelectionsModuleResult.stop)
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.showSheet("SheetPick")
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			
			for _ = 1, 10 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(0.1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
			end
			RecordSelectionsModuleResult.stop()
			local SheetPickSecondByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SheetPickSecond")
			local Selection = nil
			
			for _, value1 in RecordSelectionsModuleResult.log do
				if value1.selection ~= nil then
					Selection = value1.selection
					break
				end
			end
			ExpectFunction(Selection).toBe(SheetPickSecondByTestId)
			ExpectFunction(WithShellFocusResult.getSelection()).toBe(SheetPickSecondByTestId)
		end)
	end
end)
DescribeFunction("TransientLayer: Dialog entry redirect (C-DIALOG-013)", function()
	-- upvalues: ItFunction (copy), setup (copy), withShellFocus (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy)
	ItFunction("moves a selection entering a route Dialog at its X to its default action", function()
		-- upvalues: setup (upval), withShellFocus (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Focus = withShellFocus(SetupResult, "Focus", true)
		local PageButtonByTestId = SetupResult.render().getByTestId("PageButton")
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		Focus.setSelection(PageButtonByTestId)
		DeliverSignalsModule()
		local config = { route = "Choice" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local ChoiceActionByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("ChoiceAction")
		local ChoiceDialogCloseAffordanceByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("ChoiceDialog--close-affordance")
		ExpectFunction(Focus.getSelection()).toBe(ChoiceActionByTestId)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Focus (copy), DeliverSignalsModule (upval)
			Focus.setSelection(nil)
			DeliverSignalsModule()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Focus (copy), ChoiceDialogCloseAffordanceByTestId (copy), DeliverSignalsModule (upval)
			Focus.setSelection(ChoiceDialogCloseAffordanceByTestId)
			DeliverSignalsModule()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(Focus.getSelection()).toBe(ChoiceActionByTestId)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Focus (copy), ChoiceDialogCloseAffordanceByTestId (copy), DeliverSignalsModule (upval)
			Focus.setSelection(ChoiceDialogCloseAffordanceByTestId)
			DeliverSignalsModule()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(Focus.getSelection()).toBe(ChoiceDialogCloseAffordanceByTestId)
	end)
end)
DescribeFunction("TransientLayer: Dialog close affordance by input mode (Q1)", function()
	-- upvalues: dataDialog (copy), ItFunction (copy), setup (copy), withShellFocus (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy)
	for _, value in {
		{
			name = "route Dialog",
			closeTestId = "ChoiceDialog--close-affordance",
			request = function()
				return { route = "Choice" }
			end
		},
		{
			name = "DataDialog",
			closeTestId = "--foundation-dialog--close-affordance",
			request = function()
				-- upvalues: dataDialog (upval)
				return (dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { showCloseButton = true }))
			end
		}
	} do
		for _, value1 in { "Directional", "Focus", "Cursor" } do
			local IsNotDirectional = value1 ~= "Directional"
			ItFunction(`{value1}: a dismissible {value.name} {if IsNotDirectional then "draws" else "draws no"} close affordance`, function()
				-- upvalues: setup (upval), withShellFocus (upval), value1 (copy), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), IsNotDirectional (copy), ExpectFunction (upval)
				local SetupResult = setup()
				withShellFocus(SetupResult, value1)
				SetupResult.render()
				local RequestResult = value.request()
				local ShowDialogResult = nil
				ReactTestingLibraryModule.act(function()
					-- upvalues: ShowDialogResult (ref), SetupResult (copy), RequestResult (copy)
					ShowDialogResult = SetupResult.host.showDialog(RequestResult)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				SettleEntriesModule(SetupResult.layout, v2)
				local QueryByTestIdResult = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId(value.closeTestId)
				
				if IsNotDirectional then
					ExpectFunction(QueryByTestIdResult).never.toBeNil()
					
					return
				else
					ExpectFunction(QueryByTestIdResult).toBeNil()
				end
			end)
		end
	end
	ItFunction("Directional: a route Dialog with an action hides the X; one without keeps it and the X takes focus", function()
		-- upvalues: setup (upval), withShellFocus (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Directional = withShellFocus(SetupResult, "Directional")
		SetupResult.render()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local config = { route = "Choice" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("ChoiceDialog--close-affordance")).toBeNil()
		local HandleBackButtonResult = false
		ReactTestingLibraryModule.act(function()
			-- upvalues: HandleBackButtonResult (ref), SetupResult (copy)
			HandleBackButtonResult = SetupResult.shell.commands.handleBackButton()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(HandleBackButtonResult).toBe(true)
		local config1 = { route = "Notice" }
		local ShowDialogResult1 = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult1 (ref), SetupResult (copy), config1 (copy)
			ShowDialogResult1 = SetupResult.host.showDialog(config1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local NoticeDialogCloseAffordance = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NoticeDialog--close-affordance")
		ExpectFunction(NoticeDialogCloseAffordance).never.toBeNil()
		ExpectFunction(Directional.getSelection()).toBe(NoticeDialogCloseAffordance)
	end)
	ItFunction("Directional: B still closes a dismissible route Dialog and DataDialog", function()
		-- upvalues: setup (upval), withShellFocus (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval), dataDialog (upval)
		local SetupResult = setup()
		withShellFocus(SetupResult, "Directional")
		SetupResult.render()
		local config = { route = "Choice" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("ChoiceAction")).never.toBeNil()
		local HandleBackButtonResult = false
		ReactTestingLibraryModule.act(function()
			-- upvalues: HandleBackButtonResult (ref), SetupResult (copy)
			HandleBackButtonResult = SetupResult.shell.commands.handleBackButton()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(HandleBackButtonResult).toBe(true)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("ChoiceAction")).toBeNil()
		local config1 = { confirm = 0, cancel = 0, dismiss = 0 }
		local DataDialogResult = dataDialog(config1, { showCloseButton = true })
		local ShowDialogResult1 = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult1 (ref), SetupResult (copy), DataDialogResult (copy)
			ShowDialogResult1 = SetupResult.host.showDialog(DataDialogResult)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local ShowDialogResult2 = ShowDialogResult1
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-dialog--close-affordance")).toBeNil()
		local Callback = ExpectFunction
		local HandleBackButtonResult1 = false
		ReactTestingLibraryModule.act(function()
			-- upvalues: HandleBackButtonResult1 (ref), SetupResult (copy)
			HandleBackButtonResult1 = SetupResult.shell.commands.handleBackButton()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		Callback(HandleBackButtonResult1).toBe(true)
		ExpectFunction(config1.dismiss).toBe(1)
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult2 (copy)
			ShowDialogResult2()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
	end)
end)
DescribeFunction("TransientLayer: initial focus and late controls (fi1)", function()
	-- upvalues: ItFunction (copy), setup (copy), withShellFocus (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), RecordSelectionsModule (copy), List (copy), ExpectFunction (copy), SettleEntriesModule (copy), v2 (copy)
	for _, value in { "Focus", "Directional" } do
		ItFunction(`{value}: a tab's default-focus target takes the first selection after a tab press`, function()
			-- upvalues: setup (upval), withShellFocus (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local WithShellFocusResult = withShellFocus(SetupResult, value)
			local RenderResult = SetupResult.render()
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local RecordSelectionsModuleResult = RecordSelectionsModule(WithShellFocusResult, SetupResult.host.clock)
			table.insert(List, RecordSelectionsModuleResult.stop)
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.commands.navigate("Discover")
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			
			for _ = 1, 10 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(0.1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
			end
			RecordSelectionsModuleResult.stop()
			local DiscoverSecondByTestId = RenderResult.getByTestId("DiscoverSecond")
			local DiscoverFirstByTestId = RenderResult.getByTestId("DiscoverFirst")
			local v4 = false
			
			for _, value1 in RecordSelectionsModuleResult.log do
				v4 = v4 or value1.selection == DiscoverFirstByTestId
			end
			ExpectFunction(v4).toBe(false)
			ExpectFunction(WithShellFocusResult.getSelection()).toBe(DiscoverSecondByTestId)
		end)
	end
	ItFunction("Directional: a route Dialog's late action drops the X and takes the selection from it", function()
		-- upvalues: setup (upval), withShellFocus (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Directional = withShellFocus(SetupResult, "Directional")
		SetupResult.render()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local config = { route = "LateChoice" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local LateChoiceDialogCloseAffordance = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("LateChoiceDialog--close-affordance")
		ExpectFunction(LateChoiceDialogCloseAffordance).never.toBeNil()
		ExpectFunction(Directional.getSelection()).toBe(LateChoiceDialogCloseAffordance)
		
		for _ = 1, 30 do
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
		end
		local LateChoiceActionByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("LateChoiceAction")
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("LateChoiceDialog--close-affordance")).toBeNil()
		ExpectFunction(Directional.getSelection()).toBe(LateChoiceActionByTestId)
	end)
	ItFunction("Focus: a route Dialog's late action takes the selection from the X, which stays drawn", function()
		-- upvalues: setup (upval), withShellFocus (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Focus = withShellFocus(SetupResult, "Focus")
		SetupResult.render()
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local config = { route = "LateChoice" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.advance(0.1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local LateChoiceDialogCloseAffordance = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("LateChoiceDialog--close-affordance")
		ExpectFunction(LateChoiceDialogCloseAffordance).never.toBeNil()
		ExpectFunction(Focus.getSelection()).toBe(LateChoiceDialogCloseAffordance)
		
		for _ = 1, 30 do
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
		end
		local LateChoiceActionByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("LateChoiceAction")
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("LateChoiceDialog--close-affordance")).never.toBeNil()
		ExpectFunction(Focus.getSelection()).toBe(LateChoiceActionByTestId)
	end)
end)
local list1 = {
	{ name = "kept", clears = false },
	{ name = "cleared", clears = true }
}

local function describeChanges(Log, List)
	local List1 = {}
	
	for _, value in Log do
		local Selection = value.selection
		local Nil = if Selection == nil then "nil" else Selection:GetFullName()
		for i, value1 in List do
			if value1 ~= nil and Selection == value1 then
				Nil = i
			end
		end
		table.insert(List1, Nil)
	end
	return List1
end

DescribeFunction("TransientLayer: a late Dialog control in the engine's order (sf4)", function()
	-- upvalues: list1 (copy), ItFunction (copy), setup (copy), withShellFocus (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy), RecordSelectionsModule (copy), List (copy), describeChanges (copy)
	for _, value in { "Directional", "Focus" } do
		for _, value1 in list1 do
			ItFunction(`{value}, removed selection {value1.name}: a late action takes the selection from the X at once, never through nil`, function()
				-- upvalues: setup (upval), withShellFocus (upval), value (copy), value1 (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval), RecordSelectionsModule (upval), List (upval), describeChanges (upval)
				local SetupResult = setup()
				local WithShellFocusResult = withShellFocus(SetupResult, value, true, value1.clears)
				SetupResult.render()
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				local config = { route = "LateDeferred" }
				local ShowDialogResult = nil
				ReactTestingLibraryModule.act(function()
					-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
					ShowDialogResult = SetupResult.host.showDialog(config)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				SettleEntriesModule(SetupResult.layout, v2)
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(1.95)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				local LateDeferredDialogCloseAffordanceByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("LateDeferredDialog--close-affordance")
				ExpectFunction(WithShellFocusResult.getSelection()).toBe(LateDeferredDialogCloseAffordanceByTestId)
				local RecordSelectionsModuleResult = RecordSelectionsModule(WithShellFocusResult, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				SetupResult.host.advance(0.1)
				DeliverSignalsModule()
				local CountLog = #RecordSelectionsModuleResult.log
				
				for _ = 1, 10 do
					ReactTestingLibraryModule.act(function()
						-- upvalues: SetupResult (copy)
						SetupResult.host.advance(0.1)
					end)
					DeliverSignalsModule()
					ReactTestingLibraryModule.act(function() end)
				end
				RecordSelectionsModuleResult.stop()
				ExpectFunction(CountLog).toBe(1)
				ExpectFunction((describeChanges(RecordSelectionsModuleResult.log, {
					close = LateDeferredDialogCloseAffordanceByTestId,
					action = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("LateDeferredAction")
				}))).toEqual({ "action" })
				local LateDeferredDialogCloseAffordance = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("LateDeferredDialog--close-affordance")
				
				if value == "Directional" then
					ExpectFunction(LateDeferredDialogCloseAffordance).toBeNil()
					
					return
				else
					ExpectFunction(LateDeferredDialogCloseAffordance).never.toBeNil()
				end
			end)
		end
		ItFunction(`{value}: a user move off the X before a late action arrives is kept`, function()
			-- upvalues: setup (upval), withShellFocus (upval), value (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local WithShellFocusResult = withShellFocus(SetupResult, value, true)
			SetupResult.render()
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local config = { route = "LateDeferredTall" }
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
				ShowDialogResult = SetupResult.host.showDialog(config)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.5)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local ScrollingFrame = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("LateDeferredTallDialog--content"):FindFirstChild("ScrollingFrame")
			ExpectFunction(ScrollingFrame.Selectable).toBe(true)
			ExpectFunction(WithShellFocusResult.getSelection()).toBe(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("LateDeferredTallDialog--close-affordance"))
			ReactTestingLibraryModule.act(function()
				-- upvalues: WithShellFocusResult (copy), ScrollingFrame (copy), DeliverSignalsModule (upval)
				WithShellFocusResult.setSelection(ScrollingFrame)
				DeliverSignalsModule()
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			ExpectFunction(WithShellFocusResult.getSelection()).toBe(ScrollingFrame)
			SetupResult.host.advance(2)
			
			for _ = 1, 10 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(0.1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
			end
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("LateDeferredAction")).never.toBeNil()
			ExpectFunction(WithShellFocusResult.getSelection()).toBe(ScrollingFrame)
		end)
	end
end)
DescribeFunction("TransientLayer: the close affordance follows the last input (sf4)", function()
	-- upvalues: ReactTestingLibraryModule (copy), dataDialog (copy), ItFunction (copy), setup (copy), withShellFocus (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy), list1 (copy), RecordSelectionsModule (copy), List (copy), describeChanges (copy)
	for _, value in {
		{
			name = "route Dialog",
			closeTestId = "ChoiceDialog--close-affordance",
			request = function()
				return { route = "Choice" }
			end,
			action = function(p3)
				-- upvalues: ReactTestingLibraryModule (upval)
				return (ReactTestingLibraryModule.within(p3.overlay).getByTestId("ChoiceAction"))
			end
		},
		{
			name = "DataDialog",
			closeTestId = "--foundation-dialog--close-affordance",
			request = function()
				-- upvalues: dataDialog (upval)
				return (dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { showCloseButton = true }))
			end,
			action = function(p3)
				-- upvalues: ReactTestingLibraryModule (upval)
				return (ReactTestingLibraryModule.within(p3.overlay).getByText("Confirm"):FindFirstAncestorWhichIsA("GuiButton"))
			end
		}
	} do
		ItFunction(`a gamepad connected, the mouse in use: a {value.name} draws the X`, function()
			-- upvalues: setup (upval), withShellFocus (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), value (copy), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
			local SetupResult = setup()
			withShellFocus(SetupResult, "Directional")
			local Input = SetupResult.input
			SetupResult.render()
			ReactTestingLibraryModule.act(function()
				-- upvalues: Input (copy)
				Input.setLastInput("Pointer")
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local RequestResult = value.request()
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), RequestResult (copy)
				ShowDialogResult = SetupResult.host.showDialog(RequestResult)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId(value.closeTestId)).never.toBeNil()
		end)
		ItFunction(`a {value.name}'s X hides when the last input turns gamepad and is drawn again on the mouse`, function()
			-- upvalues: setup (upval), withShellFocus (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), value (copy), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
			local SetupResult = setup()
			withShellFocus(SetupResult, "Directional")
			local Input = SetupResult.input
			SetupResult.render()
			ReactTestingLibraryModule.act(function()
				-- upvalues: Input (copy)
				Input.setLastInput("Pointer")
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local RequestResult = value.request()
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), RequestResult (copy)
				ShowDialogResult = SetupResult.host.showDialog(RequestResult)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId(value.closeTestId)).never.toBeNil()
			ReactTestingLibraryModule.act(function()
				-- upvalues: Input (copy)
				Input.setLastInput("Directional")
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId(value.closeTestId)).toBeNil()
			ReactTestingLibraryModule.act(function()
				-- upvalues: Input (copy)
				Input.setLastInput("Pointer")
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId(value.closeTestId)).never.toBeNil()
		end)
		
		for _, value1 in list1 do
			ItFunction(`removed selection {value1.name}: turning to gamepad while a {value.name}'s X is selected moves the selection to its action at once, never through nil`, function()
				-- upvalues: setup (upval), withShellFocus (upval), value1 (copy), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), value (copy), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval), RecordSelectionsModule (upval), List (upval), describeChanges (upval)
				local SetupResult = setup()
				local Directional = withShellFocus(SetupResult, "Directional", true, value1.clears)
				local Input = SetupResult.input
				SetupResult.render()
				ReactTestingLibraryModule.act(function()
					-- upvalues: Input (copy), SetupResult (copy)
					Input.setLastInput("Pointer")
					SetupResult.host.advance(1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				local RequestResult = value.request()
				local ShowDialogResult = nil
				ReactTestingLibraryModule.act(function()
					-- upvalues: ShowDialogResult (ref), SetupResult (copy), RequestResult (copy)
					ShowDialogResult = SetupResult.host.showDialog(RequestResult)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				SettleEntriesModule(SetupResult.layout, v2)
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(0.1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				local ByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId(value.closeTestId)
				ReactTestingLibraryModule.act(function()
					-- upvalues: Directional (copy), ByTestId (copy), DeliverSignalsModule (upval)
					Directional.setSelection(ByTestId)
					DeliverSignalsModule()
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				ExpectFunction(Directional.getSelection()).toBe(ByTestId)
				local RecordSelectionsModuleResult = RecordSelectionsModule(Directional, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				ReactTestingLibraryModule.act(function()
					-- upvalues: Input (copy)
					Input.setLastInput("Directional")
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
				local ActionResult = value.action(SetupResult)
				ExpectFunction((describeChanges(RecordSelectionsModuleResult.log, { close = ByTestId, action = ActionResult }))).toEqual({ "action" })
				
				for _ = 1, 10 do
					ReactTestingLibraryModule.act(function()
						-- upvalues: SetupResult (copy)
						SetupResult.host.advance(0.1)
					end)
					DeliverSignalsModule()
					ReactTestingLibraryModule.act(function() end)
				end
				RecordSelectionsModuleResult.stop()
				ExpectFunction((describeChanges(RecordSelectionsModuleResult.log, { close = ByTestId, action = ActionResult }))).toEqual({ "action" })
				ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId(value.closeTestId)).toBeNil()
			end)
		end
		ItFunction(`turning back to the mouse draws a {value.name}'s X with no selection change`, function()
			-- upvalues: setup (upval), withShellFocus (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), value (copy), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval), RecordSelectionsModule (upval), List (upval)
			local SetupResult = setup()
			local Directional = withShellFocus(SetupResult, "Directional", true)
			local Input = SetupResult.input
			SetupResult.render()
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local RequestResult = value.request()
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), RequestResult (copy)
				ShowDialogResult = SetupResult.host.showDialog(RequestResult)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(0.1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local ActionResult = value.action(SetupResult)
			ExpectFunction(Directional.getSelection()).toBe(ActionResult)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId(value.closeTestId)).toBeNil()
			local RecordSelectionsModuleResult = RecordSelectionsModule(Directional, SetupResult.host.clock)
			table.insert(List, RecordSelectionsModuleResult.stop)
			ReactTestingLibraryModule.act(function()
				-- upvalues: Input (copy)
				Input.setLastInput("Pointer")
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			
			for _ = 1, 10 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(0.1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
			end
			RecordSelectionsModuleResult.stop()
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId(value.closeTestId)).never.toBeNil()
			ExpectFunction(#RecordSelectionsModuleResult.log).toBe(0)
			ExpectFunction(Directional.getSelection()).toBe(ActionResult)
		end)
	end
end)
DescribeFunction("TransientLayer: queued transitions (NAV-040)", function()
	-- upvalues: ItFunction (copy), setup (copy), dataDialog (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy)
	ItFunction("shows the second Dialog only once the first closes, in either layer", function()
		-- upvalues: setup (upval), dataDialog (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		
		for _, IsAppWide in { false, true } do
			local DataDialogResult = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, {
				title = "First",
				isLocalized = true,
				isAppWide = IsAppWide
			})
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
				ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			local ShowDialogResult1 = ShowDialogResult
			local DataDialogResult1 = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, {
				title = "Second",
				isLocalized = true,
				isAppWide = IsAppWide
			})
			local ShowDialogResult2 = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult2 (ref), SetupResult (copy), DataDialogResult1 (copy)
				ShowDialogResult2 = SetupResult.host.showDialog(DataDialogResult1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			local ShowDialogResult3 = ShowDialogResult2
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("First")).toBeDefined()
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByText("Second")).toBeNil()
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult1 (copy)
				ShowDialogResult1()
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByText("First")).toBeNil()
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Second")).toBeDefined()
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult3 (copy)
				ShowDialogResult3()
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByText("Second")).toBeNil()
		end
	end)
	ItFunction.skip("keeps a backdrop drawn across the close-to-present step of two queued Dialogs", function()
		-- upvalues: setup (upval), dataDialog (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local DataDialogResult = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { title = "First", isLocalized = true })
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), DataDialogResult (copy)
			ShowDialogResult = SetupResult.host.showDialog(DataDialogResult)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local ShowDialogResult1 = ShowDialogResult
		local DataDialogResult1 = dataDialog({ confirm = 0, cancel = 0, dismiss = 0 }, { title = "Second", isLocalized = true })
		local ShowDialogResult2 = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult2 (ref), SetupResult (copy), DataDialogResult1 (copy)
			ShowDialogResult2 = SetupResult.host.showDialog(DataDialogResult1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		
		local function _()
			-- upvalues: SetupResult (copy), ReactTestingLibraryModule (upval)
			local FoundationDialogBackdrop = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-dialog--backdrop")
			
			return if FoundationDialogBackdrop then FoundationDialogBackdrop.BackgroundTransparency else nil
		end
		
		local FoundationDialogBackdrop = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-dialog--backdrop")
		local BackgroundTransparency = if FoundationDialogBackdrop then FoundationDialogBackdrop.BackgroundTransparency else nil
		ExpectFunction(BackgroundTransparency ~= nil and BackgroundTransparency < 1).toBe(true)
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult1 (copy)
			ShowDialogResult1()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		local FoundationDialogBackdrop1 = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-dialog--backdrop")
		local BackgroundTransparency1 = if FoundationDialogBackdrop1 then FoundationDialogBackdrop1.BackgroundTransparency else nil
		ExpectFunction(BackgroundTransparency1 ~= nil and BackgroundTransparency1 < 1).toBe(true)
	end)
	ItFunction("shows a Sheet only once the open Dialog closes (Dialog -> Sheet)", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { route = "Notice" }
		local ShowDialogResult = nil
		ReactTestingLibraryModule.act(function()
			-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
			ShowDialogResult = SetupResult.host.showDialog(config)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		SettleEntriesModule(SetupResult.layout, v2)
		local Callback = ShowDialogResult
		ReactTestingLibraryModule.act(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSheet("Share")
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("TransientBody-Notice")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-Share")).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: Callback (copy)
			Callback()
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-Notice")).toBeNil()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("TransientBody-Share")).toBeDefined()
	end)
end)

local function pressBack(p3, Directional, p4)
	-- upvalues: ReactTestingLibraryModule (copy), DeliverSignalsModule (copy)
	ReactTestingLibraryModule.act(function()
		-- upvalues: p4 (copy), p3 (copy), Directional (copy)
		if p4 then
			p3.shell.commands.handleBackButton()
			
			return
		else
			Directional.press(Enum.KeyCode.ButtonB)
		end
	end)
	DeliverSignalsModule()
	ReactTestingLibraryModule.act(function() end)
	
	for _ = 1, 3 do
		ReactTestingLibraryModule.act(function()
			-- upvalues: p3 (copy)
			p3.host.advance(0.1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.act(function() end)
	end
end

DescribeFunction("TransientLayer: a Dropdown in a Dialog (sf8)", function()
	-- upvalues: ItFunction (copy), setup (copy), withShellFocus (copy), ReactTestingLibraryModule (copy), DeliverSignalsModule (copy), SettleEntriesModule (copy), v2 (copy), ExpectFunction (copy), Callback1 (copy), pressBack (copy)
	for _, value in { true, false } do
		ItFunction(`SHOULD take focus into the menu, hold a D-pad move, and close the menu then the Dialog on Back (app Back: {value})`, function()
			-- upvalues: setup (upval), withShellFocus (upval), ReactTestingLibraryModule (upval), DeliverSignalsModule (upval), SettleEntriesModule (upval), v2 (upval), ExpectFunction (upval), Callback1 (upval), pressBack (upval), value (copy)
			local SetupResult = setup()
			local Directional = withShellFocus(SetupResult, "Directional")
			SetupResult.render()
			ReactTestingLibraryModule.act(function()
				-- upvalues: SetupResult (copy)
				SetupResult.host.advance(1)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			local config = { route = "PickDialog" }
			local ShowDialogResult = nil
			ReactTestingLibraryModule.act(function()
				-- upvalues: ShowDialogResult (ref), SetupResult (copy), config (copy)
				ShowDialogResult = SetupResult.host.showDialog(config)
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			SettleEntriesModule(SetupResult.layout, v2)
			
			for _ = 1, 10 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(0.1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
			end
			local PickControlByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--pick--control")
			ExpectFunction(Directional.getSelection()).toBe(PickControlByTestId)
			Callback1(PickControlByTestId)
			
			for _ = 1, 3 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(0.1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
			end
			local Menu = SetupResult.overlay:FindFirstChild("Menu", true)
			ExpectFunction(Menu).never.toBeNil()
			local Selection = Directional.getSelection()
			ExpectFunction(Selection.Name).toBe("alpha")
			ExpectFunction(Selection:IsDescendantOf(Menu)).toBe(true)
			ReactTestingLibraryModule.act(function()
				-- upvalues: Directional (copy), Menu (copy)
				Directional.setSelection((Menu:FindFirstChild("beta", true)))
			end)
			DeliverSignalsModule()
			ReactTestingLibraryModule.act(function() end)
			
			for _ = 1, 10 do
				ReactTestingLibraryModule.act(function()
					-- upvalues: SetupResult (copy)
					SetupResult.host.advance(0.1)
				end)
				DeliverSignalsModule()
				ReactTestingLibraryModule.act(function() end)
			end
			ExpectFunction(Directional.getSelection().Name).toBe("beta")
			pressBack(SetupResult, Directional, value)
			ExpectFunction(SetupResult.overlay:FindFirstChild("Menu", true)).toBeNil()
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-PickDialog")).never.toBeNil()
			ExpectFunction(Directional.getSelection()).toBe(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--pick--control"))
			pressBack(SetupResult, Directional, value)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("TransientBody-PickDialog")).toBeNil()
		end)
	end
end)