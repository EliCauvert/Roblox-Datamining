local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local v1 = nil
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)
local ShellTestStructureModuleResult = ShellTestStructureModule({
	defaultSupport = "Avatar",
	bar = { "Home", { route = "Moments", retap = "none" } },
	support = { "GameDetails", "Profile", "ExperienceDetail" },
	roles = {
		Home = { region = "content" },
		Moments = { region = "content" }
	},
	pageOptions = { ExperienceDetail = { withoutSupportSlot = "expanded" } },
	pages = { AppLayoutsModule.page("Settings") }
})
local ShellTestStructureModuleResult1 = ShellTestStructureModule({
	bar = { "Home", { route = "Moments", retap = "none" } },
	support = { "GameDetails", "Profile", "ExperienceDetail" },
	roles = {
		Home = { region = "content" },
		Moments = { region = "content" }
	},
	pageOptions = { ExperienceDetail = { withoutSupportSlot = "expanded" } },
	pages = { AppLayoutsModule.page("Settings") }
})
local SplitPanePolicy = {
	name = "collapsed",
	isDefaultOpen = false,
	shouldAutoExpandOnSupportOpen = false,
	isSupportSlotEligible = true,
	isSupportPaneAlwaysExpanded = false
}
local SplitPanePolicy1 = {
	name = "withoutSupportSlot",
	isDefaultOpen = true,
	shouldAutoExpandOnSupportOpen = true,
	isSupportSlotEligible = false,
	isSupportPaneAlwaysExpanded = true
}

local function setup(p1)
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), v1 (ref), ShellTestStructureModuleResult (copy), CreateAppShellModule (copy)
	local P0 = p1 or {}
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(P0.width or 1500, 720) })
	local Stored = P0.stored
	
	if Stored then
		CallbackResult.storageValues.SplitPaneCollapsedPreference = Stored
	end
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Cursor")
	v1 = FakeInputStoreModule
	local SplitPanePolicy = P0.splitPanePolicy
	local Structure = P0.structure or ShellTestStructureModuleResult
	local AppShellModule = CreateAppShellModule({
		registry = Structure.registry,
		navigationStructure = Structure.structure,
		display = CallbackResult2,
		policy = if SplitPanePolicy then {
			getSplitPanePolicy = function()
				-- upvalues: SplitPanePolicy (copy)
				return SplitPanePolicy
			end
		} else nil
	})
	CallbackResult.navigation = AppShellModule.navigation
	
	return {
		shell = AppShellModule,
		host = CallbackResult,
		display = CallbackResult2,
		input = FakeInputStoreModule
	}
end

local function names(Shell)
	local List = {}
	
	for _, value in Shell.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

local function mode(Shell)
	return Shell.layoutMode.requestedSupportPaneMode(false)
end

DescribeFunction("split-pane policy", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), SplitPanePolicy (copy)
	ItFunction("is open by default and is the one the app passes in", function()
		-- upvalues: setup (upval), ExpectFunction (upval), SplitPanePolicy (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.shell.layoutMode.splitPanePolicy.name).toBe("DefaultOpen")
		SetupResult.shell.destroy()
		local SetupResult1 = setup({ splitPanePolicy = SplitPanePolicy })
		ExpectFunction(SetupResult1.shell.layoutMode.splitPanePolicy.name).toBe("collapsed")
		SetupResult1.shell.destroy()
	end)
