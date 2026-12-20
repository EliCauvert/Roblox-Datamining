local Parent = script:FindFirstAncestor("AppShell").Parent
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local DATADIALOG = require(Parent.AppShell.transientRoutes).DATA_DIALOG
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateBumperNavigationModule = require(Parent.AppShell.createBumperNavigation)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateShellFocusModule = require(Parent.AppShell.createShellFocus)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local HeaderKeyOfModule = require(Parent.AppShell.headerKeyOf)
local FocusTargetFunction = require(Parent.AppShell.notificationGamepad).focusTarget
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateFocusManagerFunction = require(Parent.AppFocus.createFocusManager).createFocusManager
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local RecordSelectionsModule = require(Parent.Dev.AppFocusDev.recordSelections)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function _(Name, Parent)
	local Frame = Instance.new("Frame")
	Frame.Name = Name
	Frame.BackgroundTransparency = 1
	Frame.Selectable = true
	Frame.Size = UDim2.fromOffset(10, 10)
	Frame.Parent = Parent
	
	return Frame
end

local config = { Name = "AppBack" }
local list = { Enum.KeyCode.ButtonB, Enum.KeyCode.Escape, config }

local _ = function(p1, p2)
	-- upvalues: config (copy)
	if p2 == config then
		p1.shell.commands.handleBackButton()
		
		return
	else
		p1.coreGui.press(p2)
	end
end

