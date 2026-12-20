local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Tbl = {}
Jest.mock(script.Parent.SplitPaneAnalytics, function()
	-- upvalues: Jest (copy), Tbl (copy)
	local RequireActualResult = Jest.requireActual(script.Parent.SplitPaneAnalytics)
	local Copy = table.clone(RequireActualResult)
	
	for i in RequireActualResult do
		if string.sub(i, 1, 4) == "send" then
			Copy[i] = function(p1)
				-- upvalues: Tbl (upval), i (copy)
				table.insert(Tbl, { i, p1 })
			end
		end
	end
	return Copy
end)
AfterEachFunction(function()
	-- upvalues: Tbl (copy)
	table.clear(Tbl)
end)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local ShellTestStructureModuleResult = ShellTestStructureModule({
	defaultSupport = "Avatar",
	bar = { "Home" },
	support = { "GameDetails" },
	roles = { Home = { region = "content" } }
})

local function setup(Enabled, Enabled1)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagEnableSplitPaneTelemetry = Enabled ~= false
	local CallbackResult, CallbackResult2 = Callback({
		viewport = Vector2.new(1500, 720),
		orientation = if Enabled1 == false then nil else Enabled1 or Enum.ScreenOrientation.LandscapeLeft
	}, { flags = DefaultHostFlagsModuleResult })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	
	return AppShellModule, CallbackResult, CallbackResult2
end

local function viewport(p1)
	return {
		viewport_width = math.round((p1.getDesignSpaceViewportWidth(false))),
		viewport_height = math.round(p1.getViewportSize(false).Y / p1.getPlatformScale(false))
	}
end