end)
DescribeFunction("temporary support-pane mode", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), mode (copy), SplitPanePolicy (copy), SplitPanePolicy1 (copy), ShellTestStructureModuleResult1 (copy)
	ItFunction("opens a collapsed pane when a support route opens, and restores it when the route closes", function()
		-- upvalues: setup (upval), ExpectFunction (upval), mode (upval)
		local SetupResult = setup({ width = 1000 })
		local Shell = SetupResult.shell
		ExpectFunction(mode(Shell)).toBe("collapsed")
		SetupResult.host.navigation.navigate("GameDetails")
		ExpectFunction(mode(Shell)).toBe("normal")
		SetupResult.host.navigation.goBack()
		ExpectFunction(mode(Shell)).toBe("collapsed")
		Shell.destroy()
	end)
	ItFunction("expands the pane with focus input, on open and while open", function()
		-- upvalues: setup (upval), ExpectFunction (upval), mode (upval)
		local SetupResult = setup()
		SetupResult.input.setLastInputMode("Focus")
		SetupResult.host.navigation.navigate("GameDetails")
		ExpectFunction(mode(SetupResult.shell)).toBe("expanded")
		SetupResult.input.setLastInputMode("Cursor")
		SetupResult.host.navigation.goBack()
		SetupResult.host.navigation.navigate("GameDetails")
		ExpectFunction(mode(SetupResult.shell)).toBe("normal")
		SetupResult.input.setLastInputMode("Focus")
		ExpectFunction(mode(SetupResult.shell)).toBe("expanded")
		SetupResult.shell.destroy()
	end)
	ItFunction("keeps a collapsed pane collapsed in a collapsed splitPanePolicy, drawing support routes as pages", function()
		-- upvalues: setup (upval), SplitPanePolicy (upval), ExpectFunction (upval), mode (upval)
		local SetupResult = setup({ splitPanePolicy = SplitPanePolicy })
		local Shell = SetupResult.shell
		SetupResult.host.navigation.navigate("GameDetails")
		ExpectFunction(mode(Shell)).toBe("collapsed")
		ExpectFunction(Shell.panes(false).support).toEqual({})
		ExpectFunction(SetupResult.host.navigation.isOnScreen("Home")(false)).toBe(false)
		Shell.layoutMode.toggleSupportPaneMode("collapsed")
		ExpectFunction(mode(Shell)).toBe("normal")
		ExpectFunction(#Shell.panes(false).support).toBe(1)
		Shell.destroy()
	end)
	ItFunction("opens support routes as pages without the support slot, and the kept one always expanded", function()
		-- upvalues: setup (upval), SplitPanePolicy1 (upval), ExpectFunction (upval), mode (upval)
		local SetupResult = setup({ splitPanePolicy = SplitPanePolicy1 })
		local Shell = SetupResult.shell
		SetupResult.host.navigation.navigate("GameDetails")
		ExpectFunction(Shell.panes(false).mode).toBe("single")
		SetupResult.host.navigation.goBack()
		SetupResult.host.navigation.navigate("ExperienceDetail")
		ExpectFunction(Shell.panes(false).mode).toBe("split")
		ExpectFunction(mode(Shell)).toBe("expanded")
		ExpectFunction(Shell.supportPaneControls(false)).toEqual({
			canBack = false,
			canExpand = false,
			isExpanded = true,
			canClose = false,
			canCollapse = false
		})
		Shell.destroy()
	end)
	ItFunction("counts a support route as pane content only where the policy places it in the pane", function()
		-- upvalues: setup (upval), SplitPanePolicy1 (upval), ShellTestStructureModuleResult1 (upval), ExpectFunction (upval)
		local SetupResult = setup({
			splitPanePolicy = SplitPanePolicy1,
			structure = ShellTestStructureModuleResult1
		})
		local Shell = SetupResult.shell
		ExpectFunction(Shell.hasSupportContent(Shell.state.pageStack(false), false)).toBe(false)
		SetupResult.host.navigation.navigate("GameDetails")
		ExpectFunction(Shell.panes(false).mode).toBe("single")
		ExpectFunction(Shell.hasSupportContent(Shell.state.pageStack(false), false)).toBe(false)
		SetupResult.host.navigation.goBack()
		SetupResult.host.navigation.navigate("ExperienceDetail")
		ExpectFunction(Shell.panes(false).mode).toBe("split")
		ExpectFunction(Shell.hasSupportContent(Shell.state.pageStack(false), false)).toBe(true)
		Shell.destroy()
	end)
end)
DescribeFunction("persisted collapse", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), mode (copy)
	ItFunction("starts from the stored preference and stores the user's toggle", function()
		-- upvalues: setup (upval), ExpectFunction (upval), mode (upval)
		local SetupResult = setup({ stored = "true" })
		ExpectFunction(mode(SetupResult.shell)).toBe("collapsed")
		SetupResult.shell.layoutMode.toggleSupportPaneMode("collapsed")
		ExpectFunction(mode(SetupResult.shell)).toBe("normal")
		ExpectFunction(SetupResult.host.storageValues.SplitPaneCollapsedPreference).toBe("false")
		SetupResult.shell.destroy()
	end)
