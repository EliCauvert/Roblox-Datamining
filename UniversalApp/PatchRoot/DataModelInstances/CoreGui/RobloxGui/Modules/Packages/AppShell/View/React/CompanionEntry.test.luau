local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local InstallFunction = v1.install
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local CoreGui = game:GetService("CoreGui")
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Companions = {}

local function recordCompanion(p1, p2)
	-- upvalues: Companions (copy)
	Companions[p1.key] = p2.companion
	
	return {}
end

local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home", "Chat" },
	roles = { Home = { region = "content" } },
	transients = {
		AppLayoutsModule.transient("Notice", { dialog = { testId = "NoticeDialog" } }),
		AppLayoutsModule.transient("Call", { isAppWide = true, companion = {} }, nil, nil, recordCompanion),
		AppLayoutsModule.transient("ExpandedCall", {
			isAppWide = true,
			companion = { defaultPresentation = "expanded" }
		}, nil, nil, recordCompanion)
	}
})
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local Medium = 0
local Collapsed = SignalsModule.createSignal("collapsed")

local function CallScreen(p1)
	-- upvalues: Companions (copy), SignalsReactModule (copy), Collapsed (copy), UseTokensFunction (copy), Medium (ref), TypedReactModule (copy), FoundationModule (copy)
	local Companion = Companions[p1.entry.key]
	local UseSignalStateResult = SignalsReactModule.useSignalState(if Companion then Companion.presentation else Collapsed)
	local Config = if Companion then {
		presentation = UseSignalStateResult,
		expand = Companion.expand,
		collapse = Companion.collapse,
		dismiss = Companion.dismiss
	} else nil
	Medium = UseTokensFunction().Padding.Medium
	local UseStateResult, UseStateResult2 = TypedReactModule.useState(0)
	
	return if Config == nil then nil else TypedReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, {
		Layout = TypedReactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.Name }),
		Presentation = TypedReactModule.createElement("TextLabel", {
			Text = `{Config.presentation}:{UseStateResult}`,
			Size = UDim2.fromOffset(100, 20),
			[TypedReactModule.Tag] = "data-testid=CallState"
		}),
		Count = TypedReactModule.createElement("TextButton", {
			Text = "Count",
			Size = UDim2.fromOffset(40, 20),
			[TypedReactModule.Event.Activated] = function()
				-- upvalues: UseStateResult2 (copy), UseStateResult (copy)
				UseStateResult2(UseStateResult + 1)
			end
		}),
		Toggle = TypedReactModule.createElement("TextButton", {
			Text = "Toggle",
			Size = UDim2.fromOffset(40, 20),
			[TypedReactModule.Event.Activated] = if Config.presentation == "expanded" then Config.collapse else Config.expand
		}),
		Popover = TypedReactModule.createElement(FoundationModule.Popover.Root, { isOpen = true, testId = "CompanionPopover" }, {
			Anchor = TypedReactModule.createElement(FoundationModule.Popover.Anchor, nil, {
				Pin = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(10, 10) })
			}),
			Content = TypedReactModule.createElement(FoundationModule.Popover.Content, nil, {
				Note = TypedReactModule.createElement("TextLabel", { Text = "In popover", Size = UDim2.fromOffset(60, 20) })
			})
		}),
		End = TypedReactModule.createElement("TextButton", {
			Text = "End",
			Size = UDim2.fromOffset(40, 20),
			[TypedReactModule.Event.Activated] = Config.dismiss
		})
	})
end

