local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest

local function v3(_) end

Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy), v3 (ref)
	local SignalsModule = require(Parent.Signals)
	
	return function(_)
		-- upvalues: SignalsModule (copy), v3 (upval)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		v3 = Signal2
		
		return Signal, function() end
	end
end)
local v1 = nil
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local ShellHealthTelemetryModule = require(script.Parent.Generated.ShellHealthTelemetry)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function build(p1)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), CreateFakeInputStoreModule (copy), v1 (ref), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CreateRootLayoutModule (copy), List (copy), ShellHealthTelemetryModule (copy), v3 (ref)
	local CallbackResult, CallbackResult2 = Callback({
		viewport = if p1 and p1.viewport then p1.viewport else Vector2.new(1500, 720),
		userInputService = {
			StatusBarSize = Vector2.new(0, 0),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	}, { createTransientRequests = CreateTransientRequestsModule })
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Cursor")
	v1 = FakeInputStoreModule
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		support = { "GameDetails" },
		roles = {
			Home = { region = "content" },
			Settings = { region = "content" }
		},
		pages = {
			AppLayoutsModule.page("Settings"),
			AppLayoutsModule.page("GameDetails", { parent = "Home" }),
			AppLayoutsModule.page("Charts"),
			AppLayoutsModule.page("SortDetail"),
			AppLayoutsModule.page("Detail")
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = p1 ~= nil and p1.windows == true
	})
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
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
		chromeLayout = ChromeLayoutStoreModule,
		safeArea = Signal,
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	
	return {
		host = CallbackResult,
		display = CallbackResult2,
		shell = AppShellModule,
		chromeLayout = ChromeLayoutStoreModule,
		setSafeArea = Signal2,
		setStatusBarHeight = function(p2)
			-- upvalues: v3 (upval)
			v3(p2)
		end,
		routes = function()
			-- upvalues: CallbackResult (copy), ShellHealthTelemetryModule (upval)
			local List = {}
			
			for _, value in CallbackResult.recorded.telemetry do
				if value.config.eventName == ShellHealthTelemetryModule.eventNames.LuaAppLayout_CoveredRelayout then
					table.insert(List, value.data.customFields.route)
				end
			end
			table.sort(List)
			
			return List
		end
	}
end