end)
DescribeFunction("stack fallback", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy), mode (copy)
	ItFunction("keeps support routes as stacked pages when split goes away, and puts them back when it returns", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), mode (upval)
		local SetupResult = setup()
		local Shell = SetupResult.shell
		SetupResult.host.navigation.navigate("GameDetails")
		local SupportEntry = Shell.panes(false).support[1]
		SetupResult.display.setViewportSize(Vector2.new(720, 1500))
		local PanesResult = Shell.panes(false)
		ExpectFunction(PanesResult.isFallback).toBe(true)
		ExpectFunction((names(Shell))).toEqual({ "Home", "GameDetails" })
		ExpectFunction(PanesResult.content).toEqual({ Shell.state.pageStack(false)[1].key, SupportEntry })
		ExpectFunction(SetupResult.host.navigation.isOnScreen("GameDetails")(false)).toBe(true)
		SetupResult.display.setViewportSize(Vector2.new(1500, 720))
		ExpectFunction(Shell.panes(false).support).toEqual({ SupportEntry })
		ExpectFunction(mode(Shell)).toBe("normal")
		Shell.destroy()
	end)
end)
DescribeFunction("support-pane controls", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy), mode (copy)
	ItFunction("shows back with two support routes, close and expand with one, only restore while expanded", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Shell = SetupResult.shell
		ExpectFunction(Shell.supportPaneControls(false)).toEqual({
			canBack = false,
			canExpand = false,
			isExpanded = false,
			canClose = false,
			canCollapse = true
		})
		SetupResult.host.navigation.navigate("GameDetails")
		ExpectFunction(Shell.supportPaneControls(false)).toEqual({
			canBack = false,
			canExpand = true,
			isExpanded = false,
			canClose = true,
			canCollapse = false
		})
		SetupResult.host.navigation.navigate("Profile")
		ExpectFunction(Shell.supportPaneControls(false)).toEqual({
			canBack = true,
			canExpand = true,
			isExpanded = false,
			canClose = true,
			canCollapse = false
		})
		Shell.layoutMode.toggleSupportPaneMode("expanded")
		ExpectFunction(Shell.supportPaneControls(false)).toEqual({
			canBack = false,
			canExpand = true,
			isExpanded = true,
			canClose = false,
			canCollapse = false
		})
		SetupResult.input.setLastInputMode("Focus")
		ExpectFunction(Shell.supportPaneControls(false)).toEqual({
			canBack = false,
			canExpand = false,
			isExpanded = true,
			canClose = false,
			canCollapse = false
		})
		Shell.destroy()
	end)
	ItFunction("goes back one support route, and closes every support route with the temporary mode", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), mode (upval)
		local SetupResult = setup({ width = 1000 })
		local Shell = SetupResult.shell
		SetupResult.host.navigation.navigate("GameDetails")
		SetupResult.host.navigation.navigate("Profile")
		ExpectFunction(Shell.commands.goBack({ region = "support" })).toBe(true)
		ExpectFunction((names(Shell))).toEqual({ "Home", "GameDetails" })
		ExpectFunction(Shell.state.lastMotion()).toEqual({ kind = "sequential", direction = "backward" })
		ExpectFunction(Shell.commands.close({ region = "support" })).toBe(true)
		ExpectFunction((names(Shell))).toEqual({ "Home" })
		ExpectFunction(mode(Shell)).toBe("collapsed")
		ExpectFunction(Shell.commands.close({ region = "support" })).toBe(false)
		Shell.destroy()
	end)
end)
DescribeFunction("Moments re-tap", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("never re-navigates a retap = none tab, with a support route or a page above it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		local Shell = SetupResult.shell
		Shell.commands.pressTab("Moments")
		SetupResult.host.navigation.navigate("GameDetails")
		Shell.commands.pressTab("Moments")
		ExpectFunction((names(Shell))).toEqual({ "Moments", "GameDetails" })
		SetupResult.host.navigation.navigate("Settings")
		Shell.commands.pressTab("Moments")
		ExpectFunction((names(Shell))).toEqual({ "Moments", "Settings" })
		ExpectFunction(Shell.state.lastCause(false)).never.toBe("tab-press")
		Shell.destroy()
	end)
end)