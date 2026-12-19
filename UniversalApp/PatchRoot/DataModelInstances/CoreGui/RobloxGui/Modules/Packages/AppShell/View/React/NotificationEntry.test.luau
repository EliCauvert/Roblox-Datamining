local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local Jest = JestGlobalsModule.jest
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local SettleEntriesModule = require(Parent.Dev.AppShellDev.View.React.settleEntries)
local v2 = require(Parent.Dev.AppShellDev.View.React.createSwipeDriver)()
Jest.mock(script.Parent.swipeHandler, function()
	-- upvalues: v2 (copy), Jest (copy)
	return v2.wrap((Jest.requireActual(script.Parent.swipeHandler)))
end)
local v3 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
local Heartbeat = v3.heartbeat
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v3 (copy)
	return v3.module
end)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SignalsReactModule = require(Parent.SignalsReact)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FindOverflowModule = require(Parent.Dev.LayoutCoreDev.findOverflow)
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local InstallFunction = v1.install
local CreateFocusManagerFunction = require(Parent.AppFocus.createFocusManager).createFocusManager
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local RecordSelectionsModule = require(Parent.Dev.AppFocusDev.recordSelections)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateShellFocusModule = require(Parent.AppShell.createShellFocus)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local NotificationLayerModule = require(script.Parent.notificationLayer)
local NewStart = NotificationLayerModule.start + 99
local FoundationModule = require(Parent.Foundation)
local OtterModule = require(Parent.Otter)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CreateClickWhenLaidOutModule = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local v4 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local FireEvent = ReactTestingLibraryModule.fireEvent
local Callback1 = CreateClickWhenLaidOutModule(FireEvent)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
AfterAllFunction(function()
	-- upvalues: Heartbeat (copy)
	Heartbeat:Destroy()
end)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home" },
	roles = { Home = { region = "content" } },
	transients = {
		AppLayoutsModule.transient("Notice", { dialog = { testId = "NoticeDialog" } }),
		AppLayoutsModule.transient("Share", {
			sheet = { preferCenterSheet = true, testId = "ShareSheet" }
		})
	}
})

local function setup(Vector, LocaleTables, p1)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), InstallFunction (copy), CoreGui (copy), List (copy), TypedReactModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), OverlayStyleLinkModule (copy), AppShellRootModule (copy), SettleEntriesModule (copy), v4 (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector or Vector2.new(1280, 720) }, {
		createTransientRequests = CreateTransientRequestsModule,
		localeTables = LocaleTables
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
		overscanMargin = SignalsModule.createSignal(p1 or { left = 0, top = 0, right = 0, bottom = 0 })
	})
	local InstallResult = InstallFunction()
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
	
	local function renderEntry(p2)
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), PageActivations (copy)
		return if p2.name == "Home" then TypedReactModule.createElement(FoundationModule.Button, {
			text = "Page action",
			testId = "PageButton",
			onActivated = function()
				-- upvalues: PageActivations (upval)
				PageActivations.count += 1
			end
		}) else TypedReactModule.createElement("TextLabel", { Text = p2.name, Size = UDim2.fromOffset(100, 40) })
	end
	
	local function renderRoot()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), FoundationOverlay (copy), OverlayStyleLinkModule (upval), AppShellRootModule (upval), RootLayoutModule (copy), renderEntry (copy)
		return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = FoundationOverlay }, {
			OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = FoundationOverlay }),
			Root = TypedReactModule.createElement(AppShellRootModule, { layout = RootLayoutModule, renderEntry = renderEntry })
		}))
	end
	
	return {
		host = CallbackResult,
		display = CallbackResult2,
		requests = AppShellModule.requests,
		layout = RootLayoutModule,
		input = InstallResult,
		overlay = FoundationOverlay,
		pageActivations = PageActivations,
		render = function()
			-- upvalues: renderRoot (copy), SettleEntriesModule (upval), RootLayoutModule (copy), v4 (upval)
			local RenderRootResult = renderRoot()
			SettleEntriesModule(RootLayoutModule, v4)
			
			return RenderRootResult
		end
	}
end

local function _(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return ReactTestingLibraryModule.within(p1.overlay)
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return (ReactTestingLibraryModule.within(p1.overlay).queryByTestId("NotificationLayer"))
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return (ReactTestingLibraryModule.within(p1.overlay).queryByTestId("NotificationCard"))
end

local _ = function(p1)
	-- upvalues: ActFunction (copy), OtterModule (copy)
	ActFunction(function()
		-- upvalues: p1 (copy), OtterModule (upval)
		for _ = 1, p1 do
			OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
		end
	end)
end

local _ = function(p2, p3)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p2 (copy), p3 (copy)
		p2.host.advance(p3)
	end)
end

local _ = function(p2, p3)
	-- upvalues: ActFunction (copy), OtterModule (copy)
	local ShowNotificationResult = nil
	ActFunction(function()
		-- upvalues: ShowNotificationResult (ref), p2 (copy), p3 (copy)
		ShowNotificationResult = p2.requests.showNotification(p3)
	end)
	local v5 = 1
	ActFunction(function()
		-- upvalues: p2 (copy), v5 (copy)
		p2.host.advance(v5)
	end)
	local v6 = 120
	ActFunction(function()
		-- upvalues: v6 (copy), OtterModule (upval)
		for _ = 1, v6 do
			OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
		end
	end)
	
	return ShowNotificationResult
end

local _ = function(p4, Parent)
	local Parent1 = Parent
	while Parent1.Parent ~= p4.overlay do
		Parent1 = Parent1.Parent
	end
	return Parent1
end

local _ = function(p5)
	-- upvalues: ActFunction (copy), v2 (copy)
	ActFunction(function()
		-- upvalues: v2 (upval), p5 (copy)
		v2.swipe(p5)
	end)
