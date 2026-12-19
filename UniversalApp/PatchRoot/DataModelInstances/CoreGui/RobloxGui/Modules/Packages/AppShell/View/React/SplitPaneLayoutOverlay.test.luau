local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(AfterEachFunction)
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local config = {
	splitPaneLayout = 0,
	headerKeyFrame = 0,
	pageScrim = 0,
	entryFrame = {}
}
Jest.mock(Parent.AppShell.View.React.SplitPaneLayout, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.AppShell.View.React.SplitPaneLayout)
	
	return function(p1)
		-- upvalues: config (upval), RequireActualResult (copy)
		config.splitPaneLayout += 1
		
		return RequireActualResult(p1)
	end
end)
Jest.mock(Parent.AppShell.View.React.useEntryHandle, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.AppShell.View.React.useEntryHandle)
	
	return function(p1, p2, p3)
		-- upvalues: config (upval), RequireActualResult (copy)
		config.entryFrame[p2.name] = (config.entryFrame[p2.name] or 0) + 1
		
		return RequireActualResult(p1, p2, p3)
	end
end)
Jest.mock(Parent.AppShell.View.React.usePageMotion, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.AppShell.View.React.usePageMotion)
	local t = {}
	
	local function proxyOf(Main)
		-- upvalues: t (copy), config (upval)
		local Entry = t[Main]
		
		if Entry == nil then
			Entry = setmetatable({}, {
				__index = function(_, p1)
					-- upvalues: config (upval), Main (copy)
					if p1 == "coverColor" then
						config.headerKeyFrame += 1
					end
					return Main[p1]
				end
			})
			t[Main] = Entry
		end
		return Entry
	end
	
	return function(...)
		-- upvalues: RequireActualResult (copy), t (copy), proxyOf (copy)
		local RequireActualResultResult = RequireActualResult(...)
		local Entry = t[RequireActualResultResult]
		
		if Entry == nil then
			Entry = {
				main = proxyOf(RequireActualResultResult.main),
				support = proxyOf(RequireActualResultResult.support)
			}
			t[RequireActualResultResult] = Entry
		end
		return Entry
	end
end)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CreateElementFunction = TypedReactModule.createElement
BeforeEachFunction(function()
	-- upvalues: TypedReactModule (copy), config (copy), CreateElementFunction (copy)
	function TypedReactModule.createElement(AppShellRootModule, p1, ...)
		-- upvalues: TypedReactModule (upval), config (upval), CreateElementFunction (upval)
		local Text = p1 ~= nil and p1[TypedReactModule.Tag]
		
		if type(Text) == "string" and string.find(Text, "data-testid=PageScrim-", 1, true) == 1 then
			config.pageScrim += 1
		end
		return CreateElementFunction(AppShellRootModule, p1, ...)
	end
end)
AfterEachFunction(function()
	-- upvalues: TypedReactModule (copy), CreateElementFunction (copy)
	TypedReactModule.createElement = CreateElementFunction
end)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule1 = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local ShellHealthTelemetryModule = require(script.Parent.Parent.Parent.Generated.ShellHealthTelemetry)
local config1 = {
	name = "avatarOnHomeOnly",
	isDefaultOpen = true,
	shouldAutoExpandOnSupportOpen = true,
	isSupportSlotEligible = false,
	isSupportPaneAlwaysExpanded = true
}
local ActFunction = ReactTestingLibraryModule.act
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function renderEntry(p1)
	-- upvalues: TypedReactModule1 (copy)
	return TypedReactModule1.createElement("TextLabel", { Text = p1.name, Size = UDim2.fromOffset(100, 40) })
end

local function BackdropProbe(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy)
	p1.into.value = TypedFoundationHooksReactModule.useTokens().Color.Common.Backdrop
	
	return nil
end

