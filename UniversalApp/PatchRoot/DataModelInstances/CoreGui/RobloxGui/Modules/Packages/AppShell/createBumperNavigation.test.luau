local Parent = script:FindFirstAncestor("AppShell").Parent
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local NavigationTelemetryModule = require(script.Parent.Generated.NavigationTelemetry)
local CreateBumperNavigationModule = require(script.Parent.createBumperNavigation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)

local function lastButtonClick(Host)
	-- upvalues: ExpectFunction (copy), NavigationTelemetryModule (copy)
	local TelemetryEntry = Host.recorded.telemetry[#Host.recorded.telemetry]
	ExpectFunction(TelemetryEntry.method).toBe("LogEvent")
	ExpectFunction(TelemetryEntry.config.eventName).toBe(NavigationTelemetryModule.eventNames.buttonClick)
	ExpectFunction(TelemetryEntry.config.backends).toEqual({ "EventIngest" })
	ExpectFunction(TelemetryEntry.config.throttlingPercentage).toBe(10000)
	local Copy = table.clone(TelemetryEntry.data)
	Copy.legacyOverrideTargetForEventIngest = nil
	
	return Copy
end

local function setup(SidePanel)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), SignalsModule (copy), CreateVisibleTabsModule (copy), CreateBumperNavigationModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil)
	local Hooks = {}
	
	local function onActivated(p1)
		-- upvalues: Hooks (copy)
		table.insert(Hooks, `{p1.entry.name}:{p1.cause}`)
	end
	
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat", "Avatar" },
		pageOptions = {
			Home = { onActivated = onActivated },
			Chat = { onActivated = onActivated },
			Avatar = { onActivated = onActivated }
		},
		pages = { AppLayoutsModule.page("Settings") }
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local VisibleTabsModule = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(p1, p2)
		-- upvalues: Signal (copy)
		return p1.route ~= "Avatar" or Signal(p2)
	end)
	local Signal1, Signal2_1 = SignalsModule.createSignal(true)
	local Signal3, Signal2_2 = SignalsModule.createSignal(true)
	local Focus, Focus2 = SignalsModule.createSignal("Focus")
	local Signal4, Signal2_3 = SignalsModule.createSignal(false)
	local Signal5, Signal2_4 = SignalsModule.createSignal(false)
	
	return {
		shell = AppShellModule,
		host = CallbackResult,
		hooks = Hooks,
		bumpers = CreateBumperNavigationModule({
			shell = AppShellModule,
			visibleTabs = VisibleTabsModule,
			navBarVisible = Signal1,
			navBarIsRail = Signal3,
			inputMode = Focus,
			textBoxFocused = Signal4,
			usesSpatialLayout = Signal5,
			sidePanel = SidePanel
		}),
		setAvatarVisible = Signal2,
		setNavBarVisible = Signal2_1,
		setNavBarIsRail = Signal2_2,
		setInputMode = Focus2,
		setTextBoxFocused = Signal2_3,
		setUsesSpatialLayout = Signal2_4
	}
end