local function setup(p1, OnBackUnconsumed)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CreateFakeInputStoreModule (copy), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerFunction (copy), CreateBumperNavigationModule (copy), CreateVisibleTabsModule (copy), CreateShellFocusModule (copy), HeaderKeyOfModule (copy), List (copy), DeliverSignalsModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Games" },
		contextual = { "Event" },
		pages = { AppLayoutsModule.page("Settings") },
		transients = {
			AppLayoutsModule.transient("Share"),
			AppLayoutsModule.transient("Menu", { sheet = {} }),
			AppLayoutsModule.transient("Peek", {
				promotesTo = "Event",
				sheet = { snapPoints = { 0.5, 1 } }
			}),
			AppLayoutsModule.transient("Alert", { dialog = {} }),
			AppLayoutsModule.transient("Gate", { isDismissible = false, dialog = {} }),
			AppLayoutsModule.transient("Ask", { dialog = {} }),
			AppLayoutsModule.transient("Invite", { dialog = {} }),
			AppLayoutsModule.transient("Call", { isAppWide = true, companion = {} }),
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		onBackUnconsumed = OnBackUnconsumed
	})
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
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Focus")
	local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
	local FocusManager = CreateFocusManagerFunction({
		coreGui = FakeEngineInterfaceModule,
		playerGui = CreateFakeEngineInterfaceModule(),
		inputStore = FakeInputStoreModule,
		clock = CallbackResult.clock,
		onExperienceLeave = CallbackResult.lifecycle.onExperienceLeave
	})
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Signal1, Signal2_1 = SignalsModule.createSignal(true)
	local ShellFocusModule = CreateShellFocusModule({
		layout = RootLayoutModule,
		manager = FocusManager,
		inputStore = FakeInputStoreModule,
		navigationBarShown = Signal,
		bumpers = if p1 then CreateBumperNavigationModule({
			shell = AppShellModule,
			visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
				return true
			end),
			navBarVisible = Signal,
			navBarIsRail = Signal1,
			inputMode = FakeInputStoreModule.getLastInputMode,
			textBoxFocused = FocusManager.typingGate.getTextBoxFocused,
			usesSpatialLayout = FakeInputStoreModule.getUsesSpatialLayout
		}) else nil
	})
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	local ScreenGui1 = Instance.new("ScreenGui")
	ScreenGui1.Parent = game:GetService("CoreGui")
	local Shell = Instance.new("Frame")
	Shell.Name = "Shell"
	Shell.BackgroundTransparency = 1
	Shell.Selectable = true
	Shell.Size = UDim2.fromOffset(10, 10)
	Shell.Parent = ScreenGui
	local AffixedLayer = Instance.new("Frame")
	AffixedLayer.Name = "AffixedLayer"
	AffixedLayer.BackgroundTransparency = 1
	AffixedLayer.Selectable = true
	AffixedLayer.Size = UDim2.fromOffset(10, 10)
	AffixedLayer.Parent = Shell
	local HeaderBar = Instance.new("Frame")
	HeaderBar.Name = "HeaderBar"
	HeaderBar.BackgroundTransparency = 1
	HeaderBar.Selectable = true
	HeaderBar.Size = UDim2.fromOffset(10, 10)
	HeaderBar.Parent = AffixedLayer
	local BackButton = Instance.new("Frame")
	BackButton.Name = "BackButton"
	BackButton.BackgroundTransparency = 1
	BackButton.Selectable = true
	BackButton.Size = UDim2.fromOffset(10, 10)
	BackButton.Parent = HeaderBar
	local NavigationBar = Instance.new("Frame")
	NavigationBar.Name = "NavigationBar"
	NavigationBar.BackgroundTransparency = 1
	NavigationBar.Selectable = true
	NavigationBar.Size = UDim2.fromOffset(10, 10)
	NavigationBar.Parent = AffixedLayer
	local NavButton = Instance.new("Frame")
	NavButton.Name = "NavButton"
	NavButton.BackgroundTransparency = 1
	NavButton.Selectable = true
	NavButton.Size = UDim2.fromOffset(10, 10)
	NavButton.Parent = NavigationBar
	local FocusFrames = RootLayoutModule.focusFrames
	FocusFrames.setRoot(Shell)
	FocusFrames.setNavigationBar(NavigationBar)
	local SetHeaderBarResult = nil
	table.insert(List, (SignalsModule.createEffect(function(p2)
		-- upvalues: HeaderKeyOfModule (upval), AppShellModule (copy), SetHeaderBarResult (ref), FocusFrames (copy), HeaderBar (copy)
		local HeaderKeyOfModuleResult = HeaderKeyOfModule(AppShellModule.state.contexts(p2), AppShellModule.active(p2).activePage.key)
		
		if SetHeaderBarResult then
			SetHeaderBarResult()
		end
		SetHeaderBarResult = FocusFrames.setHeaderBar(HeaderKeyOfModuleResult, HeaderBar)
	end)))
	table.insert(List, function()
		-- upvalues: ShellFocusModule (copy), FocusManager (copy), RootLayoutModule (copy), AppShellModule (copy), ScreenGui (copy), ScreenGui1 (copy)
		ShellFocusModule.destroy()
		FocusManager.destroy()
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		ScreenGui:Destroy()
		ScreenGui1:Destroy()
	end)
	
	return {
		host = CallbackResult,
		shell = AppShellModule,
		drawApp = function(p2)
			-- upvalues: AppShellModule (copy), ScreenGui1 (copy), FocusFrames (copy), DeliverSignalsModule (upval)
			local AppLayerResult = AppShellModule.appLayer(false)
			local Entry = AppLayerResult[#AppLayerResult].entry
			local Frame = Instance.new("Frame")
			Frame.Name = Entry.name
			Frame.BackgroundTransparency = 1
			Frame.Selectable = true
			Frame.Size = UDim2.fromOffset(10, 10)
			Frame.Parent = ScreenGui1
			local Button = Instance.new("Frame")
			Button.Name = "Button"
			Button.BackgroundTransparency = 1
			Button.Selectable = true
			Button.Size = UDim2.fromOffset(10, 10)
			Button.Parent = Frame
			local SetEntryResult = FocusFrames.setEntry(Entry.key, Frame)
			local SetDefaultResult = if p2 then FocusFrames.setDefault(Entry.key, Button) else nil
			DeliverSignalsModule()
			
			return Frame, Button, function()
				-- upvalues: SetDefaultResult (copy), SetEntryResult (copy), Frame (copy), DeliverSignalsModule (upval)
				if SetDefaultResult then
					SetDefaultResult()
				end
				SetEntryResult()
				Frame:Destroy()
				DeliverSignalsModule()
			end
		end,
		frames = FocusFrames,
		inputStore = FakeInputStoreModule,
		drawTethered = function(p2)
			-- upvalues: ScreenGui1 (copy), FocusFrames (copy), DeliverSignalsModule (upval), List (upval)
			local Frame = Instance.new("Frame")
			Frame.Name = `Tethered{p2}`
			Frame.BackgroundTransparency = 1
			Frame.Selectable = true
			Frame.Size = UDim2.fromOffset(10, 10)
			Frame.Parent = ScreenGui1
			local Item = Instance.new("Frame")
			Item.Name = "Item"
			Item.BackgroundTransparency = 1
			Item.Selectable = true
			Item.Size = UDim2.fromOffset(10, 10)
			Item.Parent = Frame
			local SetTetheredResult = FocusFrames.setTethered(p2, Frame)
			DeliverSignalsModule()
			table.insert(List, function()
				-- upvalues: SetTetheredResult (copy)
				SetTetheredResult()
			end)
			
			return Frame, Item
		end,
		coreGui = FakeEngineInterfaceModule,
		manager = FocusManager,
		screen = ScreenGui,
		overlay = ScreenGui1,
		shellFocus = ShellFocusModule,
		headerBar = HeaderBar,
		headerBarBack = BackButton,
		navigationBar = NavigationBar,
		navButton = NavButton,
		setNavShown = Signal2,
		setNavIsRail = Signal2_1,
		draw = function()
			-- upvalues: AppShellModule (copy), ScreenGui1 (copy), Shell (copy), FocusFrames (copy), DeliverSignalsModule (upval)
			local ActiveResult = AppShellModule.active(false)
			local Transients = ActiveResult.context.transients
			local Transient = Transients[#Transients] or ActiveResult.activePage
			local ScreenGui = if #Transients > 0 then ScreenGui1 else Shell
			local Frame = Instance.new("Frame")
			Frame.Name = Transient.name
			Frame.BackgroundTransparency = 1
			Frame.Selectable = true
			Frame.Size = UDim2.fromOffset(10, 10)
			Frame.Parent = ScreenGui
			local Button = Instance.new("Frame")
			Button.Name = "Button"
			Button.BackgroundTransparency = 1
			Button.Selectable = true
			Button.Size = UDim2.fromOffset(10, 10)
			Button.Parent = Frame
			local SetEntryResult = FocusFrames.setEntry(Transient.key, Frame)
			DeliverSignalsModule()
			
			return Frame, Button, function()
				-- upvalues: SetEntryResult (copy), Frame (copy), DeliverSignalsModule (upval)
				SetEntryResult()
				Frame:Destroy()
				DeliverSignalsModule()
			end
		end,
		names = function()
			-- upvalues: AppShellModule (copy)
			local List = {}
			
			for _, value in AppShellModule.state.pageStack(false) do
				table.insert(List, value.name)
			end
			return List
		end
	}
end

DescribeFunction("restoreMemory", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("restores an entry's last selection first when it is active again", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local DrawResult = SetupResult.draw()
		local Second = Instance.new("Frame")
		Second.Name = "Second"
		Second.BackgroundTransparency = 1
		Second.Selectable = true
		Second.Size = UDim2.fromOffset(10, 10)
		Second.Parent = DrawResult
		SetupResult.coreGui.setSelection(Second)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		local _, DrawResult2, DrawResult3 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.goBack()
		DeliverSignalsModule()
		DrawResult3()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Second)
	end)
end)
DescribeFunction("contentTargets", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy), DescribeFunction (copy), RecordSelectionsModule (copy), List (copy), SignalsModule (copy)
	ItFunction("targets the ActivePage's frame, then the HeaderBar, then the NavBar frame", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local DrawResult = SetupResult.draw()
		local List = {}
		SetupResult.manager.onAutoFocusFailure(function(p2)
			-- upvalues: List (copy)
			table.insert(List, p2.targets)
		end)
		SetupResult.screen.Parent = nil
		DeliverSignalsModule()
		SetupResult.host.advance(5)
		ExpectFunction(List).toEqual({
			{
				DrawResult,
				SetupResult.headerBar,
				SetupResult.navigationBar
			}
		})
	end)
	ItFunction("targets the top banner's frame after the NavBar while one is registered", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local DrawResult = SetupResult.draw()
		local Screen = SetupResult.screen
		local TopBanner = Instance.new("Frame")
		TopBanner.Name = "TopBanner"
		TopBanner.BackgroundTransparency = 1
		TopBanner.Selectable = true
		TopBanner.Size = UDim2.fromOffset(10, 10)
		TopBanner.Parent = Screen
		local SetAuxiliaryResult: () -> () = SetupResult.frames.setAuxiliary(TopBanner)
		local List = {}
		SetupResult.manager.onAutoFocusFailure(function(p2)
			-- upvalues: List (copy)
			table.insert(List, p2.targets)
		end)
		SetupResult.screen.Parent = nil
		DeliverSignalsModule()
		SetupResult.host.advance(5)
		ExpectFunction(List).toEqual({
			{
				DrawResult,
				SetupResult.headerBar,
				SetupResult.navigationBar,
				TopBanner
			}
		})
		SetAuxiliaryResult()
		ExpectFunction(SetupResult.frames.auxiliary(false)).toBe(nil)
	end)
	ItFunction("targets only the ActivePage's header key's bar, not a covered page's", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.draw()
		local Key = SetupResult.shell.active(false).activePage.key
		local Screen = SetupResult.screen
		local CoveredHeaderBar = Instance.new("Frame")
		CoveredHeaderBar.Name = "CoveredHeaderBar"
		CoveredHeaderBar.BackgroundTransparency = 1
		CoveredHeaderBar.Selectable = true
		CoveredHeaderBar.Size = UDim2.fromOffset(10, 10)
		CoveredHeaderBar.Parent = Screen
		SetupResult.frames.setHeaderBar(Key, CoveredHeaderBar)
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		local DrawResult = SetupResult.draw()
		local List = {}
		SetupResult.manager.onAutoFocusFailure(function(p2)
			-- upvalues: List (copy)
			table.insert(List, p2.targets)
		end)
		SetupResult.screen.Parent = nil
		DeliverSignalsModule()
		SetupResult.host.advance(5)
		ExpectFunction(List).toEqual({
			{
				DrawResult,
				SetupResult.headerBar,
				SetupResult.navigationBar
			}
		})
	end)
	DescribeFunction("initial focus and async content (fi1)", function()
		-- upvalues: setup (upval), RecordSelectionsModule (upval), List (upval), DeliverSignalsModule (upval), ItFunction (upval), ExpectFunction (upval), SignalsModule (upval)
		local function _(p2)
			-- upvalues: setup (upval)
			local SetupResult = setup()
			
			if p2 == "Directional" then
				SetupResult.inputStore.setPreferredInput("Directional")
			end
			return SetupResult
		end
		
		local _ = function(p2)
			-- upvalues: RecordSelectionsModule (upval), List (upval)
			local RecordSelectionsModuleResult = RecordSelectionsModule(p2.coreGui, p2.host.clock)
			table.insert(List, RecordSelectionsModuleResult.stop)
			
			return RecordSelectionsModuleResult
		end
		
		local function settle(p2, p3)
			-- upvalues: DeliverSignalsModule (upval)
			for _ = 1, math.ceil((p3 or 1) / 0.1) do
				p2.host.advance(0.1)
				DeliverSignalsModule()
			end
		end
		
		local _ = function(p4)
			-- upvalues: List (upval)
			local RootResult = p4.frames.root(false)
			local Page = Instance.new("Frame")
			Page.Name = "Page"
			Page.BackgroundTransparency = 1
			Page.Selectable = true
			Page.Size = UDim2.fromOffset(10, 10)
			Page.Parent = RootResult
			Page.Selectable = false
			table.insert(List, function()
				-- upvalues: Page (copy)
				Page:Destroy()
			end)
			
			return Page
		end
		
		local _ = function(p4, p5, p6, p7)
			-- upvalues: List (upval)
			if p7 ~= nil then
				table.insert(List, p4.frames.setDefault(p5, p7))
			end
			table.insert(List, p4.frames.setEntry(p5, p6))
		end
		
		local _ = function(p4, p5)
			-- upvalues: List (upval)
			table.insert(List, (p4.host.clock.delay(2, p5)))
		end
		
		local _ = function(p4)
			return p4.shell.active(false).regions.content.key
		end
		
		local _ = function(List, Selection): boolean
			for _, value in List do
				if value.selection == Selection then
					return true
				end
			end
			return false
		end
		
		for _, value in { "Focus", "Directional" } do
			ItFunction(`{value}: a page default registered with the page takes the first selection, not the content frame`, function()
				-- upvalues: value (copy), setup (upval), RecordSelectionsModule (upval), List (upval), settle (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Item1 = Instance.new("Frame")
				Item1.Name = "Item1"
				Item1.BackgroundTransparency = 1
				Item1.Selectable = true
				Item1.Size = UDim2.fromOffset(10, 10)
				Item1.Parent = Page
				local Item2 = Instance.new("Frame")
				Item2.Name = "Item2"
				Item2.BackgroundTransparency = 1
				Item2.Selectable = true
				Item2.Size = UDim2.fromOffset(10, 10)
				Item2.Parent = Page
				local Item3 = Instance.new("Frame")
				Item3.Name = "Item3"
				Item3.BackgroundTransparency = 1
				Item3.Selectable = true
				Item3.Size = UDim2.fromOffset(10, 10)
				Item3.Parent = Page
				
				if Item3 ~= nil then
					table.insert(List, SetupResult.frames.setDefault(Key, Item3))
				end
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				settle(SetupResult)
				RecordSelectionsModuleResult.stop()
				ExpectFunction(RecordSelectionsModuleResult.log[1] and RecordSelectionsModuleResult.log[1].selection).toBe(Item3)
				local Flag = false
				
				for _, value1 in RecordSelectionsModuleResult.log do
					if value1.selection == Item1 then
						Flag = true
						break
					end
				end
				ExpectFunction(Flag).toBe(false)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Item3)
			end)
			ItFunction(`{value}: the remembered selection still ranks before the page default on return`, function()
				-- upvalues: value (copy), setup (upval), List (upval), settle (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Item2 = Instance.new("Frame")
				Item2.Name = "Item2"
				Item2.BackgroundTransparency = 1
				Item2.Selectable = true
				Item2.Size = UDim2.fromOffset(10, 10)
				Item2.Parent = Page
				local Item3 = Instance.new("Frame")
				Item3.Name = "Item3"
				Item3.BackgroundTransparency = 1
				Item3.Selectable = true
				Item3.Size = UDim2.fromOffset(10, 10)
				Item3.Parent = Page
				
				if Item3 ~= nil then
					table.insert(List, SetupResult.frames.setDefault(Key, Item3))
				end
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				settle(SetupResult)
				SetupResult.coreGui.setSelection(Item2)
				DeliverSignalsModule()
				SetupResult.shell.commands.navigate("Settings")
				DeliverSignalsModule()
				local _, DrawResult2, DrawResult3 = SetupResult.draw()
				SetupResult.coreGui.setSelection(DrawResult2)
				DeliverSignalsModule()
				SetupResult.shell.commands.goBack()
				DeliverSignalsModule()
				DrawResult3()
				settle(SetupResult)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Item2)
			end)
			ItFunction(`{value}: a default registered {2} s after auto-focus takes the selection while untouched`, function()
				-- upvalues: value (copy), setup (upval), List (upval), settle (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Filter1 = Instance.new("Frame")
				Filter1.Name = "Filter1"
				Filter1.BackgroundTransparency = 1
				Filter1.Selectable = true
				Filter1.Size = UDim2.fromOffset(10, 10)
				Filter1.Parent = Page
				local Filter2 = Instance.new("Frame")
				Filter2.Name = "Filter2"
				Filter2.BackgroundTransparency = 1
				Filter2.Selectable = true
				Filter2.Size = UDim2.fromOffset(10, 10)
				Filter2.Parent = Page
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				settle(SetupResult)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Filter1)
				local v1 = nil
				table.insert(List, (SetupResult.host.clock.delay(2, function()
					-- upvalues: Page (copy), v1 (ref), List (upval), SetupResult (copy), Key (copy)
					local Item1 = Instance.new("Frame")
					Item1.Name = "Item1"
					Item1.BackgroundTransparency = 1
					Item1.Selectable = true
					Item1.Size = UDim2.fromOffset(10, 10)
					Item1.Parent = Page
					local Item2 = Instance.new("Frame")
					Item2.Name = "Item2"
					Item2.BackgroundTransparency = 1
					Item2.Selectable = true
					Item2.Size = UDim2.fromOffset(10, 10)
					Item2.Parent = Page
					local Item3 = Instance.new("Frame")
					Item3.Name = "Item3"
					Item3.BackgroundTransparency = 1
					Item3.Selectable = true
					Item3.Size = UDim2.fromOffset(10, 10)
					Item3.Parent = Page
					v1 = Item3
					table.insert(List, SetupResult.frames.setDefault(Key, v1))
				end)))
				settle(SetupResult, 3)
				ExpectFunction(v1).never.toBeNil()
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(v1)
			end)
			ItFunction(`{value}: a late default does not take the selection once the user moved it`, function()
				-- upvalues: value (copy), setup (upval), List (upval), settle (copy), DeliverSignalsModule (upval), RecordSelectionsModule (upval), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Filter1 = Instance.new("Frame")
				Filter1.Name = "Filter1"
				Filter1.BackgroundTransparency = 1
				Filter1.Selectable = true
				Filter1.Size = UDim2.fromOffset(10, 10)
				Filter1.Parent = Page
				local Filter2 = Instance.new("Frame")
				Filter2.Name = "Filter2"
				Filter2.BackgroundTransparency = 1
				Filter2.Selectable = true
				Filter2.Size = UDim2.fromOffset(10, 10)
				Filter2.Parent = Page
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				settle(SetupResult)
				SetupResult.coreGui.setSelection(Filter2)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				local v1 = nil
				table.insert(List, (SetupResult.host.clock.delay(2, function()
					-- upvalues: v1 (ref), Page (copy), List (upval), SetupResult (copy), Key (copy)
					local Item3 = Instance.new("Frame")
					Item3.Name = "Item3"
					Item3.BackgroundTransparency = 1
					Item3.Selectable = true
					Item3.Size = UDim2.fromOffset(10, 10)
					Item3.Parent = Page
					v1 = Item3
					table.insert(List, SetupResult.frames.setDefault(Key, v1))
				end)))
				settle(SetupResult, 3)
				RecordSelectionsModuleResult.stop()
				ExpectFunction(v1).never.toBeNil()
				ExpectFunction(RecordSelectionsModuleResult.log).toEqual({})
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Filter2)
			end)
			ItFunction(`{value}: while the page's declared target is pending, nothing else is selected first`, function()
				-- upvalues: value (copy), setup (upval), List (upval), SignalsModule (upval), RecordSelectionsModule (upval), settle (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Filter1 = Instance.new("Frame")
				Filter1.Name = "Filter1"
				Filter1.BackgroundTransparency = 1
				Filter1.Selectable = true
				Filter1.Size = UDim2.fromOffset(10, 10)
				Filter1.Parent = Page
				local Signal, Signal2 = SignalsModule.createSignal(true)
				table.insert(List, SetupResult.frames.setPending(Key, Signal))
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				local v1 = nil
				table.insert(List, (SetupResult.host.clock.delay(2, function()
					-- upvalues: v1 (ref), Page (copy), List (upval), SetupResult (copy), Key (copy), Signal2 (copy)
					local Item3 = Instance.new("Frame")
					Item3.Name = "Item3"
					Item3.BackgroundTransparency = 1
					Item3.Selectable = true
					Item3.Size = UDim2.fromOffset(10, 10)
					Item3.Parent = Page
					v1 = Item3
					table.insert(List, SetupResult.frames.setDefault(Key, v1))
					Signal2(false)
				end)))
				settle(SetupResult, 1)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
				settle(SetupResult, 2)
				ExpectFunction(v1).never.toBeNil()
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(v1)
				ExpectFunction(RecordSelectionsModuleResult.log[1].selection).toBe(v1)
			end)
			ItFunction(`{value}: once the page settles with no declared target, the engine's pick on the page is the fallback`, function()
				-- upvalues: value (copy), setup (upval), List (upval), SignalsModule (upval), settle (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Filter1 = Instance.new("Frame")
				Filter1.Name = "Filter1"
				Filter1.BackgroundTransparency = 1
				Filter1.Selectable = true
				Filter1.Size = UDim2.fromOffset(10, 10)
				Filter1.Parent = Page
				local Signal, Signal2 = SignalsModule.createSignal(true)
				table.insert(List, SetupResult.frames.setPending(Key, Signal))
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				settle(SetupResult)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
				Signal2(false)
				settle(SetupResult)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Filter1)
			end)
			
			for _, value1 in { "HeaderBar", "NavBar" } do
				local function emptyPage(p4)
					-- upvalues: value1 (copy), List (upval), settle (copy)
					if value1 == "NavBar" then
						p4.headerBar.Selectable = false
						p4.headerBarBack.Selectable = false
					end
					local Key = p4.shell.active(false).regions.content.key
					local RootResult = p4.frames.root(false)
					local Page = Instance.new("Frame")
					Page.Name = "Page"
					Page.BackgroundTransparency = 1
					Page.Selectable = true
					Page.Size = UDim2.fromOffset(10, 10)
					Page.Parent = RootResult
					Page.Selectable = false
					table.insert(List, function()
						-- upvalues: Page (copy)
						Page:Destroy()
					end)
					table.insert(List, p4.frames.setEntry(Key, Page))
					settle(p4)
					
					if value1 == "NavBar" then
						return Key, Page, p4.navigationBar
					else
						return Key, Page, p4.headerBar
					end
				end
				
				ItFunction(`{value}: fell through to the {value1}, moves into the content when it arrives, if untouched`, function()
					-- upvalues: value (copy), setup (upval), emptyPage (copy), ExpectFunction (upval), List (upval), settle (copy)
					local SetupResult = setup()
					
					if value == "Directional" then
						SetupResult.inputStore.setPreferredInput("Directional")
					end
					local _, EmptyPageResult2, EmptyPageResult3 = emptyPage(SetupResult)
					ExpectFunction(SetupResult.coreGui.getSelection()).toBe(EmptyPageResult3)
					local v1 = nil
					table.insert(List, (SetupResult.host.clock.delay(2, function()
						-- upvalues: v1 (ref), EmptyPageResult2 (copy)
						local Item1 = Instance.new("Frame")
						Item1.Name = "Item1"
						Item1.BackgroundTransparency = 1
						Item1.Selectable = true
						Item1.Size = UDim2.fromOffset(10, 10)
						Item1.Parent = EmptyPageResult2
						v1 = Item1
						local Item2 = Instance.new("Frame")
						Item2.Name = "Item2"
						Item2.BackgroundTransparency = 1
						Item2.Selectable = true
						Item2.Size = UDim2.fromOffset(10, 10)
						Item2.Parent = EmptyPageResult2
					end)))
					settle(SetupResult, 3)
					ExpectFunction(v1).never.toBeNil()
					ExpectFunction(SetupResult.coreGui.getSelection()).toBe(v1)
				end)
				ItFunction(`{value}: fell through to the {value1}, moves to the default that arrives with the content`, function()
					-- upvalues: value (copy), setup (upval), emptyPage (copy), ExpectFunction (upval), List (upval), settle (copy)
					local SetupResult = setup()
					
					if value == "Directional" then
						SetupResult.inputStore.setPreferredInput("Directional")
					end
					local EmptyPageResult, EmptyPageResult2, EmptyPageResult3 = emptyPage(SetupResult)
					ExpectFunction(SetupResult.coreGui.getSelection()).toBe(EmptyPageResult3)
					local v1 = nil
					table.insert(List, (SetupResult.host.clock.delay(2, function()
						-- upvalues: EmptyPageResult2 (copy), v1 (ref), List (upval), SetupResult (copy), EmptyPageResult (copy)
						local Item1 = Instance.new("Frame")
						Item1.Name = "Item1"
						Item1.BackgroundTransparency = 1
						Item1.Selectable = true
						Item1.Size = UDim2.fromOffset(10, 10)
						Item1.Parent = EmptyPageResult2
						local Item2 = Instance.new("Frame")
						Item2.Name = "Item2"
						Item2.BackgroundTransparency = 1
						Item2.Selectable = true
						Item2.Size = UDim2.fromOffset(10, 10)
						Item2.Parent = EmptyPageResult2
						local Item3 = Instance.new("Frame")
						Item3.Name = "Item3"
						Item3.BackgroundTransparency = 1
						Item3.Selectable = true
						Item3.Size = UDim2.fromOffset(10, 10)
						Item3.Parent = EmptyPageResult2
						v1 = Item3
						table.insert(List, SetupResult.frames.setDefault(EmptyPageResult, v1))
					end)))
					settle(SetupResult, 3)
					ExpectFunction(v1).never.toBeNil()
					ExpectFunction(SetupResult.coreGui.getSelection()).toBe(v1)
				end)
				ItFunction(`{value}: fell through to the {value1}, stays where the user moved it when the content arrives`, function()
					-- upvalues: value (copy), setup (upval), emptyPage (copy), value1 (copy), DeliverSignalsModule (upval), List (upval), settle (copy), ExpectFunction (upval)
					local SetupResult = setup()
					
					if value == "Directional" then
						SetupResult.inputStore.setPreferredInput("Directional")
					end
					local _, EmptyPageResult2 = emptyPage(SetupResult)
					local NavButton = if value1 == "NavBar" then SetupResult.navButton else SetupResult.headerBarBack
					SetupResult.coreGui.setSelection(NavButton)
					DeliverSignalsModule()
					table.insert(List, (SetupResult.host.clock.delay(2, function()
						-- upvalues: EmptyPageResult2 (copy)
						local Item1 = Instance.new("Frame")
						Item1.Name = "Item1"
						Item1.BackgroundTransparency = 1
						Item1.Selectable = true
						Item1.Size = UDim2.fromOffset(10, 10)
						Item1.Parent = EmptyPageResult2
					end)))
					settle(SetupResult, 3)
					ExpectFunction(SetupResult.coreGui.getSelection()).toBe(NavButton)
				end)
			end
			ItFunction(`{value}: a tab press lands in the new tab's page default when it registers with the page`, function()
				-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), settle (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				SetupResult.draw()
				SetupResult.coreGui.setSelection(SetupResult.navButton)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				SetupResult.shell.commands.navigate("Games")
				DeliverSignalsModule()
				SetupResult.host.advance(0.05)
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Item1 = Instance.new("Frame")
				Item1.Name = "Item1"
				Item1.BackgroundTransparency = 1
				Item1.Selectable = true
				Item1.Size = UDim2.fromOffset(10, 10)
				Item1.Parent = Page
				local Item3 = Instance.new("Frame")
				Item3.Name = "Item3"
				Item3.BackgroundTransparency = 1
				Item3.Selectable = true
				Item3.Size = UDim2.fromOffset(10, 10)
				Item3.Parent = Page
				
				if Item3 ~= nil then
					table.insert(List, SetupResult.frames.setDefault(Key, Item3))
				end
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				settle(SetupResult)
				RecordSelectionsModuleResult.stop()
				ExpectFunction(RecordSelectionsModuleResult.log[1] and RecordSelectionsModuleResult.log[1].selection).toBe(Item3)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Item3)
			end)
			ItFunction(`{value}: a tab press lands in the new tab's content, then its late default takes it if untouched`, function()
				-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), List (upval), settle (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				SetupResult.draw()
				SetupResult.coreGui.setSelection(SetupResult.navButton)
				DeliverSignalsModule()
				SetupResult.shell.commands.navigate("Games")
				DeliverSignalsModule()
				SetupResult.host.advance(0.05)
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Filter1 = Instance.new("Frame")
				Filter1.Name = "Filter1"
				Filter1.BackgroundTransparency = 1
				Filter1.Selectable = true
				Filter1.Size = UDim2.fromOffset(10, 10)
				Filter1.Parent = Page
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				settle(SetupResult)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Filter1)
				local v1 = nil
				table.insert(List, (SetupResult.host.clock.delay(2, function()
					-- upvalues: v1 (ref), Page (copy), List (upval), SetupResult (copy), Key (copy)
					local Item3 = Instance.new("Frame")
					Item3.Name = "Item3"
					Item3.BackgroundTransparency = 1
					Item3.Selectable = true
					Item3.Size = UDim2.fromOffset(10, 10)
					Item3.Parent = Page
					v1 = Item3
					table.insert(List, SetupResult.frames.setDefault(Key, v1))
				end)))
				settle(SetupResult, 3)
				ExpectFunction(v1).never.toBeNil()
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(v1)
			end)
			ItFunction(`{value}: after a tab press, a late default does not take the selection once the user moved it`, function()
				-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), List (upval), settle (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				SetupResult.draw()
				SetupResult.coreGui.setSelection(SetupResult.navButton)
				DeliverSignalsModule()
				SetupResult.shell.commands.navigate("Games")
				DeliverSignalsModule()
				SetupResult.host.advance(0.05)
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Filter1 = Instance.new("Frame")
				Filter1.Name = "Filter1"
				Filter1.BackgroundTransparency = 1
				Filter1.Selectable = true
				Filter1.Size = UDim2.fromOffset(10, 10)
				Filter1.Parent = Page
				local Filter2 = Instance.new("Frame")
				Filter2.Name = "Filter2"
				Filter2.BackgroundTransparency = 1
				Filter2.Selectable = true
				Filter2.Size = UDim2.fromOffset(10, 10)
				Filter2.Parent = Page
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				settle(SetupResult)
				SetupResult.coreGui.setSelection(Filter2)
				DeliverSignalsModule()
				table.insert(List, (SetupResult.host.clock.delay(2, function()
					-- upvalues: Page (copy), List (upval), SetupResult (copy), Key (copy)
					local Item3 = Instance.new("Frame")
					Item3.Name = "Item3"
					Item3.BackgroundTransparency = 1
					Item3.Selectable = true
					Item3.Size = UDim2.fromOffset(10, 10)
					Item3.Parent = Page
					table.insert(List, SetupResult.frames.setDefault(Key, Item3))
				end)))
				settle(SetupResult, 3)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Filter2)
			end)
			ItFunction(`{value}: a default that loses its last Selectable stops ranking once it is removed`, function()
				-- upvalues: value (copy), setup (upval), List (upval), settle (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local Key = SetupResult.shell.active(false).regions.content.key
				local RootResult = SetupResult.frames.root(false)
				local Page = Instance.new("Frame")
				Page.Name = "Page"
				Page.BackgroundTransparency = 1
				Page.Selectable = true
				Page.Size = UDim2.fromOffset(10, 10)
				Page.Parent = RootResult
				Page.Selectable = false
				table.insert(List, function()
					-- upvalues: Page (copy)
					Page:Destroy()
				end)
				local Filter1 = Instance.new("Frame")
				Filter1.Name = "Filter1"
				Filter1.BackgroundTransparency = 1
				Filter1.Selectable = true
				Filter1.Size = UDim2.fromOffset(10, 10)
				Filter1.Parent = Page
				local List1 = Instance.new("Frame")
				List1.Name = "List"
				List1.BackgroundTransparency = 1
				List1.Selectable = true
				List1.Size = UDim2.fromOffset(10, 10)
				List1.Parent = Page
				List1.Selectable = false
				local Item1 = Instance.new("Frame")
				Item1.Name = "Item1"
				Item1.BackgroundTransparency = 1
				Item1.Selectable = true
				Item1.Size = UDim2.fromOffset(10, 10)
				Item1.Parent = List1
				
				if List1 ~= nil then
					table.insert(List, SetupResult.frames.setDefault(Key, List1))
				end
				table.insert(List, SetupResult.frames.setEntry(Key, Page))
				settle(SetupResult)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Item1)
				Item1:Destroy()
				settle(SetupResult)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Filter1)
			end)
			
			local function openDialog(p4)
				-- upvalues: settle (copy), DeliverSignalsModule (upval), List (upval)
				p4.draw()
				settle(p4)
				p4.shell.commands.navigate("Ask")
				DeliverSignalsModule()
				local Key = p4.shell.state.transients(false)[1].key
				local Overlay = p4.overlay
				local Ask = Instance.new("Frame")
				Ask.Name = "Ask"
				Ask.BackgroundTransparency = 1
				Ask.Selectable = true
				Ask.Size = UDim2.fromOffset(10, 10)
				Ask.Parent = Overlay
				Ask.Selectable = false
				local Close = Instance.new("Frame")
				Close.Name = "Close"
				Close.BackgroundTransparency = 1
				Close.Selectable = true
				Close.Size = UDim2.fromOffset(10, 10)
				Close.Parent = Ask
				local Body = Instance.new("Frame")
				Body.Name = "Body"
				Body.BackgroundTransparency = 1
				Body.Selectable = true
				Body.Size = UDim2.fromOffset(10, 10)
				Body.Parent = Ask
				Body.Selectable = false
				table.insert(List, function()
					-- upvalues: Ask (copy)
					Ask:Destroy()
				end)
				
				return Key, Body, function(p5)
					-- upvalues: List (upval), p4 (copy), Key (copy), Body (copy), Ask (copy)
					if p5 ~= nil then
						table.insert(List, p4.frames.setScreenDefault(Key, p5))
					end
					table.insert(List, p4.frames.setDefault(Key, Body))
					table.insert(List, p4.frames.setEntry(Key, Ask))
				end
			end
			
			ItFunction(`{value}: a route Dialog screen's default beats the Dialog's body default`, function()
				-- upvalues: value (copy), setup (upval), RecordSelectionsModule (upval), List (upval), openDialog (copy), settle (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				local _, OpenDialogResult2, OpenDialogResult3 = openDialog(SetupResult)
				local Item1 = Instance.new("Frame")
				Item1.Name = "Item1"
				Item1.BackgroundTransparency = 1
				Item1.Selectable = true
				Item1.Size = UDim2.fromOffset(10, 10)
				Item1.Parent = OpenDialogResult2
				local Item3 = Instance.new("Frame")
				Item3.Name = "Item3"
				Item3.BackgroundTransparency = 1
				Item3.Selectable = true
				Item3.Size = UDim2.fromOffset(10, 10)
				Item3.Parent = OpenDialogResult2
				OpenDialogResult3(Item3)
				settle(SetupResult)
				RecordSelectionsModuleResult.stop()
				local Flag = false
				
				for _, value1 in RecordSelectionsModuleResult.log do
					if value1.selection == Item1 then
						Flag = true
						break
					end
				end
				ExpectFunction(Flag).toBe(false)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Item3)
			end)
			ItFunction(`{value}: a route Dialog screen's late default takes the selection from the body while untouched`, function()
				-- upvalues: value (copy), setup (upval), openDialog (copy), settle (copy), ExpectFunction (upval), List (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local OpenDialogResult, OpenDialogResult2, OpenDialogResult3 = openDialog(SetupResult)
				local Item1 = Instance.new("Frame")
				Item1.Name = "Item1"
				Item1.BackgroundTransparency = 1
				Item1.Selectable = true
				Item1.Size = UDim2.fromOffset(10, 10)
				Item1.Parent = OpenDialogResult2
				OpenDialogResult3()
				settle(SetupResult)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Item1)
				local v2 = nil
				table.insert(List, (SetupResult.host.clock.delay(2, function()
					-- upvalues: v2 (ref), OpenDialogResult2 (copy), List (upval), SetupResult (copy), OpenDialogResult (copy)
					local Item3 = Instance.new("Frame")
					Item3.Name = "Item3"
					Item3.BackgroundTransparency = 1
					Item3.Selectable = true
					Item3.Size = UDim2.fromOffset(10, 10)
					Item3.Parent = OpenDialogResult2
					v2 = Item3
					table.insert(List, SetupResult.frames.setScreenDefault(OpenDialogResult, v2))
				end)))
				settle(SetupResult, 3)
				ExpectFunction(v2).never.toBeNil()
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(v2)
			end)
			ItFunction(`{value}: a route Dialog screen's late default leaves a selection the user moved`, function()
				-- upvalues: value (copy), setup (upval), openDialog (copy), settle (copy), DeliverSignalsModule (upval), List (upval), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local OpenDialogResult, OpenDialogResult2, OpenDialogResult3 = openDialog(SetupResult)
				local Item1 = Instance.new("Frame")
				Item1.Name = "Item1"
				Item1.BackgroundTransparency = 1
				Item1.Selectable = true
				Item1.Size = UDim2.fromOffset(10, 10)
				Item1.Parent = OpenDialogResult2
				local Item2 = Instance.new("Frame")
				Item2.Name = "Item2"
				Item2.BackgroundTransparency = 1
				Item2.Selectable = true
				Item2.Size = UDim2.fromOffset(10, 10)
				Item2.Parent = OpenDialogResult2
				OpenDialogResult3()
				settle(SetupResult)
				SetupResult.coreGui.setSelection(Item2)
				DeliverSignalsModule()
				table.insert(List, (SetupResult.host.clock.delay(2, function()
					-- upvalues: OpenDialogResult2 (copy), List (upval), SetupResult (copy), OpenDialogResult (copy)
					local Item3 = Instance.new("Frame")
					Item3.Name = "Item3"
					Item3.BackgroundTransparency = 1
					Item3.Selectable = true
					Item3.Size = UDim2.fromOffset(10, 10)
					Item3.Parent = OpenDialogResult2
					table.insert(List, SetupResult.frames.setScreenDefault(OpenDialogResult, Item3))
				end)))
				settle(SetupResult, 3)
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Item2)
			end)
		end
	end)
