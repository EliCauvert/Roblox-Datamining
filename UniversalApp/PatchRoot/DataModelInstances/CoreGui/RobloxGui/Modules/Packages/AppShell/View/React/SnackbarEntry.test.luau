local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local SettleEntriesModule = require(Parent.Dev.AppShellDev.View.React.settleEntries)
local v1 = require(Parent.Dev.AppShellDev.View.React.createSwipeDriver)()
Jest.mock(script.Parent.swipeHandler, function()
	-- upvalues: v1 (copy), Jest (copy)
	return v1.wrap((Jest.requireActual(script.Parent.swipeHandler)))
end)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local NotificationLayerModule = require(script.Parent.notificationLayer)
local NewStart = NotificationLayerModule.start + 99
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local OtterModule = require(Parent.Otter)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CreateClickWhenLaidOutModule = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local v2 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = CreateClickWhenLaidOutModule(ReactTestingLibraryModule.fireEvent)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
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
		AppLayoutsModule.transient("Gate", {
			isDismissible = false,
			dialog = { testId = "GateDialog" }
		}),
		AppLayoutsModule.transient("Share", {
			sheet = { preferCenterSheet = true, testId = "ShareSheet" }
		})
	}
})

local function setup(p1, p2)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CoreGui (copy), List (copy), TypedReactModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), OverlayStyleLinkModule (copy), AppShellRootModule (copy), SettleEntriesModule (copy), v2 (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(390, 844) }, {
		createTransientRequests = CreateTransientRequestsModule,
		localeTables = { ["en-us"] = { SavedTitle = "Saved" } }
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
			coreUiTop = p2 or 0
		}),
		overscanMargin = SignalsModule.createSignal(p1 or { left = 0, top = 0, right = 0, bottom = 0 })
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
	
	local function renderEntry(p3)
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), PageActivations (copy)
		return if p3.name == "Home" then TypedReactModule.createElement(FoundationModule.Button, {
			text = "Page action",
			testId = "PageButton",
			onActivated = function()
				-- upvalues: PageActivations (upval)
				PageActivations.count += 1
			end
		}) else TypedReactModule.createElement("TextLabel", { Text = p3.name, Size = UDim2.fromOffset(100, 40) })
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
		layout = RootLayoutModule,
		overlay = FoundationOverlay,
		pageActivations = PageActivations,
		render = function()
			-- upvalues: renderRoot (copy), SettleEntriesModule (upval), RootLayoutModule (copy), v2 (upval)
			local RenderRootResult = renderRoot()
			SettleEntriesModule(RootLayoutModule, v2)
			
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
	return (ReactTestingLibraryModule.within(p1.overlay).queryByTestId("SnackbarLayer"))
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return (ReactTestingLibraryModule.within(p1.overlay).getByTestId("SnackbarSlider"))
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return ReactTestingLibraryModule.within(p1.overlay).getByTestId("--foundation-snackbar--title").Text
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
		p2.host.showSnackbar(p3)
	end)
end

local _ = function(p2)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p2 (copy)
		p2.layout.removeSnackbar()
	end)
end

local _ = function(p2)
	-- upvalues: ActFunction (copy), v1 (copy)
	ActFunction(function()
		-- upvalues: v1 (upval), p2 (copy)
		v1.swipe(p2)
	end)
end

local _ = function(p2, p3)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p2 (copy), p3 (copy)
		p2.host.advance(p3)
	end)
end