end

local _ = function(p5, p6)
	-- upvalues: ExpectFunction (copy)
	ExpectFunction(math.abs(p5 - p6) < 1).toBe(true)
end

local function expectTopRight(p5)
	-- upvalues: ReactTestingLibraryModule (copy), ExpectFunction (copy)
	local NotificationLayer = ReactTestingLibraryModule.within(p5.overlay).queryByTestId("NotificationLayer")
	local NotificationCard = ReactTestingLibraryModule.within(p5.overlay).queryByTestId("NotificationCard")
	ExpectFunction(math.abs(NotificationCard.AbsolutePosition.X + NotificationCard.AbsoluteSize.X - (NotificationLayer.AbsolutePosition.X + NotificationLayer.AbsoluteSize.X - 5)) < 1).toBe(true)
	ExpectFunction(math.abs(NotificationCard.AbsolutePosition.Y - (NotificationLayer.AbsolutePosition.Y + 68)) < 1).toBe(true)
end

local function expectTopCentre(p5)
	-- upvalues: ReactTestingLibraryModule (copy), ExpectFunction (copy), GuiService (copy)
	local NotificationLayer = ReactTestingLibraryModule.within(p5.overlay).queryByTestId("NotificationLayer")
	local NotificationCard = ReactTestingLibraryModule.within(p5.overlay).queryByTestId("NotificationCard")
	ExpectFunction(math.abs(NotificationCard.AbsolutePosition.X + NotificationCard.AbsoluteSize.X / 2 - (NotificationLayer.AbsolutePosition.X + NotificationLayer.AbsoluteSize.X / 2)) < 1).toBe(true)
	ExpectFunction(math.abs(NotificationCard.AbsolutePosition.Y - (NotificationLayer.AbsolutePosition.Y + 68 + GuiService:GetGuiInset().Y)) < 1).toBe(true)
end