local function names(Shell)
	local List = {}
	
	for _, value in Shell.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("createBumperNavigation", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy), lastButtonClick (copy)
	ItFunction("moves to the neighbouring visible tab, wrapping at both ends", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.bumpers.target("previous")).toBe("Avatar")
		SetupResult.setAvatarVisible(false)
		ExpectFunction(SetupResult.bumpers.target("previous")).toBe("Chat")
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(true)
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Chat" })
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(true)
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Home" })
		ExpectFunction(SetupResult.hooks).toEqual({ "Home:initial", "Chat:navigate", "Home:navigate" })
		SetupResult.shell.destroy()
	end)
	ItFunction("is off while the session is spatial", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.setUsesSpatialLayout(true)
		ExpectFunction(SetupResult.bumpers.isEnabled(false)).toBe(false)
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(false)
		SetupResult.setUsesSpatialLayout(false)
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(true)
		SetupResult.shell.destroy()
	end)
	ItFunction("starts from the active Screen and pops the pages above it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("Settings")
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(true)
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Chat" })
		SetupResult.shell.destroy()
	end)
	ItFunction("logs lua-apps' buttonClick with the target and the tab it left", function()
		-- upvalues: setup (upval), ExpectFunction (upval), lastButtonClick (upval)
		local SetupResult = setup()
		SetupResult.bumpers.press("previous")
		ExpectFunction((lastButtonClick(SetupResult.host))).toEqual({
			eventContext = "GamepadBumperNavBindingTabBackward",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = { btn = "Avatar", cstm = "Home" }
		})
		SetupResult.shell.destroy()
	end)
	ItFunction("does nothing while a text box is focused, and works again after", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.setTextBoxFocused(true)
		ExpectFunction(SetupResult.bumpers.isEnabled(false)).toBe(false)
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(false)
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Home" })
		SetupResult.setTextBoxFocused(false)
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(true)
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Chat" })
		SetupResult.shell.destroy()
	end)
	ItFunction("does nothing unless the nav bar shows as a rail under focus input", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.bumpers.isEnabled(false)).toBe(true)
		SetupResult.setInputMode("Cursor")
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(false)
		SetupResult.setInputMode("Focus")
		SetupResult.setNavBarIsRail(false)
		ExpectFunction(SetupResult.bumpers.isEnabled(false)).toBe(false)
		SetupResult.setNavBarIsRail(true)
		SetupResult.setNavBarVisible(false)
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(false)
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Home" })
		SetupResult.shell.destroy()
	end)
	ItFunction("with the active tab hidden (nothing selected) the bumpers stay enabled and do nothing", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.bumpers.press("next")
		SetupResult.bumpers.press("next")
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Avatar" })
		SetupResult.setAvatarVisible(false)
		local CountTelemetry = #SetupResult.host.recorded.telemetry
		ExpectFunction(SetupResult.bumpers.isEnabled(false)).toBe(true)
		ExpectFunction(SetupResult.bumpers.target("next")).toBe(nil)
		ExpectFunction(SetupResult.bumpers.target("previous")).toBe(nil)
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(false)
		ExpectFunction(SetupResult.bumpers.press("previous")).toBe(false)
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Avatar" })
		ExpectFunction(#SetupResult.host.recorded.telemetry).toBe(CountTelemetry)
		SetupResult.shell.destroy()
	end)
	ItFunction("with the flyout enabled: Next onto the first tab also opens it; Previous onto the last opens it instead of navigating", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), lastButtonClick (upval)
		local Count = 0
		local Flag = true
		local SetupResult = setup({
			buttonName = "Flyout",
			isEnabled = function()
				-- upvalues: Flag (ref)
				return Flag
			end,
			open = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		SetupResult.bumpers.press("next")
		SetupResult.bumpers.press("next")
		ExpectFunction(Count).toBe(0)
		SetupResult.bumpers.press("next")
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Home" })
		ExpectFunction(Count).toBe(1)
		ExpectFunction((lastButtonClick(SetupResult.host))).toEqual({
			eventContext = "GamepadBumperNavBindingTabForward",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = { btn = "Home", cstm = "Avatar" }
		})
		ExpectFunction(SetupResult.bumpers.press("previous")).toBe(true)
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Home" })
		ExpectFunction(Count).toBe(2)
		ExpectFunction((lastButtonClick(SetupResult.host))).toEqual({
			eventContext = "GamepadBumperNavBindingTabBackward",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = { btn = "Flyout", cstm = "Home" }
		})
		Flag = false
		SetupResult.bumpers.press("previous")
		ExpectFunction((names(SetupResult.shell))).toEqual({ "Avatar" })
		ExpectFunction(Count).toBe(2)
		SetupResult.shell.destroy()
	end)
	ItFunction("has no target in a contextual Screen Context", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.shell.commands.resetTo("Settings")
		ExpectFunction(SetupResult.bumpers.target("next")).toBeNil()
		ExpectFunction(SetupResult.bumpers.press("next")).toBe(false)
		SetupResult.shell.destroy()
	end)
end)