local function setup(Vector)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), SignalsModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), CoreGui (copy), List (copy), TypedReactModule (copy), CallScreen (copy), InstallFunction (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), AppShellRootModule (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector or Vector2.new(1280, 720) }, { createTransientRequests = CreateTransientRequestsModule })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local Signal, Signal2 = SignalsModule.createSignal({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		coreUiTop = 0
	})
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = CreateChromeLayoutStoreModule(),
		safeArea = Signal,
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
	
	local function renderEntry(Entry)
		-- upvalues: TypedReactModule (upval), CallScreen (upval)
		return if Entry.name == "Call" or Entry.name == "ExpandedCall" then TypedReactModule.createElement(CallScreen, { entry = Entry }) else TypedReactModule.createElement("TextLabel", { Text = Entry.name, Size = UDim2.fromOffset(100, 40) })
	end
	
	return {
		host = CallbackResult,
		display = CallbackResult2,
		shell = AppShellModule,
		requests = AppShellModule.requests,
		layout = RootLayoutModule,
		overlay = FoundationOverlay,
		setSafeArea = function(p1)
			-- upvalues: Signal2 (copy)
			Signal2({
				coreUiTop = 0,
				left = p1.left,
				top = p1.top,
				right = p1.right,
				bottom = p1.bottom
			})
		end,
		render = function()
			-- upvalues: InstallFunction (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), FoundationOverlay (copy), OverlayStyleLinkModule (upval), AppShellRootModule (upval), RootLayoutModule (copy), renderEntry (copy)
			InstallFunction()
			
			return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = FoundationOverlay }, {
				OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = FoundationOverlay }),
				Root = TypedReactModule.createElement(AppShellRootModule, { layout = RootLayoutModule, renderEntry = renderEntry })
			}))
		end
	}
end