local function setup(Vector, p1)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), List (copy), v1 (copy), ReactTestingLibraryModule (copy), TypedReactModule1 (copy), FoundationModule (copy), BackdropProbe (copy), AppShellRootModule (copy), renderEntry (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector }, nil)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat" },
		support = { "ProfilePlatform", "ExperienceDetail" },
		roles = {
			Home = { region = "content" },
			Chat = { region = "content" }
		},
		pageOptions = {
			ProfilePlatform = { withoutSupportSlot = "overlay" },
			ExperienceDetail = { withoutSupportSlot = "expanded" }
		},
		containers = { Friends = { views = { "FriendsA", "FriendsB" } } },
		pages = {
			AppLayoutsModule.page("Settings"),
			AppLayoutsModule.page("Prompt", { presentation = "overlay" })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		policy = if p1 then {
			getSplitPanePolicy = function()
				-- upvalues: p1 (copy)
				return p1
			end
		} else nil
	})
	CallbackResult.navigation = AppShellModule.navigation
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		safeArea = SignalsModule.createSignal({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	v1.install()
	local Into = { value = nil }
	
	return AppShellModule, ReactTestingLibraryModule.render(TypedReactModule1.createElement(FoundationModule.FoundationProvider, nil, {
		Probe = TypedReactModule1.createElement(BackdropProbe, { into = Into }),
		Root = TypedReactModule1.createElement(AppShellRootModule, { layout = RootLayoutModule, renderEntry = renderEntry })
	})), Into.value, RootLayoutModule, {
		host = CallbackResult,
		chromeLayout = ChromeLayoutStoreModule
	}
end

local function _(p1, p2)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p1 (copy), p2 (copy)
		p1.commands.navigate(p2)
	end)
end

local _ = function(p1)
	-- upvalues: ActFunction (copy)
	ActFunction(function()
		-- upvalues: p1 (copy)
		p1.commands.handleBackButton()
	end)
end

local _ = function(p1)
	local PageStack = p1.state.activeContext(false).pageStack
	
	return PageStack[#PageStack].key
end

local function expectScrimOver(p1, Key, Key1, p2)
	-- upvalues: ExpectFunction (copy)
	local ByTestId = p1.getByTestId(`PageScrim-{Key}`)
	local ByTestId1 = p1.getByTestId(`HeaderKey-{Key}`)
	local ByTestId2 = p1.getByTestId(`HeaderKey-{Key1}`)
	ExpectFunction(ByTestId.ClassName).toBe("TextButton")
	ExpectFunction(ByTestId.Parent).toBe(ByTestId1)
	ExpectFunction({
		active = ByTestId.Active,
		selectable = ByTestId.Selectable,
		autoButtonColor = ByTestId.AutoButtonColor,
		text = ByTestId.Text,
		color = ByTestId.BackgroundColor3,
		transparency = ByTestId.BackgroundTransparency,
		borderSize = ByTestId.BorderSizePixel,
		zIndex = ByTestId.ZIndex
	}).toEqual({
		active = true,
		selectable = false,
		autoButtonColor = false,
		text = "",
		borderSize = 0,
		zIndex = 0,
		color = p2.Color3,
		transparency = p2.Transparency
	})
	ExpectFunction(ByTestId.AbsolutePosition).toEqual(ByTestId2.AbsolutePosition)
	ExpectFunction(ByTestId.AbsoluteSize).toEqual(ByTestId2.AbsoluteSize)
	ExpectFunction(ByTestId2.ZIndex < ByTestId1.ZIndex).toBe(true)
	ExpectFunction(ByTestId2.Visible).toBe(true)
end

DescribeFunction("the scrim under an overlay page", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), ActFunction (copy), expectScrimOver (copy), config1 (copy), DescribeFunction (copy), ShellHealthTelemetryModule (copy), config (copy)
	ItFunction("draws a withoutSupportSlot = overlay route over the page below, scrimmed, when it is not in the support pane", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval), expectScrimOver (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(Vector2.new(600, 1000))
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local Key = PageStack[#PageStack].key
		ExpectFunction(SetupResult2.queryByTestId(`PageScrim-{Key}`)).toBeNil()
		local v2 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local PageStack1 = SetupResult.state.activeContext(false).pageStack
		local Key1 = PageStack1[#PageStack1].key
		expectScrimOver(SetupResult2, Key1, Key, SetupResult3)
		ExpectFunction(SetupResult2.getByTestId("Surface-ProfilePlatform").ZIndex > 0).toBe(true)
		local v3 = "Settings"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v3 (copy)
			SetupResult.commands.navigate(v3)
		end)
		ExpectFunction(SetupResult2.queryByTestId(`PageScrim-{Key1}`)).toBeNil()
		local PageStack2 = SetupResult.state.activeContext(false).pageStack
		ExpectFunction(SetupResult2.queryByTestId(`PageScrim-{PageStack2[#PageStack2].key}`)).toBeNil()
	end)
	ItFunction("covers the page's body, bleed included, while content scrolls under the device insets", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, _, SetupResult5 = setup(Vector2.new(600, 1000))
		local v2 = "Prompt"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local Key = PageStack[#PageStack].key
		local ByTestId = SetupResult2.getByTestId(`PageScrim-{Key}`)
		local ByTestId1 = SetupResult2.getByTestId(`PageBody-{Key}`)
		ActFunction(function()
			-- upvalues: SetupResult5 (copy)
			SetupResult5.chromeLayout.setContentBleed({ top = 47, bottom = 34 })
		end)
		ExpectFunction(ByTestId1.AbsoluteSize.Y).toBe(ByTestId.AbsoluteSize.Y)
		ExpectFunction(ByTestId.AbsolutePosition).toEqual(ByTestId1.AbsolutePosition)
		ExpectFunction(ByTestId.AbsoluteSize).toEqual(ByTestId1.AbsoluteSize)
	end)
	ItFunction("draws the same scrim under a presentation = overlay page", function()
		-- upvalues: setup (upval), ActFunction (upval), expectScrimOver (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(Vector2.new(600, 1000))
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local Key = PageStack[#PageStack].key
		local v2 = "Prompt"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local PageStack1 = SetupResult.state.activeContext(false).pageStack
		expectScrimOver(SetupResult2, PageStack1[#PageStack1].key, Key, SetupResult3)
	end)
	ItFunction("draws none while the route is in the support pane", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(Vector2.new(1500, 1000))
		local v2 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local Key = PageStack[#PageStack].key
		ExpectFunction(SetupResult.panes(false).support).toEqual({ Key })
		ExpectFunction(SetupResult2.queryByTestId(`PageScrim-{Key}`)).toBeNil()
	end)
	ItFunction("takes input, pointer and focus, from the drawn page below an overlay page until the overlay goes", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval)
		local SetupResult, SetupResult2 = setup(Vector2.new(600, 1000))
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local ByTestId = SetupResult2.getByTestId(`HeaderKey-{PageStack[#PageStack].key}`)
		ExpectFunction(ByTestId.Interactable).toBe(true)
		local v2 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local PageStack1 = SetupResult.state.activeContext(false).pageStack
		local ByTestId1 = SetupResult2.getByTestId(`HeaderKey-{PageStack1[#PageStack1].key}`)
		ExpectFunction({
			ByTestId.Visible,
			ByTestId.Interactable,
			ByTestId1.Interactable
		}).toEqual({ true, false, true })
		local v3 = "Prompt"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v3 (copy)
			SetupResult.commands.navigate(v3)
		end)
		local PageStack2 = SetupResult.state.activeContext(false).pageStack
		ExpectFunction({
			ByTestId.Interactable,
			ByTestId1.Visible,
			ByTestId1.Interactable,
			SetupResult2.getByTestId(`HeaderKey-{PageStack2[#PageStack2].key}`).Interactable
		}).toEqual({ false, true, false, true })
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.handleBackButton()
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.handleBackButton()
		end)
		ExpectFunction({ ByTestId.Visible, ByTestId.Interactable }).toEqual({ true, true })
	end)
	ItFunction("draws a withoutSupportSlot = overlay route over both panes, the expanded support pane too, both blocked, and keeps the split", function()
		-- upvalues: setup (upval), config1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(Vector2.new(1500, 1000), config1)
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local ByTestId = SetupResult2.getByTestId(`HeaderKey-{PageStack[#PageStack].key}`)
		local v2 = "ExperienceDetail"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local PageStack1 = SetupResult.state.activeContext(false).pageStack
		local Key = PageStack1[#PageStack1].key
		local ByTestId1 = SetupResult2.getByTestId(`HeaderKey-{Key}`)
		ExpectFunction(SetupResult.panes(false).support).toEqual({ Key })
		local v3 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v3 (copy)
			SetupResult.commands.navigate(v3)
		end)
		local PageStack2 = SetupResult.state.activeContext(false).pageStack
		local Key1 = PageStack2[#PageStack2].key
		local ByTestId2 = SetupResult2.getByTestId(`HeaderKey-{Key1}`)
		local SupportPaneByTestId = SetupResult2.getByTestId("SupportPane")
		local ContentPaneByTestId = SetupResult2.getByTestId("ContentPane")
		local ByTestId3 = SetupResult2.getByTestId(`PageScrim-{Key1}`)
		ExpectFunction({
			SetupResult.panes(false).support,
			SetupResult.panes(false).overSplit
		}).toEqual({ { Key }, { Key1 } })
		ExpectFunction({
			profile = ByTestId2.Interactable,
			detail = ByTestId1.Interactable,
			detailVisible = ByTestId1.Visible,
			home = ByTestId.Interactable,
			supportPane = SupportPaneByTestId.Interactable,
			aboveDetail = ByTestId1.ZIndex < ByTestId2.ZIndex,
			aboveControls = SupportPaneByTestId.ZIndex < ByTestId2.ZIndex,
			transparency = ByTestId3.BackgroundTransparency
		}).toEqual({
			profile = true,
			detail = false,
			detailVisible = true,
			home = false,
			supportPane = false,
			aboveDetail = true,
			aboveControls = true,
			transparency = SetupResult3.Transparency
		})
		local Smallest = math.min(ContentPaneByTestId.AbsolutePosition.X, SupportPaneByTestId.AbsolutePosition.X)
		local Smallest1 = math.min(ContentPaneByTestId.AbsolutePosition.Y, SupportPaneByTestId.AbsolutePosition.Y)
		ExpectFunction({ ByTestId3.AbsolutePosition, ByTestId3.AbsoluteSize }).toEqual({
			Vector2.new(Smallest, Smallest1),
			Vector2.new(math.max(ContentPaneByTestId.AbsolutePosition.X + ContentPaneByTestId.AbsoluteSize.X, SupportPaneByTestId.AbsolutePosition.X + SupportPaneByTestId.AbsoluteSize.X) - Smallest, math.max(ContentPaneByTestId.AbsolutePosition.Y + ContentPaneByTestId.AbsoluteSize.Y, SupportPaneByTestId.AbsolutePosition.Y + SupportPaneByTestId.AbsoluteSize.Y) - Smallest1)
		})
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.handleBackButton()
		end)
		ExpectFunction({
			support = SetupResult.panes(false).support,
			detail = ByTestId1.Interactable,
			detailVisible = ByTestId1.Visible,
			supportPane = SupportPaneByTestId.Interactable
		}).toEqual({
			detail = true,
			detailVisible = true,
			supportPane = true,
			support = { Key }
		})
	end)
	ItFunction("lays an overlay over both panes out at both panes' width and leaves the covered support page inactive until it goes", function()
		-- upvalues: setup (upval), config1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup(Vector2.new(1500, 1000), config1)
		local v2 = "ExperienceDetail"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local IsEntryActive = SetupResult.isEntryActive(PageStack[#PageStack].key)
		ExpectFunction(IsEntryActive(false)).toBe(true)
		local v3 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v3 (copy)
			SetupResult.commands.navigate(v3)
		end)
		local PageStack1 = SetupResult.state.activeContext(false).pageStack
		local PageStackEntry = PageStack1[#PageStack1]
		ExpectFunction({
			width = SetupResult4.entryWidthOf(PageStackEntry)(false),
			support = SetupResult.active(false).regions.support,
			detail = IsEntryActive(false),
			profile = SetupResult.isEntryActive(PageStackEntry.key)(false)
		}).toEqual({
			support = nil,
			detail = false,
			profile = true,
			width = SetupResult2.getByTestId(`PageScrim-{PageStackEntry.key}`).AbsoluteSize.X
		})
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.handleBackButton()
		end)
		ExpectFunction(IsEntryActive(false)).toBe(true)
	end)
	ItFunction("keeps a suspended overlay over both panes on their rect while another tab is shown", function()
		-- upvalues: setup (upval), config1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup(Vector2.new(1500, 1000), config1)
		local v2 = "ExperienceDetail"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local v3 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v3 (copy)
			SetupResult.commands.navigate(v3)
		end)
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local PageStackEntry = PageStack[#PageStack]
		local ByTestId = SetupResult2.getByTestId(`HeaderKey-{PageStackEntry.key}`)
		local EntryWidthOfResult = SetupResult4.entryWidthOf(PageStackEntry)
		
		local function _()
			-- upvalues: ByTestId (copy), EntryWidthOfResult (copy)
			return {
				ByTestId.AbsolutePosition,
				ByTestId.AbsoluteSize,
				EntryWidthOfResult(false)
			}
		end
		
		local Place = {
			ByTestId.AbsolutePosition,
			ByTestId.AbsoluteSize,
			EntryWidthOfResult(false)
		}
		local v4 = "Chat"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v4 (copy)
			SetupResult.commands.navigate(v4)
		end)
		local v5 = "ExperienceDetail"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v5 (copy)
			SetupResult.commands.navigate(v5)
		end)
		ExpectFunction(SetupResult.panes(false).mode).toBe("split")
		ExpectFunction({
			ByTestId.AbsolutePosition,
			ByTestId.AbsoluteSize,
			EntryWidthOfResult(false)
		}).toEqual(Place)
		local v6 = "Home"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v6 (copy)
			SetupResult.commands.navigate(v6)
		end)
		local PageStack1 = SetupResult.state.activeContext(false).pageStack
		ExpectFunction({
			top = PageStack1[#PageStack1].key,
			place = {
				ByTestId.AbsolutePosition,
				ByTestId.AbsoluteSize,
				EntryWidthOfResult(false)
			}
		}).toEqual({ top = PageStackEntry.key, place = Place })
	end)
	ItFunction("leaves another tab's support pane controls interactable while a suspended overlay is over both panes", function()
		-- upvalues: setup (upval), config1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(Vector2.new(1500, 1000), config1)
		local v2 = "ExperienceDetail"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local v3 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v3 (copy)
			SetupResult.commands.navigate(v3)
		end)
		ExpectFunction(SetupResult2.getByTestId("SupportPane").Interactable).toBe(false)
		local v4 = "Chat"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v4 (copy)
			SetupResult.commands.navigate(v4)
		end)
		local v5 = "ExperienceDetail"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v5 (copy)
			SetupResult.commands.navigate(v5)
		end)
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local Key = PageStack[#PageStack].key
		ExpectFunction({
			support = SetupResult.panes(false).support,
			supportPane = SetupResult2.getByTestId("SupportPane").Interactable,
			detail = SetupResult2.getByTestId(`HeaderKey-{Key}`).Interactable
		}).toEqual({ supportPane = true, detail = true, support = { Key } })
		local v6 = "Home"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v6 (copy)
			SetupResult.commands.navigate(v6)
		end)
		ExpectFunction(SetupResult2.getByTestId("SupportPane").Interactable).toBe(false)
	end)
	ItFunction("draws a support route pushed above an overlay with no split below it as a page over the overlay", function()
		-- upvalues: setup (upval), config1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(Vector2.new(1500, 1000), config1)
		local v2 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local Key = PageStack[#PageStack].key
		local v3 = "ExperienceDetail"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v3 (copy)
			SetupResult.commands.navigate(v3)
		end)
		local PageStack1 = SetupResult.state.activeContext(false).pageStack
		local Key1 = PageStack1[#PageStack1].key
		local PanesResult = SetupResult.panes(false)
		local ByTestId = SetupResult2.getByTestId(`HeaderKey-{Key1}`)
		ExpectFunction({
			mode = PanesResult.mode,
			support = PanesResult.support,
			overSplit = PanesResult.overSplit,
			detailInteractable = ByTestId.Interactable,
			aboveProfile = SetupResult2.getByTestId(`HeaderKey-{Key}`).ZIndex < ByTestId.ZIndex
		}).toEqual({
			mode = "single",
			detailInteractable = true,
			aboveProfile = true,
			support = {},
			overSplit = {}
		})
	end)
	ItFunction("draws a container over both panes on the rect its selected subtab is laid out at, after another subtab", function()
		-- upvalues: setup (upval), config1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup(Vector2.new(1500, 1000), config1)
		local v2 = "ExperienceDetail"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local v3 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v3 (copy)
			SetupResult.commands.navigate(v3)
		end)
		local v4 = "Friends"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v4 (copy)
			SetupResult.commands.navigate(v4)
		end)
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local PageStackEntry = PageStack[#PageStack]
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.pressSubtab("FriendsB")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.pressSubtab("FriendsA")
		end)
		local Selected = SetupResult.state.activeContext(false).subtabStates[PageStackEntry.key].selected
		local ByTestId = SetupResult2.getByTestId(`HeaderKey-{PageStackEntry.key}`)
		ExpectFunction({
			selected = Selected.name,
			overSplit = table.find(SetupResult.panes(false).overSplit, Selected.key) ~= nil,
			frameWidth = ByTestId.AbsoluteSize.X,
			aboveSupport = SetupResult2.getByTestId("SupportPane").ZIndex < ByTestId.ZIndex,
			interactable = ByTestId.Interactable
		}).toEqual({
			selected = "FriendsA",
			overSplit = true,
			aboveSupport = true,
			interactable = true,
			frameWidth = SetupResult4.entryWidthOf(Selected)(false)
		})
	end)
	DescribeFunction("LuaAppLayout_CoveredRelayout for a covered overlay over both panes", function()
		-- upvalues: ShellHealthTelemetryModule (upval), ItFunction (upval), setup (upval), config1 (upval), ActFunction (upval), ExpectFunction (upval)
		local function coveredRoutes(Host)
			-- upvalues: ShellHealthTelemetryModule (upval)
			local List = {}
			
			for _, value in Host.recorded.telemetry do
				if value.config.eventName == ShellHealthTelemetryModule.eventNames.LuaAppLayout_CoveredRelayout then
					local Route = value.data.customFields.route
					
					if not table.find(List, Route) then
						table.insert(List, Route)
					end
				end
			end
			table.sort(List)
			
			return List
		end
		
		ItFunction("does not count it when another tab's split changes the content width only", function()
			-- upvalues: setup (upval), config1 (upval), ActFunction (upval), ExpectFunction (upval), coveredRoutes (copy)
			local SetupResult, _, _, _, SetupResult5 = setup(Vector2.new(1500, 1000), config1)
			local v2 = "ExperienceDetail"
			ActFunction(function()
				-- upvalues: SetupResult (copy), v2 (copy)
				SetupResult.commands.navigate(v2)
			end)
			local v3 = "ProfilePlatform"
			ActFunction(function()
				-- upvalues: SetupResult (copy), v3 (copy)
				SetupResult.commands.navigate(v3)
			end)
			local v4 = "Chat"
			ActFunction(function()
				-- upvalues: SetupResult (copy), v4 (copy)
				SetupResult.commands.navigate(v4)
			end)
			table.clear(SetupResult5.host.recorded.telemetry)
			local v5 = "ExperienceDetail"
			ActFunction(function()
				-- upvalues: SetupResult (copy), v5 (copy)
				SetupResult.commands.navigate(v5)
			end)
			ExpectFunction((coveredRoutes(SetupResult5.host))).toEqual({ "ExperienceDetail", "Home" })
		end)
		ItFunction("counts it when both panes' rect changes with no resize", function()
			-- upvalues: setup (upval), config1 (upval), ActFunction (upval), ExpectFunction (upval), coveredRoutes (copy)
			local SetupResult, _, _, _, SetupResult5 = setup(Vector2.new(1500, 1000), config1)
			local v2 = "ExperienceDetail"
			ActFunction(function()
				-- upvalues: SetupResult (copy), v2 (copy)
				SetupResult.commands.navigate(v2)
			end)
			local v3 = "ProfilePlatform"
			ActFunction(function()
				-- upvalues: SetupResult (copy), v3 (copy)
				SetupResult.commands.navigate(v3)
			end)
			local v4 = "Chat"
			ActFunction(function()
				-- upvalues: SetupResult (copy), v4 (copy)
				SetupResult.commands.navigate(v4)
			end)
			table.clear(SetupResult5.host.recorded.telemetry)
			ActFunction(function()
				-- upvalues: SetupResult5 (copy)
				SetupResult5.chromeLayout.setLeftInset(80)
			end)
			ExpectFunction((coveredRoutes(SetupResult5.host))).toEqual({ "Home", "ProfilePlatform" })
		end)
	end)
	ItFunction("renders no covered frame when a page covers an overlay or a pop returns to it", function()
		-- upvalues: setup (upval), config (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(Vector2.new(600, 1000))
		
		local function take()
			-- upvalues: config (upval)
			local NewSplitPaneLayout = config.splitPaneLayout + config.headerKeyFrame + config.pageScrim
			
			for _, value in config.entryFrame do
				NewSplitPaneLayout += value
			end
			local config1 = {
				total = NewSplitPaneLayout,
				splitPaneLayout = config.splitPaneLayout,
				headerKeyFrame = config.headerKeyFrame,
				pageScrim = config.pageScrim,
				home = config.entryFrame.Home or 0,
				profile = config.entryFrame.ProfilePlatform or 0
			}
			config.splitPaneLayout = 0
			config.headerKeyFrame = 0
			config.pageScrim = 0
			table.clear(config.entryFrame)
			
			return config1
		end
		
		take()
		local v2 = "ProfilePlatform"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v2 (copy)
			SetupResult.commands.navigate(v2)
		end)
		local TakeResult = take()
		local PageStack = SetupResult.state.activeContext(false).pageStack
		local ByTestId = SetupResult2.getByTestId(`PageScrim-{PageStack[#PageStack].key}`)
		local v3 = "Prompt"
		ActFunction(function()
			-- upvalues: SetupResult (copy), v3 (copy)
			SetupResult.commands.navigate(v3)
		end)
		local TakeResult1 = take()
		local Visible = ByTestId.Visible
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.handleBackButton()
		end)
		local TakeResult2 = take()
		local PageStack1 = SetupResult.state.activeContext(false).pageStack
		local ByTestId1 = SetupResult2.getByTestId(`PageScrim-{PageStack1[#PageStack1].key}`)
		local Visible1 = ByTestId1.Visible
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.handleBackButton()
		end)
		local TakeResult3 = take()
		ExpectFunction({
			push = TakeResult,
			cover = TakeResult1,
			uncover = TakeResult2,
			pop = TakeResult3,
			coveredVisible = Visible,
			sameScrim = ByTestId1 == ByTestId,
			returnedVisible = Visible1
		}).toEqual({
			coveredVisible = false,
			sameScrim = true,
			returnedVisible = true,
			push = {
				total = 5,
				splitPaneLayout = 2,
				headerKeyFrame = 1,
				pageScrim = 1,
				home = 0,
				profile = 1
			},
			cover = {
				total = 5,
				splitPaneLayout = 2,
				headerKeyFrame = 1,
				pageScrim = 1,
				home = 0,
				profile = 0
			},
			uncover = {
				total = 2,
				splitPaneLayout = 2,
				headerKeyFrame = 0,
				pageScrim = 0,
				home = 0,
				profile = 0
			},
			pop = {
				total = 2,
				splitPaneLayout = 2,
				headerKeyFrame = 0,
				pageScrim = 0,
				home = 0,
				profile = 0
			}
		})
		ExpectFunction({
			push = TakeResult.total <= 10,
			cover = TakeResult1.total <= 14,
			uncover = TakeResult2.total <= 12,
			pop = TakeResult3.total <= 8
		}).toEqual({ push = true, cover = true, uncover = true, pop = true })
	end)
end)