DescribeFunction("NotificationEntry", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), ActFunction (copy), OtterModule (copy), NotificationLayerModule (copy), NewStart (copy), Callback1 (copy), expectTopRight (copy), expectTopCentre (copy), UserGameSettings (copy), List (copy), FireEvent (copy), FoundationModule (copy), v2 (copy), Heartbeat (copy), DeliverSignalsModule (copy), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerFunction (copy), CreateShellFocusModule (copy), SignalsModule (copy), RecordSelectionsModule (copy), SetTestPreferredTextSizeModule (copy), WaitForLayoutModule (copy), FindOverflowModule (copy)
	ItFunction("draws in Foundation's overlay at the Notification elevation only while one shows", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), ActFunction (upval), OtterModule (upval), NotificationLayerModule (upval), NewStart (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationLayer"))).toBeNil()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v7 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v7 (copy)
			SetupResult.host.advance(v7)
		end)
		local v8 = 120
		ActFunction(function()
			-- upvalues: v8 (copy), OtterModule (upval)
			for _ = 1, v8 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local NotificationLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationLayer")
		ExpectFunction(NotificationLayer.Parent).toBe(SetupResult.overlay)
		ExpectFunction(NotificationLayerModule.start <= NotificationLayer.ZIndex and NotificationLayer.ZIndex <= NewStart).toBe(true)
		ExpectFunction(NotificationLayer.BackgroundTransparency).toBe(1)
		ExpectFunction(NotificationLayer:IsDescendantOf((RenderResult.container:FindFirstChild("Shell", true)))).toBe(false)
		ExpectFunction(NotificationLayer:FindFirstAncestorWhichIsA("ScreenGui")).toBe(SetupResult.overlay)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Hello")).toBeDefined()
	end)
	ItFunction("draws below a showing Snackbar (NAV-037)", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), NewStart (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSnackbar({ title = "Saved", isLocalized = true })
		end)
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v9 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v9 (copy)
			SetupResult.host.advance(v9)
		end)
		local v10 = 120
		ActFunction(function()
			-- upvalues: v10 (copy), OtterModule (upval)
			for _ = 1, v10 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local SnackbarLayerByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SnackbarLayer")
		local NotificationLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationLayer")
		ExpectFunction(SnackbarLayerByTestId.ZIndex <= NewStart).toBe(true)
		ExpectFunction(NotificationLayer.ZIndex < SnackbarLayerByTestId.ZIndex).toBe(true)
	end)
	ItFunction("orders Foundation's Sheet and Dialog below the Notification, then the Snackbar by their rendered ZIndex", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSheet("Share", nil, { isAppWide = true })
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showDialog({ route = "Notice", isAppWide = true })
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSnackbar({ title = "Saved", isLocalized = true })
		end)
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v11 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v11 (copy)
			SetupResult.host.advance(v11)
		end)
		local v12 = 120
		ActFunction(function()
			-- upvalues: v12 (copy), OtterModule (upval)
			for _ = 1, v12 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local ShareSheetCenterSheetContainerByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("ShareSheet--center-sheet-container")
		while ShareSheetCenterSheetContainerByTestId.Parent ~= SetupResult.overlay do
			ShareSheetCenterSheetContainerByTestId = ShareSheetCenterSheetContainerByTestId.Parent
		end
		local ZIndex = ShareSheetCenterSheetContainerByTestId.ZIndex
		local NoticeDialogBackdropByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NoticeDialog--backdrop")
		while NoticeDialogBackdropByTestId.Parent ~= SetupResult.overlay do
			NoticeDialogBackdropByTestId = NoticeDialogBackdropByTestId.Parent
		end
		local ZIndex1 = NoticeDialogBackdropByTestId.ZIndex
		local ZIndex2 = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationLayer").ZIndex
		local ZIndex3 = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SnackbarLayer").ZIndex
		ExpectFunction(ZIndex < ZIndex1).toBe(true)
		ExpectFunction(ZIndex1 < ZIndex2).toBe(true)
		ExpectFunction(ZIndex2 < ZIndex3).toBe(true)
	end)
	ItFunction("draws above a Dialog, its scrim and a Sheet, and takes a click there", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSheet("Share", nil, { isAppWide = true })
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showDialog({ route = "Notice", isAppWide = true })
		end)
		local Count = 0
		local config = {
			title = "Friend request",
			text = "this is a label",
			onActivated = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		}
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v13 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v13 (copy)
			SetupResult.host.advance(v13)
		end)
		local v14 = 120
		ActFunction(function()
			-- upvalues: v14 (copy), OtterModule (upval)
			for _ = 1, v14 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local NotificationLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationLayer")
		
		for _, value in {
			ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NoticeDialog--backdrop"),
			ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("ShareSheet--center-sheet-container")
		} do
			local Parent = value
			while Parent.Parent ~= SetupResult.overlay do
				Parent = Parent.Parent
			end
			ExpectFunction(Parent ~= NotificationLayer).toBe(true)
			local Parent1 = value
			while Parent1.Parent ~= SetupResult.overlay do
				Parent1 = Parent1.Parent
			end
			ExpectFunction(Parent1.ZIndex < NotificationLayer.ZIndex).toBe(true)
		end
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Friend request"))
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("keeps the page under it taking input (NAV-035)", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Callback1 (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v15 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v15 (copy)
			SetupResult.host.advance(v15)
		end)
		local v16 = 120
		ActFunction(function()
			-- upvalues: v16 (copy), OtterModule (upval)
			for _ = 1, v16 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationLayer").Active).toBe(false)
		Callback1(RenderResult.getByTestId("PageButton"))
		ExpectFunction(SetupResult.pageActivations.count).toBe(1)
	end)
	ItFunction("places top right in landscape, 400 wide", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), expectTopRight (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup(Vector2.new(1280, 720))
		SetupResult.render()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v17 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v17 (copy)
			SetupResult.host.advance(v17)
		end)
		local v18 = 120
		ActFunction(function()
			-- upvalues: v18 (copy), OtterModule (upval)
			for _ = 1, v18 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		expectTopRight(SetupResult)
		ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard").AbsoluteSize.X - 400) < 1).toBe(true)
	end)
	ItFunction("places top centre in a portrait viewport below Medium, the viewport - 24 wide under 500", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), expectTopCentre (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup(Vector2.new(390, 844))
		SetupResult.render()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v19 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v19 (copy)
			SetupResult.host.advance(v19)
		end)
		local v20 = 120
		ActFunction(function()
			-- upvalues: v20 (copy), OtterModule (upval)
			for _ = 1, v20 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		expectTopCentre(SetupResult)
		ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard").AbsoluteSize.X - 366) < 1).toBe(true)
	end)
	ItFunction("a portrait viewport at the Medium breakpoint places top right", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval), OtterModule (upval), expectTopRight (upval)
		local SetupResult = setup(Vector2.new(834, 1194))
		ExpectFunction(SetupResult.display.getDesignSpaceViewportWidth(false)).toBe(834)
		ExpectFunction(SetupResult.display.getIsLandscape(false)).toBe(false)
		SetupResult.render()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v21 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v21 (copy)
			SetupResult.host.advance(v21)
		end)
		local v22 = 120
		ActFunction(function()
			-- upvalues: v22 (copy), OtterModule (upval)
			for _ = 1, v22 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		expectTopRight(SetupResult)
	end)
	ItFunction("sits inside the overscan margin: top right by the right and top margins", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup(Vector2.new(1280, 720), nil, { left = 64, top = 36, right = 64, bottom = 36 })
		SetupResult.render()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v23 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v23 (copy)
			SetupResult.host.advance(v23)
		end)
		local v24 = 120
		ActFunction(function()
			-- upvalues: v24 (copy), OtterModule (upval)
			for _ = 1, v24 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local NotificationLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationLayer")
		local NotificationCard = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")
		ExpectFunction(math.abs(NotificationCard.AbsolutePosition.X + NotificationCard.AbsoluteSize.X - (NotificationLayer.AbsolutePosition.X + NotificationLayer.AbsoluteSize.X - 64 - 5)) < 1).toBe(true)
		ExpectFunction(math.abs(NotificationCard.AbsolutePosition.Y - (NotificationLayer.AbsolutePosition.Y + 36 + 68)) < 1).toBe(true)
	end)
	ItFunction("fills the app area, not the viewport, when it is the full-width card; the breakpoint stays the viewport's", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup(Vector2.new(390, 844), nil, { left = 20, top = 42, right = 20, bottom = 42 })
		SetupResult.render()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v25 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v25 (copy)
			SetupResult.host.advance(v25)
		end)
		local v26 = 120
		ActFunction(function()
			-- upvalues: v26 (copy), OtterModule (upval)
			for _ = 1, v26 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard").AbsoluteSize.X - 326) < 1).toBe(true)
		local SetupResult1 = setup(Vector2.new(540, 1000), nil, { left = 40, top = 50, right = 40, bottom = 50 })
		SetupResult1.render()
		local config1 = { text = "Hello" }
		local ShowNotificationResult1 = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult1 (ref), SetupResult1 (copy), config1 (copy)
			ShowNotificationResult1 = SetupResult1.requests.showNotification(config1)
		end)
		local v27 = 1
		ActFunction(function()
			-- upvalues: SetupResult1 (copy), v27 (copy)
			SetupResult1.host.advance(v27)
		end)
		local v28 = 120
		ActFunction(function()
			-- upvalues: v28 (copy), OtterModule (upval)
			for _ = 1, v28 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult1.overlay).queryByTestId("NotificationCard").AbsoluteSize.X - 400) < 1).toBe(true)
	end)
	ItFunction("moves to the new placement when the viewport turns", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), expectTopCentre (upval), expectTopRight (upval)
		local SetupResult = setup(Vector2.new(390, 844))
		SetupResult.render()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v29 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v29 (copy)
			SetupResult.host.advance(v29)
		end)
		local v30 = 120
		ActFunction(function()
			-- upvalues: v30 (copy), OtterModule (upval)
			for _ = 1, v30 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		expectTopCentre(SetupResult)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(844, 390))
		end)
		local v31 = 120
		ActFunction(function()
			-- upvalues: v31 (copy), OtterModule (upval)
			for _ = 1, v31 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		expectTopRight(SetupResult)
	end)
	ItFunction("slides in from past the right edge on the spring and back out before it unmounts", function()
		-- upvalues: UserGameSettings (upval), List (upval), setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), expectTopRight (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showNotification({ text = "Hello" })
		end)
		local v32 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v32 (copy)
			SetupResult.host.advance(v32)
		end)
		local v33 = 1
		ActFunction(function()
			-- upvalues: v33 (copy), OtterModule (upval)
			for _ = 1, v33 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local NotificationLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationLayer")
		ExpectFunction(NotificationLayer.AbsolutePosition.X + NotificationLayer.AbsoluteSize.X - 5 - 400 + 100 < ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard").AbsolutePosition.X).toBe(true)
		local v34 = 120
		ActFunction(function()
			-- upvalues: v34 (copy), OtterModule (upval)
			for _ = 1, v34 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		expectTopRight(SetupResult)
		local v35 = 5
		ActFunction(function()
			-- upvalues: SetupResult (copy), v35 (copy)
			SetupResult.host.advance(v35)
		end)
		local v36 = 1
		ActFunction(function()
			-- upvalues: v36 (copy), OtterModule (upval)
			for _ = 1, v36 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard"))).never.toBeNil()
		local v37 = 120
		ActFunction(function()
			-- upvalues: v37 (copy), OtterModule (upval)
			for _ = 1, v37 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard"))).toBeNil()
	end)
	ItFunction("only fades in place under ReducedMotion", function()
		-- upvalues: UserGameSettings (upval), List (upval), setup (upval), ActFunction (upval), OtterModule (upval), expectTopRight (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = true
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.showNotification({ text = "Hello" })
		end)
		local v38 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v38 (copy)
			SetupResult.host.advance(v38)
		end)
		local v39 = 1
		ActFunction(function()
			-- upvalues: v39 (copy), OtterModule (upval)
			for _ = 1, v39 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		expectTopRight(SetupResult)
	end)
	ItFunction("pauses on hover and restarts the full duration", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), FireEvent (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local Count = 0
		local List = {}
		local config = {
			text = "Hello",
			onHover = function()
				-- upvalues: Count (ref)
				Count += 1
			end,
			onDismissed = function(p5)
				-- upvalues: List (copy)
				table.insert(List, p5)
			end
		}
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v40 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v40 (copy)
			SetupResult.host.advance(v40)
		end)
		local v41 = 120
		ActFunction(function()
			-- upvalues: v41 (copy), OtterModule (upval)
			for _ = 1, v41 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local v42 = 2
		ActFunction(function()
			-- upvalues: SetupResult (copy), v42 (copy)
			SetupResult.host.advance(v42)
		end)
		FireEvent.mouseEnter((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")))
		ExpectFunction(Count).toBe(1)
		local v43 = 30
		ActFunction(function()
			-- upvalues: SetupResult (copy), v43 (copy)
			SetupResult.host.advance(v43)
		end)
		ExpectFunction(List).toEqual({})
		FireEvent.mouseLeave((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")))
		local v44 = 4.9
		ActFunction(function()
			-- upvalues: SetupResult (copy), v44 (copy)
			SetupResult.host.advance(v44)
		end)
		ExpectFunction(List).toEqual({})
		local v45 = 0.1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v45 (copy)
			SetupResult.host.advance(v45)
		end)
		ExpectFunction(List).toEqual({ "expired" })
	end)
	ItFunction("shows the close control on hover for pointer input, and it dismisses as the user", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), FireEvent (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.render()
		local List = {}
		local config = {
			text = "Hello",
			onDismissed = function(p5)
				-- upvalues: List (copy)
				table.insert(List, p5)
			end
		}
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v42 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v42 (copy)
			SetupResult.host.advance(v42)
		end)
		local v43 = 120
		ActFunction(function()
			-- upvalues: v43 (copy), OtterModule (upval)
			for _ = 1, v43 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local NotificationCard = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationClose")).toBeNil()
		FireEvent.mouseEnter(NotificationCard)
		local NotificationCloseByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NotificationClose")
		ExpectFunction(math.abs(NotificationCloseByTestId.AbsoluteSize.X - 22) < 1).toBe(true)
		ExpectFunction(math.abs(NotificationCloseByTestId.AbsolutePosition.X - (NotificationCard.AbsolutePosition.X - 10)) < 1).toBe(true)
		ExpectFunction(math.abs(NotificationCloseByTestId.AbsolutePosition.Y - (NotificationCard.AbsolutePosition.Y - 10)) < 1).toBe(true)
		Callback1(NotificationCloseByTestId)
		ExpectFunction(List).toEqual({ "user" })
	end)
	ItFunction("draws the X glyph in the close control", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), FireEvent (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), FoundationModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v44 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v44 (copy)
			SetupResult.host.advance(v44)
		end)
		local v45 = 120
		ActFunction(function()
			-- upvalues: v45 (copy), OtterModule (upval)
			for _ = 1, v45 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		FireEvent.mouseEnter((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")))
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByText(FoundationModule.Enums.IconName.X)).never.toBeNil()
	end)
	ItFunction("draws no close control for touch input or when not isDismissable", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), FireEvent (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.input.setLastInput("Touch")
		end)
		local config = { text = "Touch" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v46 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v46 (copy)
			SetupResult.host.advance(v46)
		end)
		local v47 = 120
		ActFunction(function()
			-- upvalues: v47 (copy), OtterModule (upval)
			for _ = 1, v47 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		FireEvent.mouseEnter((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")))
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationClose")).toBeNil()
		FireEvent.mouseLeave((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")))
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.input.setLastInput("Pointer")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.dismissCurrentNotification("user")
		end)
		local v48 = 120
		ActFunction(function()
			-- upvalues: v48 (copy), OtterModule (upval)
			for _ = 1, v48 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local config1 = { text = "Fixed", isDismissable = false }
		local ShowNotificationResult1 = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult1 (ref), SetupResult (copy), config1 (copy)
			ShowNotificationResult1 = SetupResult.requests.showNotification(config1)
		end)
		local v49 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v49 (copy)
			SetupResult.host.advance(v49)
		end)
		local v50 = 120
		ActFunction(function()
			-- upvalues: v50 (copy), OtterModule (upval)
			for _ = 1, v50 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		FireEvent.mouseEnter((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")))
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationClose")).toBeNil()
		FireEvent.mouseLeave((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")))
	end)
	ItFunction("dismisses as the user on a touch swipe Up or Right, not Left or Down", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), v2 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local List = {}
		
		local function _(Text)
			-- upvalues: List (copy)
			return {
				text = Text,
				onDismissed = function(p5)
					-- upvalues: List (upval), Text (copy)
					table.insert(List, `{Text} {p5}`)
				end
			}
		end
		
		local Text = "left"
		local config = {
			text = "left",
			onDismissed = function(p5)
				-- upvalues: List (copy), Text (copy)
				table.insert(List, `{Text} {p5}`)
			end
		}
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v51 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v51 (copy)
			SetupResult.host.advance(v51)
		end)
		local v52 = 120
		ActFunction(function()
			-- upvalues: v52 (copy), OtterModule (upval)
			for _ = 1, v52 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local Left = Enum.SwipeDirection.Left
		ActFunction(function()
			-- upvalues: v2 (upval), Left (copy)
			v2.swipe(Left)
		end)
		local Down = Enum.SwipeDirection.Down
		ActFunction(function()
			-- upvalues: v2 (upval), Down (copy)
			v2.swipe(Down)
		end)
		ExpectFunction(List).toEqual({})
		local Up = Enum.SwipeDirection.Up
		ActFunction(function()
			-- upvalues: v2 (upval), Up (copy)
			v2.swipe(Up)
		end)
		ExpectFunction(List).toEqual({ "left user" })
		local v53 = 120
		ActFunction(function()
			-- upvalues: v53 (copy), OtterModule (upval)
			for _ = 1, v53 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local Text1 = "right"
		local config1 = {
			text = "right",
			onDismissed = function(p5)
				-- upvalues: List (copy), Text1 (copy)
				table.insert(List, `{Text1} {p5}`)
			end
		}
		local ShowNotificationResult1 = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult1 (ref), SetupResult (copy), config1 (copy)
			ShowNotificationResult1 = SetupResult.requests.showNotification(config1)
		end)
		local v54 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v54 (copy)
			SetupResult.host.advance(v54)
		end)
		local v55 = 120
		ActFunction(function()
			-- upvalues: v55 (copy), OtterModule (upval)
			for _ = 1, v55 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local Right = Enum.SwipeDirection.Right
		ActFunction(function()
			-- upvalues: v2 (upval), Right (copy)
			v2.swipe(Right)
		end)
		ExpectFunction(List).toEqual({ "left user", "right user" })
	end)
	ItFunction("draws the title, the text and at most two actions, and runs onActivated on a body tap", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.render()
		local List = {}
		
		local function _(Text)
			-- upvalues: List (copy)
			return {
				text = Text,
				onActivated = function()
					-- upvalues: List (upval), Text (copy)
					table.insert(List, Text)
				end
			}
		end
		
		local Text = "this is a mock button"
		local Text1 = "second"
		local Text2 = "third"
		local config = {
			title = "this is a title",
			text = "this is a label",
			actions = {
				{
					text = "this is a mock button",
					onActivated = function()
						-- upvalues: List (copy), Text (copy)
						table.insert(List, Text)
					end
				},
				{
					text = "second",
					onActivated = function()
						-- upvalues: List (copy), Text1 (copy)
						table.insert(List, Text1)
					end
				},
				{
					text = "third",
					onActivated = function()
						-- upvalues: List (copy), Text2 (copy)
						table.insert(List, Text2)
					end
				}
			},
			onActivated = function()
				-- upvalues: List (copy)
				table.insert(List, "body")
			end
		}
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v56 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v56 (copy)
			SetupResult.host.advance(v56)
		end)
		local v57 = 120
		ActFunction(function()
			-- upvalues: v57 (copy), OtterModule (upval)
			for _ = 1, v57 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("this is a title")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("this is a label")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("second")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByText("third")).toBeNil()
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("this is a mock button"))
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("this is a label"))
		ExpectFunction(List).toEqual({ "this is a mock button", "body" })
	end)
	ItFunction("appends a countdown action's whole seconds left and counts down to 0 on the host clock", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local SetupResult = setup(nil, {
			["en-us"] = {
				["Feature.Notifications.Label.SecondsAbbreviated"] = "unit"
			}
		})
		SetupResult.render()
		local config = {
			text = "Join your friend",
			duration = 60000,
			actions = {
				{
					text = "Join",
					countdownSec = 3,
					onActivated = function() end
				},
				{
					text = "Later",
					onActivated = function() end
				}
			}
		}
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v58 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v58 (copy)
			SetupResult.host.advance(v58)
		end)
		local v59 = 120
		ActFunction(function()
			-- upvalues: v59 (copy), OtterModule (upval)
			for _ = 1, v59 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local ShowNotificationResult1 = ShowNotificationResult
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Join (3unit)")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Later")).toBeDefined()
		local v60 = 1.4
		ActFunction(function()
			-- upvalues: SetupResult (copy), v60 (copy)
			SetupResult.host.advance(v60)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Join (2unit)")).toBeDefined()
		local v61 = 0.2
		ActFunction(function()
			-- upvalues: SetupResult (copy), v61 (copy)
			SetupResult.host.advance(v61)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Join (1unit)")).toBeDefined()
		local v62 = 10
		ActFunction(function()
			-- upvalues: SetupResult (copy), v62 (copy)
			SetupResult.host.advance(v62)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Join (0unit)")).toBeDefined()
		ExpectFunction(SetupResult.layout.notificationCountdowns(false)).toEqual({ 0 })
		ActFunction(function()
			-- upvalues: ShowNotificationResult1 (copy)
			ShowNotificationResult1.update({
				text = "Join your friend",
				duration = 60000,
				actions = {
					{
						text = "Join",
						countdownSec = 5,
						onActivated = function() end
					}
				}
			})
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Join (5unit)")).toBeDefined()
	end)
	
	local function gamepadActions()
		return {
			{
				text = "Later",
				onActivated = function() end
			},
			{
				text = "Join",
				variant = "Growth",
				onActivated = function() end
			}
		}
	end
	
	local function _(p5)
		-- upvalues: ReactTestingLibraryModule (upval)
		return ReactTestingLibraryModule.within(p5.overlay).getByTestId("NotificationHoldProgress--end-cap").Rotation
	end
	
	ItFunction("draws the hold progress on the card while Select is held, for Directional input and actions only", function()
		-- upvalues: setup (upval), gamepadActions (copy), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Heartbeat (upval), DeliverSignalsModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		SetupResult.input.setPreferredInput("Directional")
		local config = { text = "Hello", actions = gamepadActions() }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v60 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v60 (copy)
			SetupResult.host.advance(v60)
		end)
		local v61 = 120
		ActFunction(function()
			-- upvalues: v61 (copy), OtterModule (upval)
			for _ = 1, v61 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local ShowNotificationResult1 = ShowNotificationResult
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationHold")).never.toBeNil()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.setNotificationHeldSince(SetupResult.host.clock.now())
		end)
		local v62 = 0.4375
		ActFunction(function()
			-- upvalues: SetupResult (copy), v62 (copy)
			SetupResult.host.advance(v62)
		end)
		ActFunction(function()
			-- upvalues: Heartbeat (upval)
			Heartbeat:Fire(0.016666666666666666)
		end)
		DeliverSignalsModule()
		ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NotificationHoldProgress--end-cap").Rotation - 90) < 1).toBe(true)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.setNotificationHeldSince(nil)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NotificationHoldProgress--end-cap").Rotation).toBe(0)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.input.setPreferredInput("Pointer")
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationHold")).toBeNil()
		ActFunction(function()
			-- upvalues: ShowNotificationResult1 (copy)
			ShowNotificationResult1.dismiss()
		end)
		local v63 = 120
		ActFunction(function()
			-- upvalues: v63 (copy), OtterModule (upval)
			for _ = 1, v63 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local config1 = { text = "No actions" }
		local ShowNotificationResult2 = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult2 (ref), SetupResult (copy), config1 (copy)
			ShowNotificationResult2 = SetupResult.requests.showNotification(config1)
		end)
		local v64 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v64 (copy)
			SetupResult.host.advance(v64)
		end)
		local v65 = 120
		ActFunction(function()
			-- upvalues: v65 (copy), OtterModule (upval)
			for _ = 1, v65 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.input.setPreferredInput("Directional")
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationHold")).toBeNil()
	end)
	ItFunction("dims the hold glyph in focus mode", function()
		-- upvalues: setup (upval), gamepadActions (copy), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		SetupResult.input.setPreferredInput("Directional")
		local config = { text = "Hello", actions = gamepadActions() }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v66 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v66 (copy)
			SetupResult.host.advance(v66)
		end)
		local v67 = 120
		ActFunction(function()
			-- upvalues: v67 (copy), OtterModule (upval)
			for _ = 1, v67 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local NotificationHoldByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NotificationHold")
		ExpectFunction(NotificationHoldByTestId.GroupTransparency).toBe(0)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.setNotificationFocused(true)
		end)
		ExpectFunction(NotificationHoldByTestId.GroupTransparency).toBe(0.5)
	end)
	ItFunction("registers the actions as an isolated selection group and the default action as the focus target", function()
		-- upvalues: setup (upval), gamepadActions (copy), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { text = "Hello", actions = gamepadActions() }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v68 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v68 (copy)
			SetupResult.host.advance(v68)
		end)
		local v69 = 120
		ActFunction(function()
			-- upvalues: v69 (copy), OtterModule (upval)
			for _ = 1, v69 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local ShowNotificationResult1 = ShowNotificationResult
		local FocusFrames = SetupResult.layout.focusFrames
		local NotificationResult = FocusFrames.notification(false)
		ExpectFunction(NotificationResult).never.toBeNil()
		ExpectFunction(NotificationResult.SelectionGroup).toBe(true)
		
		for _, value in { "Up", "Down", "Left", "Right" } do
			ExpectFunction(NotificationResult[`SelectionBehavior{value}`]).toBe(Enum.SelectionBehavior.Stop)
		end
		local NotificationTargetResult = FocusFrames.notificationTarget(false)
		ExpectFunction(NotificationTargetResult:IsDescendantOf(NotificationResult)).toBe(true)
		ExpectFunction(ReactTestingLibraryModule.within(NotificationTargetResult).queryByText("Join")).never.toBeNil()
		ActFunction(function()
			-- upvalues: ShowNotificationResult1 (copy)
			ShowNotificationResult1.dismiss()
		end)
		local v70 = 120
		ActFunction(function()
			-- upvalues: v70 (copy), OtterModule (upval)
			for _ = 1, v70 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(FocusFrames.notification(false)).toBeNil()
		ExpectFunction(FocusFrames.notificationTarget(false)).toBeNil()
	end)
	ItFunction("outside focus mode D-pad reaches nothing in the Notification; in focus mode only its actions", function()
		-- upvalues: setup (upval), gamepadActions (copy), ActFunction (upval), OtterModule (upval), CreateFakeEngineInterfaceModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.render()
		SetupResult.input.setPreferredInput("Directional")
		local List = {}
		local config = {
			text = "Hello",
			actions = gamepadActions(),
			onActivated = function()
				-- upvalues: List (copy)
				table.insert(List, "body")
			end
		}
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v71 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v71 (copy)
			SetupResult.host.advance(v71)
		end)
		local v72 = 120
		ActFunction(function()
			-- upvalues: v72 (copy), OtterModule (upval)
			for _ = 1, v72 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		local NotificationCard = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")
		ExpectFunction(FakeEngineInterfaceModule.navigable(NotificationCard)).toEqual({})
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.setNotificationFocused(true)
		end)
		local NotificationResult = SetupResult.layout.focusFrames.notification(false)
		local NavigableResult = FakeEngineInterfaceModule.navigable(NotificationCard)
		ExpectFunction(#NavigableResult).toBe(2)
		
		for _, value in NavigableResult do
			ExpectFunction(value:IsDescendantOf(NotificationResult)).toBe(true)
		end
		ExpectFunction(table.find(NavigableResult, (SetupResult.layout.focusFrames.notificationTarget(false)))).never.toBeNil()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.requests.setNotificationFocused(false)
		end)
		ExpectFunction(FakeEngineInterfaceModule.navigable(NotificationCard)).toEqual({})
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Hello"))
		ExpectFunction(List).toEqual({ "body" })
	end)
	ItFunction("hold Select selects the default action through the focus manager at once, and B returns focus", function()
		-- upvalues: setup (upval), CreateFakeEngineInterfaceModule (upval), CreateFocusManagerFunction (upval), CreateShellFocusModule (upval), SignalsModule (upval), List (upval), ActFunction (upval), ReactTestingLibraryModule (upval), gamepadActions (copy), OtterModule (upval), ExpectFunction (upval), RecordSelectionsModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		local Input = SetupResult.input
		Input.setPreferredInput("Directional")
		Input.setLastInput("Directional")
		Input.setLastInputMode("Focus")
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
		local FocusManager = CreateFocusManagerFunction({
			coreGui = FakeEngineInterfaceModule,
			playerGui = CreateFakeEngineInterfaceModule(),
			inputStore = Input,
			clock = SetupResult.host.clock,
			onExperienceLeave = SetupResult.host.lifecycle.onExperienceLeave
		})
		local ShellFocusModule = CreateShellFocusModule({
			layout = SetupResult.layout,
			manager = FocusManager,
			inputStore = Input,
			navigationBarShown = SignalsModule.createSignal(false)
		})
		table.insert(List, function()
			-- upvalues: ShellFocusModule (copy), FocusManager (copy), FakeEngineInterfaceModule (copy)
			ShellFocusModule.destroy()
			FocusManager.destroy()
			FakeEngineInterfaceModule.destroy()
		end)
		local v73 = 0.2
		ActFunction(function()
			-- upvalues: SetupResult (copy), v73 (copy)
			SetupResult.host.advance(v73)
		end)
		local PageButton = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("PageButton") or ReactTestingLibraryModule.screen.getByTestId("PageButton")
		ActFunction(function()
			-- upvalues: FakeEngineInterfaceModule (copy), PageButton (copy)
			FakeEngineInterfaceModule.setSelection(PageButton)
		end)
		local config = { text = "Hello", actions = gamepadActions() }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v74 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v74 (copy)
			SetupResult.host.advance(v74)
		end)
		local v75 = 120
		ActFunction(function()
			-- upvalues: v75 (copy), OtterModule (upval)
			for _ = 1, v75 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(PageButton)
		local RecordSelectionsModuleResult = RecordSelectionsModule(FakeEngineInterfaceModule, SetupResult.host.clock)
		table.insert(List, RecordSelectionsModuleResult.stop)
		
		local function HoldResult() end
		
		ActFunction(function()
			-- upvalues: HoldResult (ref), FakeEngineInterfaceModule (copy)
			HoldResult = FakeEngineInterfaceModule.hold(Enum.KeyCode.ButtonSelect)
		end)
		local v76 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v76 (copy)
			SetupResult.host.advance(v76)
		end)
		ActFunction(HoldResult)
		RecordSelectionsModuleResult.stop()
		ExpectFunction(SetupResult.requests.notificationFocused(false)).toBe(true)
		local NotificationTargetResult = SetupResult.layout.focusFrames.notificationTarget(false)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(NotificationTargetResult)
		ExpectFunction(#RecordSelectionsModuleResult.log).toBe(1)
		ExpectFunction(RecordSelectionsModuleResult.log[1].selection).toBe(NotificationTargetResult)
		ActFunction(function()
			-- upvalues: FakeEngineInterfaceModule (copy)
			FakeEngineInterfaceModule.press(Enum.KeyCode.ButtonB)
		end)
		local v77 = 0.2
		ActFunction(function()
			-- upvalues: SetupResult (copy), v77 (copy)
			SetupResult.host.advance(v77)
		end)
		ExpectFunction(SetupResult.requests.notificationFocused(false)).toBe(false)
		ExpectFunction(FakeEngineInterfaceModule.getSelection()).toBe(PageButton)
	end)
	ItFunction("caps the title and the text at two lines each", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { title = "title", text = string.rep("word ", 400) }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v76 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v76 (copy)
			SetupResult.host.advance(v76)
		end)
		local v77 = 120
		ActFunction(function()
			-- upvalues: v77 (copy), OtterModule (upval)
			for _ = 1, v77 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		
		for _, value in { "NotificationTitle", "NotificationText" } do
			local ByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId(value .. "--size-constraint")
			ExpectFunction(ByTestId.MaxSize.Y > 0 and ByTestId.MaxSize.Y <= 40).toBe(true)
		end
	end)
	ItFunction("keeps two full lines of title and text at the largest preferred text size, nothing overflowing", function()
		-- upvalues: SetTestPreferredTextSizeModule (upval), List (upval), setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), WaitForLayoutModule (upval), ExpectFunction (upval), FindOverflowModule (upval)
		table.insert(List, (SetTestPreferredTextSizeModule(Enum.PreferredTextSize.Largest)))
		local SetupResult = setup()
		SetupResult.render()
		local config = { title = "title", text = "text" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v78 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v78 (copy)
			SetupResult.host.advance(v78)
		end)
		local v79 = 120
		ActFunction(function()
			-- upvalues: v79 (copy), OtterModule (upval)
			for _ = 1, v79 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local ShowNotificationResult1 = ShowNotificationResult
		local NotificationCard = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("NotificationCard")
		WaitForLayoutModule(NotificationCard)
		local t = {}
		
		for _, value in { "NotificationTitle", "NotificationText" } do
			t[value] = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId(value).AbsoluteSize.Y
		end
		local Repeated = string.rep("word ", 400)
		ActFunction(function()
			-- upvalues: ShowNotificationResult1 (copy), Repeated (copy)
			ShowNotificationResult1.update({ title = Repeated, text = Repeated })
		end)
		local v80 = 10
		ActFunction(function()
			-- upvalues: v80 (copy), OtterModule (upval)
			for _ = 1, v80 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		WaitForLayoutModule(NotificationCard)
		
		for Id, value1 in t do
			local Y = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId(Id).AbsoluteSize.Y
			ExpectFunction({
				id = Id,
				twoLines = 2 * value1 - 1 <= Y and Y < 3 * value1
			}).toEqual({ twoLines = true, id = Id })
		end
		ExpectFunction(FindOverflowModule(NotificationCard, { isScreen = false })).toEqual({})
	end)
	ItFunction("draws the media image 40 px beside the text", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { text = "Hello", media = "rbxassetid://1" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v81 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v81 (copy)
			SetupResult.host.advance(v81)
		end)
		local v82 = 120
		ActFunction(function()
			-- upvalues: v82 (copy), OtterModule (upval)
			for _ = 1, v82 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local NotificationMediaByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NotificationMedia")
		ExpectFunction(math.abs(NotificationMediaByTestId.AbsoluteSize.X - 40) < 1).toBe(true)
		ExpectFunction(math.abs(NotificationMediaByTestId.AbsoluteSize.Y - 40) < 1).toBe(true)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Hello")).toBeDefined()
	end)
end)
DescribeFunction("NotificationEntry budget", function()
	-- upvalues: ItFunction (copy), setup (copy), SignalsReactModule (copy), ActFunction (copy), OtterModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD hold at most lua-apps' 3 subscriptions for one card mount (the entry's own drawnNotification read is per entry)", function()
		-- upvalues: setup (upval), SignalsReactModule (upval), ActFunction (upval), OtterModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local t = {}
		local List = {}
		
		for _, value in { "useSignalState", "useSignalBinding" } do
			local SignalsReactModuleEntry = SignalsReactModule[value]
			
			SignalsReactModule[value] = function(...)
				-- upvalues: t (copy), SignalsReactModuleEntry (copy)
				if string.match(debug.info(2, "s"), "%.NotificationEntry$") and debug.info(2, "n") == "Card" then
					t[debug.info(2, "l")] = true
				end
				return SignalsReactModuleEntry(...)
			end
			
			table.insert(List, function()
				-- upvalues: SignalsReactModule (copy), value (copy), SignalsReactModuleEntry (copy)
				SignalsReactModule[value] = SignalsReactModuleEntry
			end)
		end
		SetupResult.render()
		local config = { text = "Hello" }
		local ShowNotificationResult = nil
		ActFunction(function()
			-- upvalues: ShowNotificationResult (ref), SetupResult (copy), config (copy)
			ShowNotificationResult = SetupResult.requests.showNotification(config)
		end)
		local v81 = 1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v81 (copy)
			SetupResult.host.advance(v81)
		end)
		local v82 = 120
		ActFunction(function()
			-- upvalues: v82 (copy), OtterModule (upval)
			for _ = 1, v82 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local Count = 0
		
		for _ in t do
			Count += 1
		end
		for _, value1 in List do
			value1()
		end
		ExpectFunction(Count).toBeGreaterThan(0)
		ExpectFunction(Count).toBeLessThanOrEqual(3)
	end)
end)