end)
DescribeFunction("shellBack", function()
	-- upvalues: list (copy), ItFunction (copy), setup (copy), DeliverSignalsModule (copy), config (copy), ExpectFunction (copy)
	for _, value in list do
		ItFunction(`{value.Name} goes back, at the root focuses the NavBar, and goes back from it too`, function()
			-- upvalues: setup (upval), DeliverSignalsModule (upval), value (copy), config (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local _, DrawResult2 = SetupResult.draw()
			SetupResult.shell.commands.navigate("Settings")
			DeliverSignalsModule()
			local _, DrawResult2_1 = SetupResult.draw()
			SetupResult.coreGui.setSelection(DrawResult2_1)
			DeliverSignalsModule()
			
			if value == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value)
			end
			ExpectFunction(SetupResult.names()).toEqual({ "Home" })
			SetupResult.coreGui.setSelection(DrawResult2)
			DeliverSignalsModule()
			
			if value == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value)
			end
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(SetupResult.navigationBar)
			SetupResult.coreGui.setSelection(SetupResult.navButton)
			DeliverSignalsModule()
			SetupResult.shell.commands.navigate("Settings")
			DeliverSignalsModule()
			SetupResult.coreGui.setSelection(SetupResult.navButton)
			DeliverSignalsModule()
			
			if value == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value)
			end
			ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		end)
	end
	for _, value1 in list do
		ItFunction(`{value1.Name} with an engaged control ends its mode, keeps focus on the control, and the next goes back`, function()
			-- upvalues: setup (upval), DeliverSignalsModule (upval), value1 (copy), config (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.draw()
			SetupResult.shell.commands.navigate("Settings")
			DeliverSignalsModule()
			local DrawResult, DrawResult2 = SetupResult.draw()
			local Cursor = Instance.new("Frame")
			Cursor.Name = "Cursor"
			Cursor.BackgroundTransparency = 1
			Cursor.Selectable = true
			Cursor.Size = UDim2.fromOffset(10, 10)
			Cursor.Parent = DrawResult
			SetupResult.coreGui.setSelection(DrawResult2)
			DeliverSignalsModule()
			SetupResult.manager.engageControl(DrawResult2)
			SetupResult.coreGui.setSelection(Cursor)
			DeliverSignalsModule()
			
			if value1 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value1)
			end
			DeliverSignalsModule()
			ExpectFunction(SetupResult.names()).toEqual({ "Home", "Settings" })
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
			
			if value1 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value1)
			end
			ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		end)
	end
	ItFunction("a header Back after the slider's capture ended by a switch to pointer input goes back", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.draw()
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		local DrawResult, DrawResult2 = SetupResult.draw()
		local Cursor = Instance.new("Frame")
		Cursor.Name = "Cursor"
		Cursor.BackgroundTransparency = 1
		Cursor.Selectable = true
		Cursor.Size = UDim2.fromOffset(10, 10)
		Cursor.Parent = DrawResult
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		local EngageControlResult: () -> () = SetupResult.manager.engageControl(DrawResult2)
		SetupResult.coreGui.setSelection(Cursor)
		DeliverSignalsModule()
		SetupResult.inputStore.setLastInputMode("Cursor")
		EngageControlResult()
		SetupResult.shell.commands.handleBackButton()
		ExpectFunction(SetupResult.names()).toEqual({ "Home" })
	end)
	
	for _, value2 in list do
		ItFunction(`{value2.Name} at the root with no NavBar and no selection runs the app's unconsumed-Back fallback (sk1)`, function()
			-- upvalues: setup (upval), DeliverSignalsModule (upval), value2 (copy), config (upval), ExpectFunction (upval)
			local Count = 0
			local SetupResult = setup(false, function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return true
			end)
			SetupResult.setNavShown(false)
			SetupResult.draw()
			DeliverSignalsModule()
			
			if value2 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value2)
			end
			ExpectFunction(Count).toBe(1)
		end)
	end
	for _, value3 in list do
		ItFunction(`{value3.Name} goes back from a page whose only selectable item is the HeaderBar's back`, function()
			-- upvalues: setup (upval), DeliverSignalsModule (upval), value3 (copy), config (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.draw()
			SetupResult.shell.commands.navigate("Settings")
			DeliverSignalsModule()
			SetupResult.draw()
			SetupResult.coreGui.setSelection(SetupResult.headerBarBack)
			DeliverSignalsModule()
			
			if value3 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value3)
			end
			ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		end)
	end
	ItFunction("does not focus a hidden NavigationBar at the root", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.setNavShown(false)
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
	end)
	
	for _, value4 in list do
		ItFunction(`{value4.Name} with no selection goes back, and at the root runs the unconsumed fallback`, function()
			-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval), value4 (copy), config (upval)
			local Count = 0
			local SetupResult = setup(nil, function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return false
			end)
			SetupResult.inputStore.setLastInputMode("Cursor")
			SetupResult.draw()
			SetupResult.shell.commands.navigate("Settings")
			DeliverSignalsModule()
			SetupResult.draw()
			ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
			
			if value4 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value4)
			end
			ExpectFunction(SetupResult.names()).toEqual({ "Home" })
			ExpectFunction(Count).toBe(0)
			
			if value4 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value4)
			end
			ExpectFunction(Count).toBe(1)
			ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		end)
	end
	for _, value5 in list do
		ItFunction(`{value5.Name} at the root under focus input focuses the NavBar, and the next press runs the fallback`, function()
			-- upvalues: setup (upval), DeliverSignalsModule (upval), value5 (copy), config (upval), ExpectFunction (upval)
			local Count = 0
			local SetupResult = setup(nil, function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return false
			end)
			local _, DrawResult2 = SetupResult.draw()
			SetupResult.coreGui.setSelection(DrawResult2)
			DeliverSignalsModule()
			
			if value5 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value5)
			end
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(SetupResult.navigationBar)
			ExpectFunction(Count).toBe(0)
			
			if value5 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value5)
			end
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(SetupResult.navigationBar)
			ExpectFunction(Count).toBe(1)
		end)
	end
	ItFunction("the app Back at the root under pointer input returns false and runs the fallback once", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local Count = 0
		local SetupResult = setup(nil, function(): boolean
			-- upvalues: Count (ref)
			Count += 1
			
			return false
		end)
		SetupResult.inputStore.setLastInputMode("Cursor")
		SetupResult.draw()
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(false)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(SetupResult.shell.commands.goBack()).toBe(false)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("the app Back at the root under focus input returns true on the NavBar step", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local Count = 0
		local SetupResult = setup(nil, function(): boolean
			-- upvalues: Count (ref)
			Count += 1
			
			return false
		end)
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(SetupResult.navigationBar)
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("with a selection, a press navigates once", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.draw()
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		SetupResult.draw()
		SetupResult.shell.commands.navigate("Settings", { id = 2 })
		DeliverSignalsModule()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupResult.names()).toEqual({ "Home", "Settings" })
	end)
	
	for _, value6 in list do
		ItFunction(`{value6.Name} runs the ActivePage's back handler once; true leaves the stack, false pops`, function()
			-- upvalues: setup (upval), DeliverSignalsModule (upval), value6 (copy), config (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.draw()
			SetupResult.shell.commands.navigate("Settings")
			DeliverSignalsModule()
			local _, DrawResult2 = SetupResult.draw()
			local Count = 0
			local Flag = true
			SetupResult.shell.state.setBackHandler(SetupResult.shell.active(false).activePage.key, function()
				-- upvalues: Count (ref), Flag (ref)
				Count += 1
				
				return Flag
			end)
			SetupResult.coreGui.setSelection(DrawResult2)
			DeliverSignalsModule()
			
			if value6 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value6)
			end
			ExpectFunction(Count).toBe(1)
			ExpectFunction(SetupResult.names()).toEqual({ "Home", "Settings" })
			SetupResult.coreGui.setSelection(nil)
			DeliverSignalsModule()
			
			if value6 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value6)
			end
			ExpectFunction(Count).toBe(2)
			ExpectFunction(SetupResult.names()).toEqual({ "Home", "Settings" })
			Flag = false
			
			if value6 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value6)
			end
			ExpectFunction(Count).toBe(3)
			ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		end)
		ItFunction(`{value6.Name} runs a transient's back handler first; true keeps it open, none dismisses it`, function()
			-- upvalues: setup (upval), DeliverSignalsModule (upval), value6 (copy), config (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.draw()
			SetupResult.shell.commands.navigate("Share")
			DeliverSignalsModule()
			SetupResult.draw()
			local Count = 0
			local SetBackResult: () -> () = SetupResult.shell.state.setBackHandler(SetupResult.shell.active(false).transient.key, function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return true
			end)
			SetupResult.coreGui.setSelection(nil)
			DeliverSignalsModule()
			
			if value6 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value6)
			end
			ExpectFunction(Count).toBe(1)
			ExpectFunction(SetupResult.shell.active(false).transient).never.toBeNil()
			SetBackResult()
			
			if value6 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value6)
			end
			ExpectFunction(Count).toBe(1)
			ExpectFunction(SetupResult.shell.active(false).transient).toBeNil()
		end)
		ItFunction(`{value6.Name} on a bare non-initial tab focuses the NavBar, no hop to the initial tab (NAV-051)`, function()
			-- upvalues: setup (upval), DeliverSignalsModule (upval), value6 (copy), config (upval), ExpectFunction (upval)
			local SetupResult = setup()
			SetupResult.draw()
			SetupResult.shell.commands.pressTab("Games")
			DeliverSignalsModule()
			local _, DrawResult2 = SetupResult.draw()
			SetupResult.coreGui.setSelection(DrawResult2)
			DeliverSignalsModule()
			
			if value6 == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value6)
			end
			ExpectFunction(SetupResult.names()).toEqual({ "Games" })
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(SetupResult.navigationBar)
		end)
	end
	ItFunction("one press runs the shell's Back chain once", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.draw()
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		local _, DrawResult2 = SetupResult.draw()
		local Count = 0
		local RunShellBackFunction = SetupResult.shell.runShellBack
		
		function SetupResult.shell.runShellBack(p2)
			-- upvalues: Count (ref), RunShellBackFunction (copy)
			Count += 1
			
			return RunShellBackFunction(p2)
		end
		
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("with no selection, Back dismisses the top transient first", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.draw()
		SetupResult.shell.commands.navigate("Share")
		DeliverSignalsModule()
		SetupResult.draw()
		SetupResult.coreGui.setSelection(nil)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupResult.shell.active(false).context.transients).toEqual({})
	end)