DescribeFunction("SnackbarEntry", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), ActFunction (copy), NotificationLayerModule (copy), NewStart (copy), UserInputService (copy), FoundationModule (copy), OtterModule (copy), Callback1 (copy), v1 (copy)
	ItFunction("draws in Foundation's overlay at the Notification elevation only while one is current", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), ActFunction (upval), NotificationLayerModule (upval), NewStart (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer"))).toBeNil()
		local config = { title = "Saved", isLocalized = true }
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		local SnackbarLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer")
		ExpectFunction(SnackbarLayer.Parent).toBe(SetupResult.overlay)
		ExpectFunction(NotificationLayerModule.start <= SnackbarLayer.ZIndex and SnackbarLayer.ZIndex <= NewStart).toBe(true)
		ExpectFunction(SnackbarLayer.BackgroundTransparency).toBe(1)
		ExpectFunction(SnackbarLayer:IsDescendantOf((RenderResult.container:FindFirstChild("Shell", true)))).toBe(false)
		ExpectFunction(SnackbarLayer:FindFirstAncestorWhichIsA("ScreenGui")).toBe(SetupResult.overlay)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.layout.removeSnackbar()
		end)
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer"))).toBeNil()
	end)
	ItFunction("draws above every Dialog, Sheet and scrim of both layers, a gate's too", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showSheet("Share")
			SetupResult.host.showSheet("Share", nil, { isAppWide = true })
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showDialog({ route = "Notice" })
			SetupResult.host.showDialog({ route = "Gate" })
		end)
		local config = { title = "Saved", isLocalized = true }
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NoticeDialog--backdrop")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("GateDialog--backdrop")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getAllByTestId("ShareSheet--center-sheet-container")).toHaveLength(2)
		local SnackbarLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer")
		
		local function _(Parent)
			-- upvalues: SetupResult (copy)
			local Parent1 = Parent
			while Parent1.Parent ~= SetupResult.overlay do
				Parent1 = Parent1.Parent
			end
			return Parent1
		end
		
		local List = {
			ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NoticeDialog--backdrop"),
			ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("GateDialog--backdrop")
		}
		
		for _, value in ReactTestingLibraryModule.within(SetupResult.overlay).getAllByTestId("ShareSheet--center-sheet-container") do
			table.insert(List, value)
		end
		for _, value1 in List do
			local Parent = value1
			while Parent.Parent ~= SetupResult.overlay do
				Parent = Parent.Parent
			end
			ExpectFunction(Parent ~= SnackbarLayer).toBe(true)
			local Parent1 = value1
			while Parent1.Parent ~= SetupResult.overlay do
				Parent1 = Parent1.Parent
			end
			ExpectFunction(Parent1.ZIndex < SnackbarLayer.ZIndex).toBe(true)
		end
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("Saved")
	end)
	ItFunction("passes the localized title and the icon to Foundation Snackbar, top centre under the status bar", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), UserInputService (upval), FoundationModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { title = "SavedTitle" }
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("Saved")
		local FoundationSnackbarByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar")
		ExpectFunction(FoundationSnackbarByTestId.AnchorPoint).toEqual(Vector2.new(0.5, 0))
		ExpectFunction(FoundationSnackbarByTestId.Position).toEqual(UDim2.new(0.5, 0, 0, UserInputService.StatusBarSize.Y + 20))
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-snackbar--icon")).toBeNil()
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-snackbar--buttons")).toBeNil()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.layout.removeSnackbar()
		end)
		local config1 = {
			title = "SavedTitle",
			isLocalized = true,
			icon = FoundationModule.Enums.IconName.CircleMinus
		}
		ActFunction(function()
			-- upvalues: SetupResult (copy), config1 (copy)
			SetupResult.host.showSnackbar(config1)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("SavedTitle")
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-snackbar--icon")).never.toBeNil()
	end)
	ItFunction("adds how far the core UI safe area starts below the device one to its top offset", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), UserInputService (upval)
		for _, value in { 0, 36 } do
			local SetupResult = setup(nil, value)
			SetupResult.render()
			local config = { title = "SavedTitle" }
			ActFunction(function()
				-- upvalues: SetupResult (copy), config (copy)
				SetupResult.host.showSnackbar(config)
			end)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar").Position).toEqual(UDim2.new(0.5, 0, 0, value + UserInputService.StatusBarSize.Y + 20))
			ReactTestingLibraryModule.cleanup()
		end
	end)
	ItFunction("draws the same in Foundation's overlay with a console's overscan margin", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function drawn(p2)
			-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval)
			local SetupResult = setup(p2)
			SetupResult.render()
			local config = { title = "SavedTitle" }
			ActFunction(function()
				-- upvalues: SetupResult (copy), config (copy)
				SetupResult.host.showSnackbar(config)
			end)
			local v3 = 60
			ActFunction(function()
				-- upvalues: v3 (copy), OtterModule (upval)
				for _ = 1, v3 do
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end
			end)
			local FoundationSnackbarByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar")
			local config1 = {
				position = FoundationSnackbarByTestId.AbsolutePosition,
				size = FoundationSnackbarByTestId.AbsoluteSize,
				slider = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SnackbarSlider").Size
			}
			ReactTestingLibraryModule.cleanup()
			
			return config1
		end
		
		ExpectFunction((drawn({ left = 20, top = 42, right = 20, bottom = 42 }))).toEqual((drawn(nil)))
	end)
	ItFunction("pops the Snackbar in at once by default and slides it in with slideIn", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), OtterModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { title = "Saved", isLocalized = true }
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SnackbarSlider").Position.Y.Scale).toBe(-1)
		local v3 = 1
		ActFunction(function()
			-- upvalues: v3 (copy), OtterModule (upval)
			for _ = 1, v3 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SnackbarSlider").Position.Y.Scale > -0.01).toBe(true)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.layout.removeSnackbar()
		end)
		local config1 = {
			title = "Saved",
			isLocalized = true,
			shouldSlideIn = true
		}
		ActFunction(function()
			-- upvalues: SetupResult (copy), config1 (copy)
			SetupResult.host.showSnackbar(config1)
		end)
		local v4 = 1
		ActFunction(function()
			-- upvalues: v4 (copy), OtterModule (upval)
			for _ = 1, v4 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SnackbarSlider").Position.Y.Scale < -0.9).toBe(true)
		local v5 = 120
		ActFunction(function()
			-- upvalues: v5 (copy), OtterModule (upval)
			for _ = 1, v5 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SnackbarSlider").Position.Y.Scale > -0.01).toBe(true)
	end)
	ItFunction("dismisses after 3 s from the settled entry, slides out, then shows the next queued Snackbar", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { title = "First", isLocalized = true }
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		local config1 = { title = "Second", isLocalized = true }
		ActFunction(function()
			-- upvalues: SetupResult (copy), config1 (copy)
			SetupResult.host.showSnackbar(config1)
		end)
		local v6 = 5
		ActFunction(function()
			-- upvalues: v6 (copy), OtterModule (upval)
			for _ = 1, v6 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local v7 = 2.9
		ActFunction(function()
			-- upvalues: SetupResult (copy), v7 (copy)
			SetupResult.host.advance(v7)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("First")
		local v8 = 0.1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v8 (copy)
			SetupResult.host.advance(v8)
		end)
		local v9 = 5
		ActFunction(function()
			-- upvalues: v9 (copy), OtterModule (upval)
			for _ = 1, v9 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("Second")
		local v10 = 5
		ActFunction(function()
			-- upvalues: v10 (copy), OtterModule (upval)
			for _ = 1, v10 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local v11 = 2.9
		ActFunction(function()
			-- upvalues: SetupResult (copy), v11 (copy)
			SetupResult.host.advance(v11)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("Second")
		local v12 = 0.1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v12 (copy)
			SetupResult.host.advance(v12)
		end)
		local v13 = 5
		ActFunction(function()
			-- upvalues: v13 (copy), OtterModule (upval)
			for _ = 1, v13 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer"))).toBeNil()
	end)
	ItFunction("draws the action, dismisses on it and calls onActivated, not onDismissed; dismissAfterSec replaces the 3 s", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), Callback1 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local List = {}
		
		local function message(Title, DismissAfterSec)
			-- upvalues: List (copy)
			return {
				isLocalized = true,
				title = Title,
				dismissAfterSec = DismissAfterSec,
				action = {
					label = "Act",
					onActivated = function()
						-- upvalues: List (upval), Title (copy)
						table.insert(List, Title .. " activated")
					end
				},
				onDismissed = function()
					-- upvalues: List (upval), Title (copy)
					table.insert(List, Title .. " dismissed")
				end
			}
		end
		
		local First = message("First", nil)
		ActFunction(function()
			-- upvalues: SetupResult (copy), First (copy)
			SetupResult.host.showSnackbar(First)
		end)
		local Second = message("Second", 5)
		ActFunction(function()
			-- upvalues: SetupResult (copy), Second (copy)
			SetupResult.host.showSnackbar(Second)
		end)
		local v14 = 5
		ActFunction(function()
			-- upvalues: v14 (copy), OtterModule (upval)
			for _ = 1, v14 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		Callback1((ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--action")))
		local v15 = 5
		ActFunction(function()
			-- upvalues: v15 (copy), OtterModule (upval)
			for _ = 1, v15 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(List).toEqual({ "First activated" })
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("Second")
		local v16 = 5
		ActFunction(function()
			-- upvalues: v16 (copy), OtterModule (upval)
			for _ = 1, v16 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local v17 = 4.9
		ActFunction(function()
			-- upvalues: SetupResult (copy), v17 (copy)
			SetupResult.host.advance(v17)
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("Second")
		local v18 = 0.1
		ActFunction(function()
			-- upvalues: SetupResult (copy), v18 (copy)
			SetupResult.host.advance(v18)
		end)
		local v19 = 5
		ActFunction(function()
			-- upvalues: v19 (copy), OtterModule (upval)
			for _ = 1, v19 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(List).toEqual({ "First activated", "Second dismissed" })
	end)
	ItFunction("does not run the action after the Snackbar was dismissed, while it slides out", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ReactTestingLibraryModule (upval), Callback1 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		local List = {}
		local config = {
			title = "Gone",
			isLocalized = true,
			action = {
				label = "Act",
				onActivated = function()
					-- upvalues: List (copy)
					table.insert(List, "activated")
				end
			},
			onDismissed = function()
				-- upvalues: List (copy)
				table.insert(List, "dismissed")
			end
		}
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		local v20 = 5
		ActFunction(function()
			-- upvalues: v20 (copy), OtterModule (upval)
			for _ = 1, v20 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local v21 = 3
		ActFunction(function()
			-- upvalues: SetupResult (copy), v21 (copy)
			SetupResult.host.advance(v21)
		end)
		Callback1((ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--action")))
		local v22 = 5
		ActFunction(function()
			-- upvalues: v22 (copy), OtterModule (upval)
			for _ = 1, v22 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(List).toEqual({ "dismissed" })
	end)
	ItFunction("draws the close control only when asked and closing dismisses without the action", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.render()
		local List = {}
		
		local function request(ShouldShowCloseAffordance)
			-- upvalues: List (copy)
			return {
				title = "Closable",
				isLocalized = true,
				shouldShowCloseAffordance = ShouldShowCloseAffordance,
				action = {
					label = "Act",
					onActivated = function()
						-- upvalues: List (upval)
						table.insert(List, "activated")
					end
				},
				onDismissed = function()
					-- upvalues: List (upval)
					table.insert(List, "dismissed")
				end
			}
		end
		
		local RequestResult = request(nil)
		ActFunction(function()
			-- upvalues: SetupResult (copy), RequestResult (copy)
			SetupResult.host.showSnackbar(RequestResult)
		end)
		local v23 = 5
		ActFunction(function()
			-- upvalues: v23 (copy), OtterModule (upval)
			for _ = 1, v23 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-snackbar--close-affordance")).toBeNil()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.layout.removeSnackbar()
		end)
		local RequestResult1 = request(false)
		ActFunction(function()
			-- upvalues: SetupResult (copy), RequestResult1 (copy)
			SetupResult.host.showSnackbar(RequestResult1)
		end)
		local v24 = 5
		ActFunction(function()
			-- upvalues: v24 (copy), OtterModule (upval)
			for _ = 1, v24 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("--foundation-snackbar--close-affordance")).toBeNil()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.layout.removeSnackbar()
		end)
		local RequestResult2 = request(true)
		ActFunction(function()
			-- upvalues: SetupResult (copy), RequestResult2 (copy)
			SetupResult.host.showSnackbar(RequestResult2)
		end)
		local v25 = 5
		ActFunction(function()
			-- upvalues: v25 (copy), OtterModule (upval)
			for _ = 1, v25 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--close-affordance"))
		local v26 = 120
		ActFunction(function()
			-- upvalues: v26 (copy), OtterModule (upval)
			for _ = 1, v26 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(List).toEqual({ "dismissed" })
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer"))).toBeNil()
	end)
	ItFunction("slides a slideIn Snackbar back up on the same spring before it is removed", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = {
			title = "Sliding",
			isLocalized = true,
			shouldSlideIn = true
		}
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		local v27 = 120
		ActFunction(function()
			-- upvalues: v27 (copy), OtterModule (upval)
			for _ = 1, v27 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local v28 = 3
		ActFunction(function()
			-- upvalues: SetupResult (copy), v28 (copy)
			SetupResult.host.advance(v28)
		end)
		local v29 = 1
		ActFunction(function()
			-- upvalues: v29 (copy), OtterModule (upval)
			for _ = 1, v29 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer"))).never.toBeNil()
		local Scale = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SnackbarSlider").Position.Y.Scale
		ExpectFunction(Scale < 0 and Scale > -0.5).toBe(true)
		local v30 = 120
		ActFunction(function()
			-- upvalues: v30 (copy), OtterModule (upval)
			for _ = 1, v30 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer"))).toBeNil()
	end)
	ItFunction("dismisses on a touch swipe up, then shows the next", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), v1 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = { title = "First", isLocalized = true }
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		local config1 = { title = "Second", isLocalized = true }
		ActFunction(function()
			-- upvalues: SetupResult (copy), config1 (copy)
			SetupResult.host.showSnackbar(config1)
		end)
		local v31 = 5
		ActFunction(function()
			-- upvalues: v31 (copy), OtterModule (upval)
			for _ = 1, v31 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local Right = Enum.SwipeDirection.Right
		ActFunction(function()
			-- upvalues: v1 (upval), Right (copy)
			v1.swipe(Right)
		end)
		local v32 = 5
		ActFunction(function()
			-- upvalues: v32 (copy), OtterModule (upval)
			for _ = 1, v32 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("First")
		local Up = Enum.SwipeDirection.Up
		ActFunction(function()
			-- upvalues: v1 (upval), Up (copy)
			v1.swipe(Up)
		end)
		local v33 = 10
		ActFunction(function()
			-- upvalues: v33 (copy), OtterModule (upval)
			for _ = 1, v33 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar--title").Text).toBe("Second")
	end)
	ItFunction("starts the 3 s only once a slideIn entry settles", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), OtterModule (upval)
		local SetupResult = setup()
		SetupResult.render()
		local config = {
			title = "Sliding",
			isLocalized = true,
			shouldSlideIn = true
		}
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		local v34 = 3
		ActFunction(function()
			-- upvalues: SetupResult (copy), v34 (copy)
			SetupResult.host.advance(v34)
		end)
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer"))).never.toBeNil()
		local v35 = 120
		ActFunction(function()
			-- upvalues: v35 (copy), OtterModule (upval)
			for _ = 1, v35 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local v36 = 3
		ActFunction(function()
			-- upvalues: SetupResult (copy), v36 (copy)
			SetupResult.host.advance(v36)
		end)
		local v37 = 120
		ActFunction(function()
			-- upvalues: v37 (copy), OtterModule (upval)
			for _ = 1, v37 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer"))).toBeNil()
	end)
	ItFunction("keeps the page under a showing Snackbar taking input, with no input block or focus root (NAV-035)", function()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Callback1 (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		local config = { title = "Saved", isLocalized = true }
		ActFunction(function()
			-- upvalues: SetupResult (copy), config (copy)
			SetupResult.host.showSnackbar(config)
		end)
		local v38 = 5
		ActFunction(function()
			-- upvalues: v38 (copy), OtterModule (upval)
			for _ = 1, v38 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("SnackbarLayer").Active).toBe(false)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("SnackbarSlider").Active).toBe(false)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("--foundation-snackbar").Selectable).toBe(false)
		Callback1(RenderResult.getByTestId("PageButton"))
		ExpectFunction(SetupResult.pageActivations.count).toBe(1)
	end)
end)