DescribeFunction("LuaAppLayout_CoveredRelayout", function()
	-- upvalues: ItFunction (copy), build (copy), ExpectFunction (copy), SignalsExperimentalModule (copy)
	ItFunction("counts a covered page's width change without a resize by route, never the page on screen's", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult = build()
		BuildResult.shell.commands.navigate("Settings")
		BuildResult.shell.commands.navigate("GameDetails")
		table.clear(BuildResult.host.recorded.telemetry)
		BuildResult.shell.layoutMode.toggleSupportPaneMode("collapsed")
		ExpectFunction(BuildResult.routes()).toEqual({ "Home" })
	end)
	ItFunction("does not count a covered page whose width changes with a resize", function()
		-- upvalues: build (upval), ExpectFunction (upval), SignalsExperimentalModule (upval)
		local BuildResult = build()
		BuildResult.shell.commands.navigate("Settings")
		BuildResult.shell.commands.navigate("GameDetails")
		table.clear(BuildResult.host.recorded.telemetry)
		BuildResult.display.setViewportSize(Vector2.new(1400, 720))
		ExpectFunction(BuildResult.routes()).toEqual({})
		SignalsExperimentalModule.batch(function()
			-- upvalues: BuildResult (copy)
			BuildResult.chromeLayout.setInsetsSourcePlacement("rail")
			BuildResult.chromeLayout.setLeftInset(80)
		end)
		ExpectFunction(BuildResult.routes()).toEqual({})
	end)
	ItFunction("does not count a covered page whose width follows an orientation change in a later flush than the viewport", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult = build()
		BuildResult.shell.commands.navigate("Settings")
		BuildResult.shell.commands.navigate("GameDetails")
		BuildResult.display.setViewportSize(Vector2.new(1400, 720))
		table.clear(BuildResult.host.recorded.telemetry)
		BuildResult.display.setViewportSize(Vector2.new(1400, 720), Enum.ScreenOrientation.Portrait)
		ExpectFunction(BuildResult.routes()).toEqual({})
	end)
	ItFunction("counts a left inset change that navigation alone caused, with the viewport and placement unchanged", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult = build()
		BuildResult.shell.commands.navigate("Settings")
		BuildResult.shell.commands.navigate("GameDetails")
		table.clear(BuildResult.host.recorded.telemetry)
		BuildResult.chromeLayout.setLeftInset(80)
		ExpectFunction(BuildResult.routes()).toEqual({ "Home" })
	end)
	ItFunction("does not count a window page whose width follows the safe area after a resize", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult = build({ windows = true, viewport = Vector2.new(800, 1000) })
		BuildResult.shell.commands.navigate("Charts")
		BuildResult.shell.commands.navigate("SortDetail")
		BuildResult.display.setViewportSize(Vector2.new(790, 1000))
		table.clear(BuildResult.host.recorded.telemetry)
		BuildResult.setSafeArea({
			left = 20,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		})
		ExpectFunction(BuildResult.routes()).toEqual({})
	end)
	ItFunction("does not count a window page whose width follows the status bar after a resize", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult = build({ windows = true, viewport = Vector2.new(1280, 800) })
		BuildResult.shell.commands.navigate("Charts")
		BuildResult.shell.commands.navigate("SortDetail")
		BuildResult.display.setViewportSize(Vector2.new(1281, 800))
		table.clear(BuildResult.host.recorded.telemetry)
		BuildResult.setStatusBarHeight(58)
		ExpectFunction(BuildResult.routes()).toEqual({})
	end)
	ItFunction("does not count a text size or platform scale change that lands with the shell's own width change", function()
		-- upvalues: build (upval), SignalsExperimentalModule (upval), ExpectFunction (upval)
		local BuildResult = build()
		BuildResult.shell.commands.navigate("Settings")
		BuildResult.shell.commands.navigate("GameDetails")
		table.clear(BuildResult.host.recorded.telemetry)
		SignalsExperimentalModule.batch(function()
			-- upvalues: BuildResult (copy)
			BuildResult.shell.layoutMode.toggleSupportPaneMode("collapsed")
			BuildResult.display.setTextSizeOffset(4)
		end)
		ExpectFunction(BuildResult.routes()).toEqual({})
		local PlatformScale = BuildResult.display.getPlatformScale(false)
		SignalsExperimentalModule.batch(function()
			-- upvalues: BuildResult (copy)
			BuildResult.shell.layoutMode.toggleSupportPaneMode("collapsed")
			BuildResult.display.setTokenScale(1.5)
		end)
		local IsNotPlatformScaleMatch = BuildResult.display.getPlatformScale(false) ~= PlatformScale
		ExpectFunction(BuildResult.routes()).toEqual(if IsNotPlatformScaleMatch then {} else { "Home" })
	end)
	ItFunction("counts only the page covered outside a window, not one that keeps the window's width", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult = build({ windows = true })
		BuildResult.shell.commands.openDeepLink({ route = "GameDetails" })
		BuildResult.shell.commands.navigate("Charts")
		BuildResult.shell.commands.navigate("SortDetail")
		table.clear(BuildResult.host.recorded.telemetry)
		BuildResult.shell.layoutMode.toggleSupportPaneMode("collapsed")
		ExpectFunction(BuildResult.routes()).toEqual({ "GameDetails", "Home" })
	end)
	ItFunction("sends once per change, not when the effect that decides it re-runs with the same width", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult = build()
		BuildResult.shell.commands.navigate("Settings")
		BuildResult.shell.commands.navigate("GameDetails")
		table.clear(BuildResult.host.recorded.telemetry)
		BuildResult.shell.layoutMode.toggleSupportPaneMode("collapsed")
		ExpectFunction(#BuildResult.routes()).toBe(1)
		BuildResult.shell.commands.navigate("Detail")
		ExpectFunction(#BuildResult.routes()).toBe(1)
		BuildResult.chromeLayout.setLeftInset(80)
		ExpectFunction(#BuildResult.routes() > 1).toBe(true)
	end)
end)