DescribeFunction("launch", function()
	-- upvalues: ItFunction (copy), setup (copy), viewport (copy), ExpectFunction (copy), Tbl (copy)
	ItFunction("sends appLaunchViewport, splitPaneViewChange Launch, then SplitPane_StateChanged launch", function()
		-- upvalues: setup (upval), viewport (upval), ExpectFunction (upval), Tbl (upval)
		local SetupResult, _, SetupResult3 = setup()
		local ViewportResult = viewport(SetupResult3)
		ExpectFunction(Tbl).toEqual({
			{
				"sendAppLaunchViewport",
				{
					is_landscape = true,
					viewport_width = ViewportResult.viewport_width,
					viewport_height = ViewportResult.viewport_height
				}
			},
			{
				"sendSplitPaneViewChange",
				{
					view = 1,
					action = 1,
					viewport_width = ViewportResult.viewport_width,
					viewport_height = ViewportResult.viewport_height
				}
			},
			{
				"sendSplitPane_StateChanged",
				{ to_state = "normal", cause = "launch" }
			}
		})
		SetupResult.destroy()
	end)
	ItFunction("waits for the PlayerGui to report an orientation", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Tbl (upval)
		local SetupResult, _, SetupResult3 = setup(true, false)
		ExpectFunction(Tbl).toEqual({})
		SetupResult3.setViewportSize(Vector2.new(1500, 720), Enum.ScreenOrientation.LandscapeRight)
		ExpectFunction(#Tbl).toBe(3)
		SetupResult.destroy()
	end)
	ItFunction("sends is_landscape from the orientation, not the viewport shape", function()
		-- upvalues: setup (upval), viewport (upval), ExpectFunction (upval), Tbl (upval)
		local SetupResult, _, SetupResult3 = setup(true, Enum.ScreenOrientation.Portrait)
		local ViewportResult = viewport(SetupResult3)
		ExpectFunction(Tbl[1]).toEqual({
			"sendAppLaunchViewport",
			{
				is_landscape = false,
				viewport_width = ViewportResult.viewport_width,
				viewport_height = ViewportResult.viewport_height
			}
		})
		SetupResult.destroy()
	end)
	ItFunction("waits for a signed-in user, and starts again for a new user", function()
		-- upvalues: setup (upval), Tbl (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		table.clear(Tbl)
		SetupResult2.set.userId(nil)
		ExpectFunction(Tbl).toEqual({})
		SetupResult2.set.userId(2)
		ExpectFunction(#Tbl).toBe(3)
		SetupResult.destroy()
	end)
	ItFunction("sends nothing with FFlagEnableSplitPaneTelemetry off", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Tbl (upval)
		local SetupResult = setup(false)
		SetupResult.layoutMode.toggleSupportPaneMode("collapsed")
		SetupResult.splitPaneTelemetry.logPaneControlPressed("close")
		SetupResult.splitPaneTelemetry.logSupportRouteOpened()
		ExpectFunction(Tbl).toEqual({})
		SetupResult.destroy()
	end)
end)
DescribeFunction("changes", function()
	-- upvalues: ItFunction (copy), setup (copy), Tbl (copy), viewport (copy), ExpectFunction (copy)
	ItFunction("logs a toggle that hides the pane, and nothing for one that changes neither", function()
		-- upvalues: setup (upval), Tbl (upval), viewport (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		table.clear(Tbl)
		SetupResult.layoutMode.toggleSupportPaneMode("collapsed")
		local ViewportResult = viewport(SetupResult3)
		ExpectFunction(Tbl).toEqual({
			{
				"sendSplitPane_StateChanged",
				{ to_state = "collapsed", cause = "toggle" }
			},
			{
				"sendSplitPaneViewChange",
				{
					view = 2,
					action = 2,
					viewport_width = ViewportResult.viewport_width,
					viewport_height = ViewportResult.viewport_height
				}
			}
		})
		table.clear(Tbl)
		SetupResult.layoutMode.toggleSupportPaneMode("normal")
		SetupResult.layoutMode.toggleSupportPaneMode("normal")
		ExpectFunction(Tbl).toEqual({
			{
				"sendSplitPane_StateChanged",
				{ to_state = "normal", cause = "toggle" }
			},
			{
				"sendSplitPaneViewChange",
				{
					view = 1,
					action = 2,
					viewport_width = ViewportResult.viewport_width,
					viewport_height = ViewportResult.viewport_height
				}
			}
		})
		SetupResult.destroy()
	end)
	ItFunction("logs a viewport change that makes split unavailable", function()
		-- upvalues: setup (upval), Tbl (upval), viewport (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		table.clear(Tbl)
		SetupResult3.setViewportSize(Vector2.new(700, 720), Enum.ScreenOrientation.LandscapeLeft)
		local ViewportResult = viewport(SetupResult3)
		ExpectFunction(Tbl).toEqual({
			{
				"sendSplitPane_StateChanged",
				{ to_state = "inactive", cause = "viewport_changed" }
			},
			{
				"sendSplitPaneViewChange",
				{
					view = 2,
					action = 3,
					viewport_width = ViewportResult.viewport_width,
					viewport_height = ViewportResult.viewport_height
				}
			}
		})
		SetupResult.destroy()
	end)
end)
DescribeFunction("state from the split decision", function()
	-- upvalues: ItFunction (copy), DefaultHostFlagsModule (copy), Callback (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), ExpectFunction (copy), Tbl (copy)
	ItFunction("reports inactive at Large while nothing can show in the support pane", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), ExpectFunction (upval), Tbl (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagEnableSplitPaneTelemetry = true
		local _, CallbackResult2 = Callback({
			viewport = Vector2.new(1200, 720),
			orientation = Enum.ScreenOrientation.LandscapeLeft
		}, { flags = DefaultHostFlagsModuleResult })
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			roles = { Home = { region = "content" } }
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		ExpectFunction(Tbl[3]).toEqual({
			"sendSplitPane_StateChanged",
			{ to_state = "inactive", cause = "launch" }
		})
		ExpectFunction(Tbl[2][2].view).toBe(2)
		AppShellModule.destroy()
	end)
end)
DescribeFunction("controls and support routes", function()
	-- upvalues: ItFunction (copy), setup (copy), Tbl (copy), ExpectFunction (copy)
	ItFunction("sends SplitPane_PaneControlPressed with the control and SplitPane_SupportRouteOpened", function()
		-- upvalues: setup (upval), Tbl (upval), ExpectFunction (upval)
		local SetupResult = setup()
		table.clear(Tbl)
		SetupResult.splitPaneTelemetry.logPaneControlPressed("expand")
		SetupResult.splitPaneTelemetry.logSupportRouteOpened()
		ExpectFunction(Tbl).toEqual({
			{
				"sendSplitPane_PaneControlPressed",
				{ control = "expand" }
			},
			{ "sendSplitPane_SupportRouteOpened" }
		})
		SetupResult.destroy()
	end)
end)