local function _(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return ReactTestingLibraryModule.within(p1.overlay)
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return (ReactTestingLibraryModule.within(p1.overlay).queryByTestId("CompanionLayer"))
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return (ReactTestingLibraryModule.within(p1.overlay).getByTestId("CompanionCard"))
end

local function show(p1, p2)
	-- upvalues: ActFunction (copy)
	local function ShowCompanionResult() end
	
	ActFunction(function()
		-- upvalues: ShowCompanionResult (ref), p1 (copy), p2 (copy)
		ShowCompanionResult = p1.requests.showCompanion(p2 or "Call")
	end)
	
	return function()
		-- upvalues: ActFunction (upval), ShowCompanionResult (ref)
		ActFunction(ShowCompanionResult)
	end
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return ReactTestingLibraryModule.within(p1.overlay).getByTestId("CallState").Text
end

local _ = function(p1, p2)
	-- upvalues: Callback1 (copy), ReactTestingLibraryModule (copy)
	Callback1(ReactTestingLibraryModule.within(p1.overlay).getByText(p2))
end

local _ = function(p1, Parent)
	local Parent1 = Parent
	while Parent1.Parent ~= p1.overlay do
		Parent1 = Parent1.Parent
	end
	return Parent1
end

local _ = function(p2, p3)
	-- upvalues: ExpectFunction (copy)
	ExpectFunction(math.abs(p2 - p3) < 1).toBe(true)
end

DescribeFunction("CompanionEntry", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), show (copy), ActFunction (copy), Callback1 (copy), Medium (ref), WaitUntilModule (copy), CreateFakeEngineInterfaceModule (copy)
	ItFunction("draws in Foundation's overlay below the Popover, Sheet and Dialog elevations, only while one shows", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), show (upval)
		local SetupResult = setup()
		local RenderResult = SetupResult.render()
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer"))).toBeNil()
		local ShowResult: () -> () = show(SetupResult)
		local CompanionLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer")
		ExpectFunction(CompanionLayer.Parent).toBe(SetupResult.overlay)
		ExpectFunction(CompanionLayer.ZIndex >= 1 and CompanionLayer.ZIndex < 4).toBe(true)
		ExpectFunction(CompanionLayer.BackgroundTransparency).toBe(1)
		ExpectFunction(CompanionLayer.Active).toBe(false)
		ExpectFunction(CompanionLayer:IsDescendantOf((RenderResult.container:FindFirstChild("Shell", true)))).toBe(false)
		ShowResult()
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer"))).toBeNil()
	end)
	ItFunction("a Popover opened inside it draws above it, whatever FoundationSpatialModelV2 is", function()
		-- upvalues: setup (upval), show (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		show(SetupResult)
		local InPopoverByText = ReactTestingLibraryModule.within(SetupResult.overlay).getByText("In popover")
		local Parent = InPopoverByText
		while Parent.Parent ~= SetupResult.overlay do
			Parent = Parent.Parent
		end
		ExpectFunction(Parent).never.toBe((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer")))
		local Parent1 = InPopoverByText
		while Parent1.Parent ~= SetupResult.overlay do
			Parent1 = Parent1.Parent
		end
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer").ZIndex < Parent1.ZIndex).toBe(true)
	end)
	ItFunction("a Dialog opened from it draws above it", function()
		-- upvalues: setup (upval), show (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		show(SetupResult)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.host.showDialog({ route = "Notice", isAppWide = true })
		end)
		local NoticeDialogBackdropByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NoticeDialog--backdrop")
		while NoticeDialogBackdropByTestId.Parent ~= SetupResult.overlay do
			NoticeDialogBackdropByTestId = NoticeDialogBackdropByTestId.Parent
		end
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer").ZIndex < NoticeDialogBackdropByTestId.ZIndex).toBe(true)
	end)
	ItFunction("an app-wide companion survives Screen Switching", function()
		-- upvalues: setup (upval), show (upval), Callback1 (upval), ReactTestingLibraryModule (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.render()
		show(SetupResult)
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Count"))
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.commands.pressTab("Chat")
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CallState").Text).toBe("collapsed:1")
	end)
	ItFunction("sits Collapsed at the top right of the safe area or Medium padding, 120 x 160, and follows a resize", function()
		-- upvalues: setup (upval), show (upval), Medium (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), ActFunction (upval)
		local SetupResult = setup(Vector2.new(1280, 720))
		SetupResult.render()
		show(SetupResult)
		local Medium1 = Medium
		local CompanionCardByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionCard")
		ExpectFunction(math.abs(CompanionCardByTestId.AbsoluteSize.X - 120) < 1).toBe(true)
		ExpectFunction(math.abs(CompanionCardByTestId.AbsoluteSize.Y - 160) < 1).toBe(true)
		local CompanionLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer")
		ExpectFunction(math.abs(CompanionCardByTestId.AbsolutePosition.X + 120 - (CompanionLayer.AbsolutePosition.X + CompanionLayer.AbsoluteSize.X - Medium1)) < 1).toBe(true)
		ExpectFunction(math.abs(CompanionCardByTestId.AbsolutePosition.Y - (CompanionLayer.AbsolutePosition.Y + Medium1)) < 1).toBe(true)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.setSafeArea({ left = 0, top = 50, right = 40, bottom = 0 })
			SetupResult.display.setViewportSize(Vector2.new(1000, 700))
		end)
		local CompanionLayer1 = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer")
		local CompanionCardByTestId1 = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionCard")
		ExpectFunction(math.abs(CompanionCardByTestId1.AbsolutePosition.X + 120 - (CompanionLayer1.AbsolutePosition.X + CompanionLayer1.AbsoluteSize.X - math.max(0, Medium1 - 40))) < 1).toBe(true)
		ExpectFunction(math.abs(CompanionCardByTestId1.AbsolutePosition.Y - (CompanionLayer1.AbsolutePosition.Y + math.max(0, Medium1 - 50))) < 1).toBe(true)
	end)
	ItFunction("Expanded fills only a portrait viewport below Medium", function()
		-- upvalues: setup (upval), show (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Medium (upval)
		local SetupResult = setup(Vector2.new(390, 844))
		SetupResult.render()
		show(SetupResult, "ExpandedCall")
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CallState").Text).toBe("expanded:0")
		local CompanionLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer")
		ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionCard").AbsoluteSize.X - CompanionLayer.AbsoluteSize.X) < 1).toBe(true)
		ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionCard").AbsoluteSize.Y - CompanionLayer.AbsoluteSize.Y) < 1).toBe(true)
		ReactTestingLibraryModule.cleanup()
		
		for _, value in { Vector2.new(834, 1194), Vector2.new(1280, 720) } do
			local SetupResult1 = setup(value)
			SetupResult1.render()
			show(SetupResult1, "ExpandedCall")
			local Medium1 = Medium
			local CompanionLayer1 = ReactTestingLibraryModule.within(SetupResult1.overlay).queryByTestId("CompanionLayer")
			ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult1.overlay).getByTestId("CompanionCard").AbsoluteSize.X - 416) < 1).toBe(true)
			ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult1.overlay).getByTestId("CompanionCard").AbsoluteSize.Y - (CompanionLayer1.AbsoluteSize.Y - Medium1 * 2)) < 1).toBe(true)
			ReactTestingLibraryModule.cleanup()
		end
	end)
	ItFunction("a filled card paints past the overlay's top and bottom edges while its screen stays inside", function()
		-- upvalues: setup (upval), show (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		for _, value in {
			{ left = 0, top = 47, right = 0, bottom = 34 },
			{ left = 0, top = 0, right = 0, bottom = 0 }
		} do
			local SetupResult = setup(Vector2.new(390, 844))
			SetupResult.setSafeArea(value)
			SetupResult.render()
			show(SetupResult, "ExpandedCall")
			local CompanionLayer = ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer")
			local CompanionCardByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionCard")
			local CompanionScreenByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionScreen")
			ExpectFunction(math.abs(CompanionCardByTestId.AbsolutePosition.Y - (CompanionLayer.AbsolutePosition.Y - value.top)) < 1).toBe(true)
			ExpectFunction(math.abs(CompanionCardByTestId.AbsoluteSize.Y - (CompanionLayer.AbsoluteSize.Y + value.top + value.bottom)) < 1).toBe(true)
			ExpectFunction(math.abs(CompanionCardByTestId.AbsoluteSize.X - CompanionLayer.AbsoluteSize.X) < 1).toBe(true)
			ExpectFunction(math.abs(CompanionScreenByTestId.AbsolutePosition.Y - CompanionLayer.AbsolutePosition.Y) < 1).toBe(true)
			ExpectFunction(math.abs(CompanionScreenByTestId.AbsoluteSize.Y - CompanionLayer.AbsoluteSize.Y) < 1).toBe(true)
			ReactTestingLibraryModule.cleanup()
		end
	end)
	ItFunction("collapse keeps the content's state", function()
		-- upvalues: setup (upval), show (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.render()
		show(SetupResult)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CallState").Text).toBe("collapsed:0")
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Count"))
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Toggle"))
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CallState").Text).toBe("expanded:1")
		ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionCard").AbsoluteSize.X - 416) < 1).toBe(true)
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Count"))
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("Toggle"))
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CallState").Text).toBe("collapsed:2")
		ExpectFunction(math.abs(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionCard").AbsoluteSize.X - 120) < 1).toBe(true)
	end)
	ItFunction("its dismiss closes it, and the card is D-pad content registered for focus", function()
		-- upvalues: setup (upval), show (upval), WaitUntilModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), CreateFakeEngineInterfaceModule (upval), Callback1 (upval)
		local SetupResult = setup()
		SetupResult.render()
		show(SetupResult)
		WaitUntilModule(function()
			-- upvalues: SetupResult (copy), ReactTestingLibraryModule (upval)
			return ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionScreen").Visible
		end, "the companion's screen is shown")
		local CompanionResult = SetupResult.layout.focusFrames.companion(false)
		ExpectFunction(CompanionResult).toBe((ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("CompanionCard")))
		ExpectFunction(CompanionResult.SelectionGroup).toBe(false)
		local NavigableResult = CreateFakeEngineInterfaceModule().navigable(CompanionResult)
		ExpectFunction(#NavigableResult).toBe(3)
		
		for _, value in { "Count", "Toggle", "End" } do
			ExpectFunction(table.find(NavigableResult, (ReactTestingLibraryModule.within(SetupResult.overlay).getByText(value)))).never.toBeNil()
		end
		Callback1(ReactTestingLibraryModule.within(SetupResult.overlay).getByText("End"))
		ExpectFunction(SetupResult.shell.appCompanion(false)).toBeNil()
		ExpectFunction((ReactTestingLibraryModule.within(SetupResult.overlay).queryByTestId("CompanionLayer"))).toBeNil()
		ExpectFunction(SetupResult.layout.focusFrames.companion(false)).toBeNil()
	end)
end)