end)
DescribeFunction("shellScope", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), DeliverSignalsModule (copy)
	ItFunction("auto-focuses the ActivePage's content frame once it is drawn, not the affixed layer before it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBeNil()
		local DrawResult = SetupResult.draw()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult)
	end)
	ItFunction("auto-focuses a pushed page once its frame is drawn, not the affixed layer in the gap", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe((SetupResult.draw()))
	end)
	ItFunction("on Back to a page that remounts, auto-focuses it once drawn although the selection was destroyed", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.draw()
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		local _, DrawResult2, DrawResult3 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Event")
		DeliverSignalsModule()
		local _, DrawResult2_1, DrawResult3_1 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2_1)
		DeliverSignalsModule()
		DrawResult3()
		SetupResult.shell.commands.goBack()
		DeliverSignalsModule()
		DrawResult3_1()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2_1)
		local DrawResult = SetupResult.draw()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult)
	end)
end)
DescribeFunction("bumperBindings", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("R1 opens the next tab and L1 the previous, wrapping, without moving the selection itself", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonR1)
		ExpectFunction(SetupResult.names()).toEqual({ "Games" })
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe((SetupResult.draw()))
		SetupResult.coreGui.press(Enum.KeyCode.ButtonR1)
		ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		SetupResult.draw()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonL1)
		ExpectFunction(SetupResult.names()).toEqual({ "Games" })
	end)
	ItFunction("does nothing with the bottom bar, a hidden nav bar, or while typing", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.setNavIsRail(false)
		SetupResult.coreGui.press(Enum.KeyCode.ButtonR1)
		ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		SetupResult.setNavIsRail(true)
		SetupResult.setNavShown(false)
		SetupResult.coreGui.press(Enum.KeyCode.ButtonR1)
		ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		SetupResult.setNavShown(true)
		SetupResult.inputStore.setTextBoxFocused(true)
		SetupResult.coreGui.press(Enum.KeyCode.ButtonR1)
		ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		SetupResult.inputStore.setTextBoxFocused(false)
		SetupResult.coreGui.press(Enum.KeyCode.ButtonR1)
		ExpectFunction(SetupResult.names()).toEqual({ "Games" })
	end)
	ItFunction("maps nothing without bumpers (the platform decision is off)", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonR1)
		SetupResult.coreGui.press(Enum.KeyCode.ButtonL1)
		ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
	end)
end)
DescribeFunction("transientScopes", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy), list (copy), config (copy), List (copy)
	ItFunction("gives a transient's sheet focus in its own scope and returns it to the opener on dismissal", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Share")
		DeliverSignalsModule()
		local _, DrawResult2_1 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2_1.Parent)
		SetupResult.coreGui.setSelection(DrawResult2_1)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		DeliverSignalsModule()
		ExpectFunction(SetupResult.shell.active(false).context.transients).toEqual({})
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
	end)
	ItFunction("moves focus to the promoted Screen and returns it to the source's opener on Closure", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Peek")
		DeliverSignalsModule()
		local _, DrawResult2_1, DrawResult3 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2_1)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Event")
		DeliverSignalsModule()
		DrawResult3()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
		local DrawResult, DrawResult2_2, DrawResult3_1 = SetupResult.draw()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult)
		SetupResult.coreGui.setSelection(DrawResult2_2)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		DrawResult3_1()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.shell.active(false).context.transients).toEqual({})
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
	end)
	ItFunction("gives a Dialog over a Sheet its own scope; Back on a non-dismissible one is consumed, owner close returns focus", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval), list (upval), config (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Share")
		DeliverSignalsModule()
		local _, DrawResult2_1 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2_1)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Gate")
		DeliverSignalsModule()
		local _, DrawResult2_2 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2_2.Parent)
		SetupResult.coreGui.setSelection(DrawResult2_2)
		DeliverSignalsModule()
		
		for _, value in list do
			if value == config then
				SetupResult.shell.commands.handleBackButton()
			else
				SetupResult.coreGui.press(value)
			end
			ExpectFunction(#SetupResult.shell.active(false).context.transients).toBe(2)
			ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2_2)
		end
		SetupResult.shell.commands.goBack()
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		ExpectFunction(#SetupResult.shell.active(false).context.transients).toBe(1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2_1)
	end)
	
	local function openRegisteredSheet(p2)
		-- upvalues: setup (upval), DeliverSignalsModule (upval), List (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Menu")
		DeliverSignalsModule()
		local Transients = SetupResult.shell.active(false).context.transients
		local Key = Transients[#Transients].key
		local Overlay = SetupResult.overlay
		local Menu = Instance.new("Frame")
		Menu.Name = "Menu"
		Menu.BackgroundTransparency = 1
		Menu.Selectable = true
		Menu.Size = UDim2.fromOffset(10, 10)
		Menu.Parent = Overlay
		Menu.Selectable = false
		local Header = Instance.new("Frame")
		Header.Name = "Header"
		Header.BackgroundTransparency = 1
		Header.Selectable = true
		Header.Size = UDim2.fromOffset(10, 10)
		Header.Parent = Menu
		Header.Selectable = false
		local Close = Instance.new("Frame")
		Close.Name = "Close"
		Close.BackgroundTransparency = 1
		Close.Selectable = true
		Close.Size = UDim2.fromOffset(10, 10)
		Close.Parent = Header
		local Body = Instance.new("Frame")
		Body.Name = "Body"
		Body.BackgroundTransparency = 1
		Body.Selectable = true
		Body.Size = UDim2.fromOffset(10, 10)
		Body.Parent = Menu
		Body.Selectable = false
		local Control = nil
		
		if p2 then
			Control = Instance.new("Frame")
			Control.Name = "Control"
			Control.BackgroundTransparency = 1
			Control.Selectable = true
			Control.Size = UDim2.fromOffset(10, 10)
			Control.Parent = Body
		else
			Control = nil
		end
		table.insert(List, SetupResult.frames.setDefault(Key, Body))
		table.insert(List, SetupResult.frames.setEntry(Key, Menu))
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		DeliverSignalsModule()
		
		return SetupResult, Close, Body, Control
	end
	
	ItFunction("a registered body with no control leaves the header close selected, so focus is never stranded", function()
		-- upvalues: openRegisteredSheet (copy), ExpectFunction (upval)
		local OpenRegisteredSheetResult, OpenRegisteredSheetResult2 = openRegisteredSheet(false)
		ExpectFunction(OpenRegisteredSheetResult.coreGui.getSelection()).toBe(OpenRegisteredSheetResult2)
	end)
end)
DescribeFunction("drawerScope", function()
	-- upvalues: setup (copy), DeliverSignalsModule (copy), List (copy), ExpectFunction (copy), config (copy), ItFunction (copy)
	local function setupDrawer()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), List (upval)
		local SetupResult = setup()
		SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(SetupResult.navButton)
		DeliverSignalsModule()
		SetupResult.shell.requests.showDrawer("AppNavRail")
		local DrawerResult = SetupResult.shell.drawer(false)
		local Overlay = SetupResult.overlay
		local NavigationDrawerPanel = Instance.new("Frame")
		NavigationDrawerPanel.Name = "NavigationDrawerPanel"
		NavigationDrawerPanel.BackgroundTransparency = 1
		NavigationDrawerPanel.Selectable = true
		NavigationDrawerPanel.Size = UDim2.fromOffset(10, 10)
		NavigationDrawerPanel.Parent = Overlay
		local Item = Instance.new("Frame")
		Item.Name = "Item"
		Item.BackgroundTransparency = 1
		Item.Selectable = true
		Item.Size = UDim2.fromOffset(10, 10)
		Item.Parent = NavigationDrawerPanel
		local SetEntryResult = SetupResult.frames.setEntry(DrawerResult.entry.key, NavigationDrawerPanel)
		SetupResult.host.advance(0.1)
		table.insert(List, SetEntryResult)
		
		return SetupResult, NavigationDrawerPanel, Item
	end
	
	local function closesWith(ButtonB)
		-- upvalues: setupDrawer (copy), ExpectFunction (upval), DeliverSignalsModule (upval), config (upval)
		local SetupDrawerResult, SetupDrawerResult2, SetupDrawerResult3 = setupDrawer()
		ExpectFunction(SetupDrawerResult.coreGui.getSelection()).toBe(SetupDrawerResult2)
		SetupDrawerResult.coreGui.setSelection(SetupDrawerResult3)
		DeliverSignalsModule()
		
		if ButtonB == config then
			SetupDrawerResult.shell.commands.handleBackButton()
		else
			SetupDrawerResult.coreGui.press(ButtonB)
		end
		ExpectFunction(SetupDrawerResult.shell.requests.drawerOpen(false)).toBe(false)
		ExpectFunction(SetupDrawerResult.coreGui.getSelection()).toBe(SetupDrawerResult.navButton)
	end
	
	ItFunction("focus enters on open and returns to the rail item; B closes it", function()
		-- upvalues: closesWith (copy)
		closesWith(Enum.KeyCode.ButtonB)
	end)
	ItFunction("focus enters on open and returns to the rail item; Escape closes it", function()
		-- upvalues: closesWith (copy)
		closesWith(Enum.KeyCode.Escape)
	end)
	ItFunction("focus enters on open and returns to the rail item; App Back closes it", function()
		-- upvalues: closesWith (copy), config (upval)
		closesWith(config)
	end)
	ItFunction("an app Sheet over it takes focus above it and gives it back", function()
		-- upvalues: setupDrawer (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupDrawerResult, SetupDrawerResult2, SetupDrawerResult3 = setupDrawer()
		SetupDrawerResult.coreGui.setSelection(SetupDrawerResult3)
		DeliverSignalsModule()
		SetupDrawerResult.host.showSheet("Menu", nil, { isAppWide = true })
		local DrawAppResult, _, DrawAppResult3 = SetupDrawerResult.drawApp()
		SetupDrawerResult.host.advance(0.1)
		ExpectFunction(SetupDrawerResult.coreGui.getSelection()).toBe(DrawAppResult)
		SetupDrawerResult.coreGui.press(Enum.KeyCode.ButtonB)
		DrawAppResult3()
		ExpectFunction(SetupDrawerResult.shell.requests.drawerOpen(false)).toBe(true)
		local Selection = SetupDrawerResult.coreGui.getSelection()
		ExpectFunction(Selection == SetupDrawerResult2 or Selection:IsDescendantOf(SetupDrawerResult2)).toBe(true)
	end)
end)
DescribeFunction("appLayerScopes", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy), DATADIALOG (copy)
	local function dataDialog(IsAppWide)
		return {
			title = "t",
			body = "b",
			actions = {
				{
					text = "ok",
					onActivated = function() end
				}
			},
			onDismiss = function() end,
			isAppWide = IsAppWide
		}
	end
	
	ItFunction("gives an app Dialog focus above the transients and returns it to the opener on close", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), dataDialog (copy), ExpectFunction (upval), DATADIALOG (upval)
		local SetupResult = setup()
		SetupResult.draw()
		SetupResult.shell.commands.navigate("Share")
		DeliverSignalsModule()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		local ShowDialogResult: () -> () = SetupResult.host.showDialog((dataDialog(true)))
		local DrawAppResult, _, DrawAppResult3 = SetupResult.drawApp()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult)
		local OpenSurfacesResult = SetupResult.shellFocus.openSurfaces()
		ExpectFunction(OpenSurfacesResult.dialog and OpenSurfacesResult.dialog.frame).toBe(DrawAppResult)
		ExpectFunction(OpenSurfacesResult.dialog and OpenSurfacesResult.dialog.route).toBe(DATADIALOG)
		SetupResult.shell.commands.navigate("Alert")
		DeliverSignalsModule()
		SetupResult.draw()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult)
		ShowDialogResult()
		DrawAppResult3()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.shellFocus.openSurfaces().dialog).toBeNil()
		ExpectFunction(SetupResult.coreGui.getSelection()).never.toBe(DrawAppResult)
	end)
	ItFunction("keeps an app Dialog's selection and opener when a context Sheet opens under it", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), dataDialog (copy), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		local ShowDialogResult: () -> () = SetupResult.host.showDialog((dataDialog(true)))
		local _, DrawAppResult2, DrawAppResult3 = SetupResult.drawApp()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawAppResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Menu")
		DeliverSignalsModule()
		local DrawResult = SetupResult.draw()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult2)
		ShowDialogResult()
		DrawAppResult3()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult)
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupResult.names()).toEqual({ "Home" })
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
	end)
	ItFunction("focuses a DataDialog's first action instead of its frame, in either layer", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), dataDialog (copy), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		local ShowDialogResult: () -> () = SetupResult.host.showDialog((dataDialog(true)))
		local _, DrawAppResult2, DrawAppResult3 = SetupResult.drawApp(true)
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult2)
		ShowDialogResult()
		DrawAppResult3()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
		local ShowDialogResult1: () -> () = SetupResult.host.showDialog((dataDialog()))
		local _, DrawResult2_1, DrawResult3 = SetupResult.draw()
		local SetDefaultResult: () -> () = SetupResult.frames.setDefault(SetupResult.shell.state.transients(false)[1].key, DrawResult2_1)
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2_1)
		SetDefaultResult()
		ShowDialogResult1()
		DrawResult3()
	end)
	ItFunction("returns focus to the opener when an app Dialog route closes on Back", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.host.showDialog({ route = "Ask", isAppWide = true })
		local DrawAppResult, _, DrawAppResult3 = SetupResult.drawApp()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult)
		local Dialog = SetupResult.shellFocus.openSurfaces().dialog
		ExpectFunction(Dialog and Dialog.route).toBe("Ask")
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupResult.shell.appLayer(false)).toEqual({})
		DrawAppResult3()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
	end)
	ItFunction("gives an app Sheet focus in its own scope and returns it to the opener on Back", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.host.showSheet("Menu", nil, { isAppWide = true })
		local DrawAppResult, DrawAppResult2, DrawAppResult3 = SetupResult.drawApp()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult)
		local OpenSurfacesResult = SetupResult.shellFocus.openSurfaces()
		ExpectFunction(OpenSurfacesResult.transient).toBe(DrawAppResult)
		ExpectFunction(OpenSurfacesResult.dialog).toBeNil()
		SetupResult.coreGui.setSelection(DrawAppResult2)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(#SetupResult.shell.appLayer(false)).toBe(0)
		DrawAppResult3()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
	end)
	ItFunction("keeps an app Sheet above a context transient opened under it and below the app Dialog", function()
		-- upvalues: setup (upval), ExpectFunction (upval), DeliverSignalsModule (upval), dataDialog (copy)
		local SetupResult = setup()
		SetupResult.draw()
		SetupResult.host.showSheet("Menu", nil, { isAppWide = true })
		local DrawAppResult = SetupResult.drawApp()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult)
		SetupResult.shell.commands.navigate("Alert")
		DeliverSignalsModule()
		SetupResult.draw()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult)
		local ShowDialogResult: () -> () = SetupResult.host.showDialog((dataDialog(true)))
		local DrawAppResult1 = SetupResult.drawApp()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult1)
		ShowDialogResult()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawAppResult)
	end)
end)
DescribeFunction("tetheredScope", function()
	-- upvalues: setup (copy), DeliverSignalsModule (copy), ItFunction (copy), ExpectFunction (copy), list (copy), config (copy)
	local function openOverSheet()
		-- upvalues: setup (upval), DeliverSignalsModule (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Share")
		DeliverSignalsModule()
		local _, DrawResult2_1 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2_1)
		DeliverSignalsModule()
		
		return SetupResult, DrawResult2_1
	end
	
	ItFunction("takes focus in its own scope above the TransientLayer top, under Directional input", function()
		-- upvalues: openOverSheet (copy), ExpectFunction (upval), DeliverSignalsModule (upval)
		local OpenOverSheetResult = openOverSheet()
		local Menu, Menu2 = OpenOverSheetResult.drawTethered("menu")
		OpenOverSheetResult.shell.tethered.open("menu")
		OpenOverSheetResult.host.advance(0.1)
		ExpectFunction(OpenOverSheetResult.coreGui.getSelection()).toBe(Menu)
		OpenOverSheetResult.coreGui.setSelection(Menu2)
		DeliverSignalsModule()
		ExpectFunction(OpenOverSheetResult.shell.tethered.openKey(false)).toBe("menu")
	end)
	ItFunction("does not move focus into it when the last input is not Directional", function()
		-- upvalues: openOverSheet (copy), ExpectFunction (upval)
		local OpenOverSheetResult, OpenOverSheetResult2 = openOverSheet()
		OpenOverSheetResult.inputStore.setLastInputMode("Cursor")
		OpenOverSheetResult.drawTethered("menu")
		OpenOverSheetResult.shell.tethered.open("menu")
		OpenOverSheetResult.host.advance(0.1)
		ExpectFunction(OpenOverSheetResult.coreGui.getSelection()).toBe(OpenOverSheetResult2)
		ExpectFunction(OpenOverSheetResult.shell.tethered.openKey(false)).toBe("menu")
	end)
	ItFunction("closes, without onBackClose, once the selection that was inside it leaves", function()
		-- upvalues: openOverSheet (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
		local OpenOverSheetResult, OpenOverSheetResult2 = openOverSheet()
		local _, Menu2 = OpenOverSheetResult.drawTethered("menu")
		local Count = 0
		OpenOverSheetResult.shell.tethered.open("menu", {
			onBackClose = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		OpenOverSheetResult.host.advance(0.1)
		OpenOverSheetResult.coreGui.setSelection(Menu2)
		DeliverSignalsModule()
		ExpectFunction(OpenOverSheetResult.shell.tethered.openKey(false)).toBe("menu")
		OpenOverSheetResult.coreGui.setSelection(OpenOverSheetResult2)
		DeliverSignalsModule()
		ExpectFunction(OpenOverSheetResult.shell.tethered.openKey(false)).toBeNil()
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("stays open while the selection has never been inside it", function()
		-- upvalues: openOverSheet (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
		local OpenOverSheetResult, OpenOverSheetResult2 = openOverSheet()
		OpenOverSheetResult.inputStore.setLastInputMode("Cursor")
		OpenOverSheetResult.drawTethered("menu")
		OpenOverSheetResult.shell.tethered.open("menu")
		OpenOverSheetResult.host.advance(0.1)
		OpenOverSheetResult.coreGui.setSelection(OpenOverSheetResult2)
		DeliverSignalsModule()
		OpenOverSheetResult.coreGui.setSelection(nil)
		DeliverSignalsModule()
		ExpectFunction(OpenOverSheetResult.shell.tethered.openKey(false)).toBe("menu")
	end)
	
	for _, value in list do
		ItFunction(`{value.Name} closes it before the sheet, calls onBackClose and returns focus to the trigger`, function()
			-- upvalues: openOverSheet (copy), DeliverSignalsModule (upval), value (copy), config (upval), ExpectFunction (upval)
			local OpenOverSheetResult, OpenOverSheetResult2 = openOverSheet()
			local _, Menu2 = OpenOverSheetResult.drawTethered("menu")
			local Count = 0
			OpenOverSheetResult.shell.tethered.open("menu", {
				onBackClose = function()
					-- upvalues: Count (ref)
					Count += 1
				end
			})
			OpenOverSheetResult.host.advance(0.1)
			OpenOverSheetResult.coreGui.setSelection(Menu2)
			DeliverSignalsModule()
			
			if value == config then
				OpenOverSheetResult.shell.commands.handleBackButton()
			else
				OpenOverSheetResult.coreGui.press(value)
			end
			OpenOverSheetResult.host.advance(0.1)
			ExpectFunction(OpenOverSheetResult.shell.tethered.openKey(false)).toBeNil()
			ExpectFunction(Count).toBe(1)
			ExpectFunction(#OpenOverSheetResult.shell.active(false).context.transients).toBe(1)
			ExpectFunction(OpenOverSheetResult.coreGui.getSelection()).toBe(OpenOverSheetResult2)
			
			if value == config then
				OpenOverSheetResult.shell.commands.handleBackButton()
			else
				OpenOverSheetResult.coreGui.press(value)
			end
			ExpectFunction(#OpenOverSheetResult.shell.active(false).context.transients).toBe(0)
		end)
	end
	ItFunction("returns focus to the trigger when closed from outside (outside press, item select)", function()
		-- upvalues: openOverSheet (copy), ExpectFunction (upval)
		local OpenOverSheetResult, OpenOverSheetResult2 = openOverSheet()
		OpenOverSheetResult.drawTethered("menu")
		OpenOverSheetResult.shell.tethered.open("menu")
		OpenOverSheetResult.host.advance(0.1)
		OpenOverSheetResult.shell.tethered.close("menu")
		OpenOverSheetResult.host.advance(0.1)
		ExpectFunction(OpenOverSheetResult.coreGui.getSelection()).toBe(OpenOverSheetResult2)
	end)
	ItFunction("closes on a route change and leaves the page's focus to the page", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.drawTethered("menu")
		SetupResult.shell.tethered.open("menu")
		SetupResult.host.advance(0.1)
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBeNil()
		local DrawResult = SetupResult.draw()
		SetupResult.host.advance(0.1)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult)
	end)
	ItFunction("reports it as the ContextualMenu surface while open", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.draw()
		local Menu = SetupResult.drawTethered("menu")
		ExpectFunction(SetupResult.shellFocus.openSurfaces().tethered).toBeNil()
		SetupResult.shell.tethered.open("menu")
		ExpectFunction(SetupResult.shellFocus.openSurfaces().tethered).toBe(Menu)
		SetupResult.shell.tethered.close("menu")
		ExpectFunction(SetupResult.shellFocus.openSurfaces().tethered).toBeNil()
	end)
end)
DescribeFunction("deeperRouteClear", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy), DescribeFunction (copy), RecordSelectionsModule (copy), List (copy)
	ItFunction("on a deeper route, focuses the new page at once when it is drawn", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe((SetupResult.draw()))
	end)
	ItFunction("a switch to focus input after a push under cursor input leaves the selection where it was", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.inputStore.setLastInputMode("Cursor")
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		SetupResult.inputStore.setLastInputMode("Focus")
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
	end)
	ItFunction("focuses the new Screen at once entering a contextual Screen and on a Screen switch at the root", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.shell.commands.navigate("Games")
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe((SetupResult.draw()))
		SetupResult.shell.commands.navigate("Event")
		DeliverSignalsModule()
		ExpectFunction(SetupResult.coreGui.getSelection()).toBe((SetupResult.draw()))
	end)
	DescribeFunction("the first selection after a navigation is inside the new target", function()
		-- upvalues: setup (upval), RecordSelectionsModule (upval), List (upval), DeliverSignalsModule (upval), ItFunction (upval), ExpectFunction (upval)
		local function labels(p2, p3, DrawResult, NavButton)
			local List = {}
			
			for _, value in p3.log do
				local Selection = value.selection
				table.insert(List, if Selection == nil then "nil" elseif Selection == NavButton then "opener" elseif Selection == DrawResult or Selection:IsDescendantOf(DrawResult) then "page" elseif Selection == p2.headerBar or Selection:IsDescendantOf(p2.headerBar) then "HeaderBar" elseif Selection == p2.navigationBar or Selection:IsDescendantOf(p2.navigationBar) then "NavBar" else Selection:GetFullName())
			end
			return List
		end
		
		local function _(p4)
			-- upvalues: setup (upval)
			local SetupResult = setup()
			
			if p4 == "Directional" then
				SetupResult.inputStore.setPreferredInput("Directional")
			end
			return SetupResult
		end
		
		local _ = function(p4)
			-- upvalues: RecordSelectionsModule (upval), List (upval)
			local RecordSelectionsModuleResult = RecordSelectionsModule(p4.coreGui, p4.host.clock)
			table.insert(List, RecordSelectionsModuleResult.stop)
			
			return RecordSelectionsModuleResult
		end
		
		local function settle(p4)
			-- upvalues: DeliverSignalsModule (upval)
			for _ = 1, 10 do
				p4.host.advance(0.1)
				DeliverSignalsModule()
			end
		end
		
		for _, value in { "Focus", "Directional" } do
			ItFunction(`{value}: push lands in the pushed page first`, function()
				-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), settle (copy), labels (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local _, DrawResult2 = SetupResult.draw()
				SetupResult.coreGui.setSelection(DrawResult2)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				SetupResult.shell.commands.navigate("Settings")
				DeliverSignalsModule()
				SetupResult.host.advance(0.05)
				local DrawResult = SetupResult.draw()
				settle(SetupResult)
				RecordSelectionsModuleResult.stop()
				local LabelsResult = labels(SetupResult, RecordSelectionsModuleResult, DrawResult, DrawResult2)
				ExpectFunction(LabelsResult[1]).toBe("page")
				ExpectFunction(LabelsResult[#LabelsResult]).toBe("page")
			end)
			ItFunction(`{value}: back lands in the page below first`, function()
				-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), settle (copy), labels (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local DrawResult, DrawResult2 = SetupResult.draw()
				SetupResult.coreGui.setSelection(DrawResult2)
				DeliverSignalsModule()
				SetupResult.shell.commands.navigate("Settings")
				DeliverSignalsModule()
				local _, DrawResult2_1, DrawResult3 = SetupResult.draw()
				SetupResult.coreGui.setSelection(DrawResult2_1)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				SetupResult.shell.commands.goBack()
				DeliverSignalsModule()
				DrawResult3()
				settle(SetupResult)
				RecordSelectionsModuleResult.stop()
				local LabelsResult = labels(SetupResult, RecordSelectionsModuleResult, DrawResult, DrawResult2_1)
				ExpectFunction(LabelsResult[1]).toBe("page")
				ExpectFunction(LabelsResult[#LabelsResult]).toBe("page")
			end)
			ItFunction(`{value}: a tab press lands in the new tab's content first (Q2)`, function()
				-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), RecordSelectionsModule (upval), List (upval), settle (copy), labels (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				SetupResult.draw()
				SetupResult.coreGui.setSelection(SetupResult.navButton)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				SetupResult.shell.commands.navigate("Games")
				DeliverSignalsModule()
				SetupResult.host.advance(0.05)
				local DrawResult = SetupResult.draw()
				settle(SetupResult)
				RecordSelectionsModuleResult.stop()
				local LabelsResult = labels(SetupResult, RecordSelectionsModuleResult, DrawResult, SetupResult.navButton)
				ExpectFunction(LabelsResult[1]).toBe("page")
				ExpectFunction(LabelsResult[#LabelsResult]).toBe("page")
			end)
			ItFunction(`{value}: a tab press back to a restored tab lands in its top page first (NAV-009)`, function()
				-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), settle (copy), RecordSelectionsModule (upval), List (upval), ExpectFunction (upval), labels (copy)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local DrawResult = SetupResult.draw()
				SetupResult.shell.commands.navigate("Settings")
				DeliverSignalsModule()
				local DrawResult1 = SetupResult.draw()
				local Second = Instance.new("Frame")
				Second.Name = "Second"
				Second.BackgroundTransparency = 1
				Second.Selectable = true
				Second.Size = UDim2.fromOffset(10, 10)
				Second.Parent = DrawResult1
				SetupResult.coreGui.setSelection(Second)
				DeliverSignalsModule()
				SetupResult.shell.commands.pressTab("Games")
				DeliverSignalsModule()
				SetupResult.host.advance(0.05)
				SetupResult.draw()
				settle(SetupResult)
				SetupResult.coreGui.setSelection(SetupResult.navButton)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				SetupResult.shell.commands.pressTab("Home")
				DeliverSignalsModule()
				settle(SetupResult)
				RecordSelectionsModuleResult.stop()
				ExpectFunction(SetupResult.names()).toEqual({ "Home", "Settings" })
				ExpectFunction(labels(SetupResult, RecordSelectionsModuleResult, DrawResult1, SetupResult.navButton)[1]).toBe("page")
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(Second)
				ExpectFunction(SetupResult.coreGui.getSelection():IsDescendantOf(DrawResult)).toBe(false)
			end)
			ItFunction(`{value}: a Dialog's close returns to its opener in the page`, function()
				-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), settle (copy), RecordSelectionsModule (upval), List (upval), labels (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local DrawResult, DrawResult2 = SetupResult.draw()
				SetupResult.coreGui.setSelection(DrawResult2)
				DeliverSignalsModule()
				SetupResult.shell.commands.navigate("Alert")
				DeliverSignalsModule()
				local _, DrawResult2_1, DrawResult3 = SetupResult.draw()
				settle(SetupResult)
				SetupResult.coreGui.setSelection(DrawResult2_1)
				DeliverSignalsModule()
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
				DrawResult3()
				settle(SetupResult)
				RecordSelectionsModuleResult.stop()
				ExpectFunction(labels(SetupResult, RecordSelectionsModuleResult, DrawResult, nil)[1]).toBe("page")
				ExpectFunction(SetupResult.coreGui.getSelection()).toBe(DrawResult2)
			end)
			ItFunction(`{value}: a Dialog's close lands in the page first when its opener is gone`, function()
				-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), settle (copy), RecordSelectionsModule (upval), List (upval), labels (copy), ExpectFunction (upval)
				local SetupResult = setup()
				
				if value == "Directional" then
					SetupResult.inputStore.setPreferredInput("Directional")
				end
				local DrawResult, DrawResult2 = SetupResult.draw()
				SetupResult.coreGui.setSelection(DrawResult2)
				DeliverSignalsModule()
				SetupResult.shell.commands.navigate("Alert")
				DeliverSignalsModule()
				local _, DrawResult2_1, DrawResult3 = SetupResult.draw()
				settle(SetupResult)
				SetupResult.coreGui.setSelection(DrawResult2_1)
				DeliverSignalsModule()
				DrawResult2:Destroy()
				local RecordSelectionsModuleResult = RecordSelectionsModule(SetupResult.coreGui, SetupResult.host.clock)
				table.insert(List, RecordSelectionsModuleResult.stop)
				SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
				DrawResult3()
				settle(SetupResult)
				RecordSelectionsModuleResult.stop()
				local LabelsResult = labels(SetupResult, RecordSelectionsModuleResult, DrawResult, nil)
				ExpectFunction(LabelsResult[1]).toBe("page")
				ExpectFunction(LabelsResult[#LabelsResult]).toBe("page")
			end)
		end
	end)
end)
DescribeFunction("notificationFocusMode", function()
	-- upvalues: setup (copy), DeliverSignalsModule (copy), FocusTargetFunction (copy), List (copy), ItFunction (copy), ExpectFunction (copy)
	local ButtonSelect = Enum.KeyCode.ButtonSelect
	
	local function actions(p2)
		local List = {}
		
		for i, Text in { "Later", "Join" } do
			table.insert(List, {
				text = Text,
				onActivated = function() end,
				variant = if i == p2 then "Growth" else nil
			})
		end
		return List
	end
	
	local function setupShowing(Actions)
		-- upvalues: setup (upval), DeliverSignalsModule (upval), FocusTargetFunction (upval), List (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.inputStore.setPreferredInput("Directional")
		local Requests = SetupResult.shell.requests
		local A = Requests.showNotification({ text = "a", actions = Actions })
		SetupResult.host.advance(1)
		local Overlay = SetupResult.overlay
		local NotificationActions = Instance.new("Frame")
		NotificationActions.Name = "NotificationActions"
		NotificationActions.BackgroundTransparency = 1
		NotificationActions.Selectable = true
		NotificationActions.Size = UDim2.fromOffset(10, 10)
		NotificationActions.Parent = Overlay
		NotificationActions.Selectable = false
		local Frames = {}
		local v1 = 1
		local CountActions: number = if Actions then #Actions else 0
		for i = v1, CountActions do
			local Frame = Instance.new("Frame")
			Frame.Name = `Action{i}`
			Frame.BackgroundTransparency = 1
			Frame.Selectable = true
			Frame.Size = UDim2.fromOffset(10, 10)
			Frame.Parent = NotificationActions
			Frames[i] = Frame
		end
		local SetNotificationResult = SetupResult.frames.setNotification(NotificationActions)
		local FocusTargetResult = FocusTargetFunction(Actions)
		local SetNotificationTargetResult = if FocusTargetResult then SetupResult.frames.setNotificationTarget(Frames[FocusTargetResult]) else nil
		table.insert(List, function()
			-- upvalues: SetNotificationTargetResult (copy), SetNotificationResult (copy), A (copy)
			if SetNotificationTargetResult then
				SetNotificationTargetResult()
			end
			SetNotificationResult()
			A.dismiss()
		end)
		
		return SetupResult, DrawResult2, Frames, Requests, A
	end
	
	local function _(p3, p4)
		-- upvalues: ButtonSelect (copy)
		local HoldResult = p3.coreGui.hold(ButtonSelect)
		p3.host.advance(p4)
		
		return HoldResult
	end
	
	ItFunction("hold Select focuses the default action, B returns focus", function()
		-- upvalues: setupShowing (copy), actions (copy), ButtonSelect (copy), ExpectFunction (upval)
		local SetupShowingResult, SetupShowingResult2, SetupShowingResult3, SetupShowingResult4 = setupShowing((actions(2)))
		local HoldResult: () -> () = SetupShowingResult.coreGui.hold(ButtonSelect)
		SetupShowingResult.host.advance(0.9)
		ExpectFunction(SetupShowingResult4.notificationHeldSince(false)).never.toBeNil()
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult2)
		SetupShowingResult.host.advance(0.1)
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult3[2])
		ExpectFunction(SetupShowingResult4.notificationFocused(false)).toBe(true)
		HoldResult()
		SetupShowingResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupShowingResult4.notificationFocused(false)).toBe(false)
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult2)
		ExpectFunction(SetupShowingResult.names()).toEqual({ "Home" })
	end)
	ItFunction("in focus mode the user can move to another action and it stays", function()
		-- upvalues: setupShowing (copy), actions (copy), ButtonSelect (copy), ExpectFunction (upval), DeliverSignalsModule (upval)
		local SetupShowingResult, _, SetupShowingResult3 = setupShowing((actions(2)))
		local HoldResult: () -> () = SetupShowingResult.coreGui.hold(ButtonSelect)
		SetupShowingResult.host.advance(1)
		HoldResult()
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult3[2])
		SetupShowingResult.coreGui.setSelection(SetupShowingResult3[1])
		DeliverSignalsModule()
		SetupShowingResult.host.advance(1)
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult3[1])
	end)
	ItFunction("hold Select focuses the first action when none is the default", function()
		-- upvalues: setupShowing (copy), actions (copy), ButtonSelect (copy), ExpectFunction (upval)
		local SetupShowingResult, _, SetupShowingResult3 = setupShowing((actions()))
		local HoldResult: () -> () = SetupShowingResult.coreGui.hold(ButtonSelect)
		SetupShowingResult.host.advance(1)
		HoldResult()
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult3[1])
	end)
	ItFunction("a hold released early leaves focus where it was", function()
		-- upvalues: setupShowing (copy), actions (copy), ButtonSelect (copy), ExpectFunction (upval)
		local SetupShowingResult, SetupShowingResult2, _, SetupShowingResult4 = setupShowing((actions(2)))
		local HoldResult: () -> () = SetupShowingResult.coreGui.hold(ButtonSelect)
		SetupShowingResult.host.advance(0.5)
		HoldResult()
		SetupShowingResult.host.advance(1)
		ExpectFunction(SetupShowingResult4.notificationHeldSince(false)).toBeNil()
		ExpectFunction(SetupShowingResult4.notificationFocused(false)).toBe(false)
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult2)
	end)
	ItFunction("hold Select under a modal Dialog leaves focus in the Dialog", function()
		-- upvalues: setupShowing (copy), actions (copy), DeliverSignalsModule (upval), ButtonSelect (copy), ExpectFunction (upval)
		local SetupShowingResult, _, _, SetupShowingResult4 = setupShowing((actions(2)))
		SetupShowingResult.shell.commands.navigate("Alert")
		DeliverSignalsModule()
		local _, DrawResult2 = SetupShowingResult.draw()
		SetupShowingResult.host.advance(0.1)
		SetupShowingResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		local HoldResult: () -> () = SetupShowingResult.coreGui.hold(ButtonSelect)
		SetupShowingResult.host.advance(2)
		HoldResult()
		ExpectFunction(SetupShowingResult4.notificationHeldSince(false)).toBeNil()
		ExpectFunction(SetupShowingResult4.notificationFocused(false)).toBe(false)
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(DrawResult2)
	end)
	ItFunction("hold Select under an app Dialog leaves focus in the Dialog", function()
		-- upvalues: setupShowing (copy), actions (copy), ExpectFunction (upval), ButtonSelect (copy)
		local SetupShowingResult, _, _, SetupShowingResult4 = setupShowing((actions(2)))
		SetupShowingResult.host.showDialog({
			title = "t",
			body = "b",
			isAppWide = true,
			actions = {
				{
					text = "ok",
					onActivated = function() end
				}
			},
			onDismiss = function() end
		})
		local _, DrawAppResult2 = SetupShowingResult.drawApp(true)
		SetupShowingResult.host.advance(0.1)
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(DrawAppResult2)
		local HoldResult: () -> () = SetupShowingResult.coreGui.hold(ButtonSelect)
		SetupShowingResult.host.advance(2)
		HoldResult()
		ExpectFunction(SetupShowingResult4.notificationFocused(false)).toBe(false)
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(DrawAppResult2)
	end)
	ItFunction("hold Select does nothing for a Notification with no actions, or without Directional input", function()
		-- upvalues: setupShowing (copy), ButtonSelect (copy), ExpectFunction (upval), actions (copy)
		local SetupShowingResult, SetupShowingResult2, _, SetupShowingResult4 = setupShowing(nil)
		local HoldResult: () -> () = SetupShowingResult.coreGui.hold(ButtonSelect)
		SetupShowingResult.host.advance(2)
		HoldResult()
		ExpectFunction(SetupShowingResult4.notificationHeldSince(false)).toBeNil()
		ExpectFunction(SetupShowingResult4.notificationFocused(false)).toBe(false)
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult2)
		local SetupShowingResult1, SetupShowingResult2_1, _, SetupShowingResult4_1 = setupShowing((actions(2)))
		SetupShowingResult1.inputStore.setPreferredInput("Pointer")
		local HoldResult1: () -> () = SetupShowingResult1.coreGui.hold(ButtonSelect)
		SetupShowingResult1.host.advance(2)
		HoldResult1()
		ExpectFunction(SetupShowingResult4_1.notificationFocused(false)).toBe(false)
		ExpectFunction(SetupShowingResult1.coreGui.getSelection()).toBe(SetupShowingResult2_1)
	end)
	ItFunction("the Notification's dismissal leaves focus mode and returns focus to its origin", function()
		-- upvalues: setupShowing (copy), actions (copy), ButtonSelect (copy), ExpectFunction (upval)
		local SetupShowingResult, SetupShowingResult2, SetupShowingResult3, SetupShowingResult4, SetupShowingResult5 = setupShowing((actions(2)))
		local HoldResult: () -> () = SetupShowingResult.coreGui.hold(ButtonSelect)
		SetupShowingResult.host.advance(1)
		HoldResult()
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult3[2])
		SetupShowingResult5.dismiss()
		ExpectFunction(SetupShowingResult4.notificationFocused(false)).toBe(false)
		ExpectFunction(SetupShowingResult.coreGui.getSelection()).toBe(SetupShowingResult2)
	end)
	ItFunction("focus mode holds the timer; leaving it restarts the full duration", function()
		-- upvalues: setupShowing (copy), actions (copy), ButtonSelect (copy), ExpectFunction (upval)
		local SetupShowingResult, _, _, SetupShowingResult4 = setupShowing((actions(2)))
		local HoldResult: () -> () = SetupShowingResult.coreGui.hold(ButtonSelect)
		SetupShowingResult.host.advance(1)
		HoldResult()
		SetupShowingResult.host.advance(60)
		ExpectFunction(SetupShowingResult4.currentNotification(false)).never.toBeNil()
		SetupShowingResult.coreGui.press(Enum.KeyCode.ButtonB)
		SetupShowingResult.host.advance(4.99)
		ExpectFunction(SetupShowingResult4.currentNotification(false)).never.toBeNil()
		SetupShowingResult.host.advance(0.01)
		ExpectFunction(SetupShowingResult4.currentNotification(false)).toBeNil()
	end)
end)
DescribeFunction("companionScope", function()
	-- upvalues: setup (copy), DeliverSignalsModule (copy), List (copy), ItFunction (copy), ExpectFunction (copy)
	local ButtonSelect = Enum.KeyCode.ButtonSelect
	
	local function setupCompanion()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), List (upval)
		local SetupResult = setup()
		local _, DrawResult2 = SetupResult.draw()
		SetupResult.host.advance(0.1)
		SetupResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		SetupResult.inputStore.setPreferredInput("Directional")
		local Call = SetupResult.shell.requests.showCompanion("Call")
		local Overlay = SetupResult.overlay
		local CompanionCard = Instance.new("Frame")
		CompanionCard.Name = "CompanionCard"
		CompanionCard.BackgroundTransparency = 1
		CompanionCard.Selectable = true
		CompanionCard.Size = UDim2.fromOffset(10, 10)
		CompanionCard.Parent = Overlay
		CompanionCard.Selectable = false
		local Expand = Instance.new("Frame")
		Expand.Name = "Expand"
		Expand.BackgroundTransparency = 1
		Expand.Selectable = true
		Expand.Size = UDim2.fromOffset(10, 10)
		Expand.Parent = CompanionCard
		local Other = Instance.new("Frame")
		Other.Name = "Other"
		Other.BackgroundTransparency = 1
		Other.Selectable = true
		Other.Size = UDim2.fromOffset(10, 10)
		Other.Parent = CompanionCard
		local SetCompanionResult = SetupResult.frames.setCompanion(CompanionCard)
		SetupResult.host.advance(0.1)
		table.insert(List, function()
			-- upvalues: SetCompanionResult (copy), Call (copy)
			SetCompanionResult()
			Call()
		end)
		
		return SetupResult, DrawResult2, Expand, Other
	end
	
	ItFunction("takes no focus when it shows", function()
		-- upvalues: setupCompanion (copy), ExpectFunction (upval)
		local SetupCompanionResult, SetupCompanionResult2 = setupCompanion()
		SetupCompanionResult.host.advance(1)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult2)
	end)
	ItFunction("hold Select enters it and B returns focus", function()
		-- upvalues: setupCompanion (copy), ButtonSelect (copy), ExpectFunction (upval), DeliverSignalsModule (upval)
		local SetupCompanionResult, SetupCompanionResult2, SetupCompanionResult3, SetupCompanionResult4 = setupCompanion()
		local HoldResult: () -> () = SetupCompanionResult.coreGui.hold(ButtonSelect)
		SetupCompanionResult.host.advance(0.9)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult2)
		SetupCompanionResult.host.advance(0.1)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult3)
		HoldResult()
		SetupCompanionResult.coreGui.setSelection(SetupCompanionResult4)
		DeliverSignalsModule()
		SetupCompanionResult.host.advance(0.5)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult4)
		SetupCompanionResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult2)
		ExpectFunction(SetupCompanionResult.shell.appCompanion(false)).never.toBeNil()
		ExpectFunction(SetupCompanionResult.names()).toEqual({ "Home" })
	end)
	ItFunction("a second hold entry returns focus to that hold's origin, not the first one's", function()
		-- upvalues: setupCompanion (copy), ButtonSelect (copy), ExpectFunction (upval), DeliverSignalsModule (upval)
		local SetupCompanionResult, SetupCompanionResult2, SetupCompanionResult3 = setupCompanion()
		local Parent = SetupCompanionResult2.Parent
		local TileB = Instance.new("Frame")
		TileB.Name = "TileB"
		TileB.BackgroundTransparency = 1
		TileB.Selectable = true
		TileB.Size = UDim2.fromOffset(10, 10)
		TileB.Parent = Parent
		local HoldResult: () -> () = SetupCompanionResult.coreGui.hold(ButtonSelect)
		SetupCompanionResult.host.advance(1)
		HoldResult()
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult3)
		SetupCompanionResult.coreGui.setSelection(TileB)
		DeliverSignalsModule()
		SetupCompanionResult.host.advance(0.5)
		local HoldResult1: () -> () = SetupCompanionResult.coreGui.hold(ButtonSelect)
		SetupCompanionResult.host.advance(1)
		HoldResult1()
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult3)
		SetupCompanionResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(TileB)
	end)
	ItFunction("hold Select prefers a Notification with actions, and does nothing under a modal Dialog", function()
		-- upvalues: setupCompanion (copy), ButtonSelect (copy), ExpectFunction (upval), DeliverSignalsModule (upval)
		local SetupCompanionResult, SetupCompanionResult2, SetupCompanionResult3 = setupCompanion()
		local A = SetupCompanionResult.shell.requests.showNotification({
			text = "a",
			actions = {
				{
					text = "Join",
					onActivated = function() end
				}
			}
		})
		SetupCompanionResult.host.advance(1)
		local Overlay = SetupCompanionResult.overlay
		local NotificationActions = Instance.new("Frame")
		NotificationActions.Name = "NotificationActions"
		NotificationActions.BackgroundTransparency = 1
		NotificationActions.Selectable = true
		NotificationActions.Size = UDim2.fromOffset(10, 10)
		NotificationActions.Parent = Overlay
		NotificationActions.Selectable = false
		local Join = Instance.new("Frame")
		Join.Name = "Join"
		Join.BackgroundTransparency = 1
		Join.Selectable = true
		Join.Size = UDim2.fromOffset(10, 10)
		Join.Parent = NotificationActions
		local SetNotificationResult: () -> () = SetupCompanionResult.frames.setNotification(NotificationActions)
		local SetNotificationTargetResult: () -> () = SetupCompanionResult.frames.setNotificationTarget(Join)
		local HoldResult: () -> () = SetupCompanionResult.coreGui.hold(ButtonSelect)
		SetupCompanionResult.host.advance(1)
		HoldResult()
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(Join)
		SetupCompanionResult.coreGui.press(Enum.KeyCode.ButtonB)
		SetNotificationTargetResult()
		SetNotificationResult()
		A.dismiss()
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult2)
		SetupCompanionResult.shell.commands.navigate("Alert")
		DeliverSignalsModule()
		local _, DrawResult2 = SetupCompanionResult.draw()
		SetupCompanionResult.host.advance(0.1)
		SetupCompanionResult.coreGui.setSelection(DrawResult2)
		DeliverSignalsModule()
		local HoldResult1: () -> () = SetupCompanionResult.coreGui.hold(ButtonSelect)
		SetupCompanionResult.host.advance(2)
		HoldResult1()
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(DrawResult2)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).never.toBe(SetupCompanionResult3)
	end)
	ItFunction("entered by D-pad, B runs the shell's Back chain; leaving by D-pad is not trapped", function()
		-- upvalues: setupCompanion (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupCompanionResult, SetupCompanionResult2, SetupCompanionResult3, SetupCompanionResult4 = setupCompanion()
		SetupCompanionResult.coreGui.setSelection(SetupCompanionResult3)
		DeliverSignalsModule()
		SetupCompanionResult.host.advance(0.5)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult3)
		SetupCompanionResult.coreGui.setSelection(SetupCompanionResult2)
		DeliverSignalsModule()
		SetupCompanionResult.host.advance(0.5)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult2)
		SetupCompanionResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		SetupCompanionResult.coreGui.setSelection(SetupCompanionResult4)
		DeliverSignalsModule()
		SetupCompanionResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupCompanionResult.names()).toEqual({ "Home" })
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult4)
		ExpectFunction(SetupCompanionResult.shell.appCompanion(false)).never.toBeNil()
		SetupCompanionResult.coreGui.setSelection(SetupCompanionResult2)
		DeliverSignalsModule()
		local HoldResult: () -> () = SetupCompanionResult.coreGui.hold(Enum.KeyCode.ButtonSelect)
		SetupCompanionResult.host.advance(1)
		HoldResult()
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult3)
		SetupCompanionResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		SetupCompanionResult.coreGui.setSelection(SetupCompanionResult2)
		DeliverSignalsModule()
		SetupCompanionResult.coreGui.setSelection(SetupCompanionResult4)
		DeliverSignalsModule()
		SetupCompanionResult.coreGui.press(Enum.KeyCode.ButtonB)
		ExpectFunction(SetupCompanionResult.names()).toEqual({ "Home" })
	end)
	ItFunction("a Dialog opened from inside it returns focus there", function()
		-- upvalues: setupCompanion (copy), ButtonSelect (copy), ExpectFunction (upval)
		local SetupCompanionResult, _, SetupCompanionResult3 = setupCompanion()
		local HoldResult: () -> () = SetupCompanionResult.coreGui.hold(ButtonSelect)
		SetupCompanionResult.host.advance(1)
		HoldResult()
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult3)
		SetupCompanionResult.host.showDialog({
			title = "t",
			body = "b",
			isAppWide = true,
			actions = {
				{
					text = "ok",
					onActivated = function() end
				}
			},
			onDismiss = function() end
		})
		local _, DrawAppResult2, DrawAppResult3 = SetupCompanionResult.drawApp(true)
		SetupCompanionResult.host.advance(0.1)
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(DrawAppResult2)
		SetupCompanionResult.shell.appLayer(false)[1].request.close()
		DrawAppResult3()
		ExpectFunction(SetupCompanionResult.coreGui.getSelection()).toBe(SetupCompanionResult3)
	end)
end)
DescribeFunction("covered app-owned surfaces hold no selection", function()
	-- upvalues: setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy), ItFunction (copy), List (copy)
	local function _(Ancestor, Ancestor1)
		return Ancestor ~= nil and (Ancestor == Ancestor1 or Ancestor:IsDescendantOf(Ancestor1))
	end
	
	local _ = function(p3)
		-- upvalues: setup (upval)
		local SetupResult = setup()
		
		if p3 == "Directional" then
			SetupResult.inputStore.setPreferredInput("Directional")
		end
		return SetupResult
	end
	
	local function settle(p3)
		-- upvalues: DeliverSignalsModule (upval)
		for _ = 1, 10 do
			p3.host.advance(0.1)
			DeliverSignalsModule()
		end
	end
	
	local function expectHeldBy(p4, DrawResult, Ancestor)
		-- upvalues: settle (copy), ExpectFunction (upval), DeliverSignalsModule (upval)
		settle(p4)
		local Selection = p4.coreGui.getSelection()
		ExpectFunction(Selection ~= nil and (Selection == Ancestor or Selection:IsDescendantOf(Ancestor))).toBe(false)
		local Selection1 = p4.coreGui.getSelection()
		ExpectFunction(Selection1 ~= nil and (Selection1 == DrawResult or Selection1:IsDescendantOf(DrawResult))).toBe(true)
		local LateControl = Instance.new("Frame")
		LateControl.Name = "LateControl"
		LateControl.BackgroundTransparency = 1
		LateControl.Selectable = true
		LateControl.Size = UDim2.fromOffset(10, 10)
		LateControl.Parent = Ancestor
		DeliverSignalsModule()
		settle(p4)
		local Selection2 = p4.coreGui.getSelection()
		ExpectFunction(Selection2 ~= nil and (Selection2 == Ancestor or Selection2:IsDescendantOf(Ancestor))).toBe(false)
		local Selection3 = p4.coreGui.getSelection()
		ExpectFunction(Selection3 ~= nil and (Selection3 == DrawResult or Selection3:IsDescendantOf(DrawResult))).toBe(true)
	end
	
	for _, value in { "Focus", "Directional" } do
		ItFunction(`{value}: a pushed route covers the page below`, function()
			-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), expectHeldBy (copy)
			local SetupResult = setup()
			
			if value == "Directional" then
				SetupResult.inputStore.setPreferredInput("Directional")
			end
			local DrawResult, DrawResult2 = SetupResult.draw()
			SetupResult.coreGui.setSelection(DrawResult2)
			DeliverSignalsModule()
			SetupResult.shell.commands.navigate("Settings")
			DeliverSignalsModule()
			SetupResult.host.advance(0.05)
			expectHeldBy(SetupResult, SetupResult.draw(), DrawResult)
		end)
		ItFunction(`{value}: a transient covers the page`, function()
			-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), expectHeldBy (copy)
			local SetupResult = setup()
			
			if value == "Directional" then
				SetupResult.inputStore.setPreferredInput("Directional")
			end
			local DrawResult, DrawResult2 = SetupResult.draw()
			SetupResult.coreGui.setSelection(DrawResult2)
			DeliverSignalsModule()
			SetupResult.shell.commands.navigate("Share")
			DeliverSignalsModule()
			expectHeldBy(SetupResult, SetupResult.draw(), DrawResult)
		end)
		ItFunction(`{value}: the drawer covers the rail and the page`, function()
			-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), List (upval), settle (copy), ExpectFunction (upval), expectHeldBy (copy)
			local SetupResult = setup()
			
			if value == "Directional" then
				SetupResult.inputStore.setPreferredInput("Directional")
			end
			local DrawResult = SetupResult.draw()
			SetupResult.host.advance(0.1)
			SetupResult.coreGui.setSelection(SetupResult.navButton)
			DeliverSignalsModule()
			SetupResult.shell.requests.showDrawer("AppNavRail")
			local DrawerResult = SetupResult.shell.drawer(false)
			local Overlay = SetupResult.overlay
			local NavigationDrawerPanel = Instance.new("Frame")
			NavigationDrawerPanel.Name = "NavigationDrawerPanel"
			NavigationDrawerPanel.BackgroundTransparency = 1
			NavigationDrawerPanel.Selectable = true
			NavigationDrawerPanel.Size = UDim2.fromOffset(10, 10)
			NavigationDrawerPanel.Parent = Overlay
			local Item = Instance.new("Frame")
			Item.Name = "Item"
			Item.BackgroundTransparency = 1
			Item.Selectable = true
			Item.Size = UDim2.fromOffset(10, 10)
			Item.Parent = NavigationDrawerPanel
			table.insert(List, SetupResult.frames.setEntry(DrawerResult.entry.key, NavigationDrawerPanel))
			settle(SetupResult)
			local Selection = SetupResult.coreGui.getSelection()
			ExpectFunction(Selection ~= nil and (Selection == DrawResult or Selection:IsDescendantOf(DrawResult))).toBe(false)
			expectHeldBy(SetupResult, NavigationDrawerPanel, SetupResult.navigationBar)
		end)
		ItFunction(`{value}: an app-layer entry covers a context transient`, function()
			-- upvalues: value (copy), setup (upval), DeliverSignalsModule (upval), settle (copy), expectHeldBy (copy)
			local SetupResult = setup()
			
			if value == "Directional" then
				SetupResult.inputStore.setPreferredInput("Directional")
			end
			SetupResult.draw()
			SetupResult.shell.commands.navigate("Share")
			DeliverSignalsModule()
			local DrawResult, DrawResult2 = SetupResult.draw()
			settle(SetupResult)
			SetupResult.coreGui.setSelection(DrawResult2)
			DeliverSignalsModule()
			SetupResult.host.showSheet("Menu", nil, { isAppWide = true })
			expectHeldBy(SetupResult, SetupResult.drawApp(), DrawResult)
		end)
	end
end)
DescribeFunction("openSurfaces", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	ItFunction("names the open surfaces and the routes", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.draw()
		SetupResult.shell.commands.navigate("Settings")
		DeliverSignalsModule()
		local DrawResult = SetupResult.draw()
		SetupResult.shell.commands.navigate("Share")
		DeliverSignalsModule()
		local DrawResult1 = SetupResult.draw()
		local OpenSurfacesResult = SetupResult.shellFocus.openSurfaces()
		ExpectFunction(OpenSurfacesResult.page).toBe(DrawResult)
		ExpectFunction(OpenSurfacesResult.transient).toBe(DrawResult1)
		ExpectFunction(OpenSurfacesResult.navigationBar).toBe(SetupResult.navigationBar)
		ExpectFunction(OpenSurfacesResult.currentRoute).toBe("Settings")
		ExpectFunction(OpenSurfacesResult.previousRoute).toBe("Home")
		ExpectFunction(OpenSurfacesResult.dialog).toBeNil()
	end)
end)