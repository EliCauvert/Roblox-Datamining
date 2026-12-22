local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local SignalsModule = require(Parent.Signals)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)

local function setup()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat" },
		contextual = { "Moment", "Pinned" },
		pageOptions = {
			Moment = { parent = "Settings" },
			Pinned = {
				parameters = { pinId = { type = "string", isRequired = true } }
			}
		},
		containers = { Loose = { views = { "LooseTab" } } },
		pages = {
			AppLayoutsModule.page("Friends", { parent = "Chat" }),
			AppLayoutsModule.page("Profile", { parent = "Friends" }),
			AppLayoutsModule.page("Settings"),
			AppLayoutsModule.page("Loose"),
			AppLayoutsModule.page("LooseTab"),
			AppLayoutsModule.page("UnderLoose", { parent = "LooseTab" }),
			AppLayoutsModule.page("Orphan"),
			AppLayoutsModule.page("OrphanChild", { parent = "Orphan" }),
			AppLayoutsModule.page("Invite", {
				parameters = { inviteId = { type = "string", isRequired = true } }
			})
		},
		transients = { AppLayoutsModule.transient("Alert", { dialog = {} }) }
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	
	return AppShellModule, CallbackResult
end

local function setupHeld()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	CallbackResult.set.signInState("unknown")
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat" },
		contextual = { "Startup", "Landing" },
		pages = {
			AppLayoutsModule.page("Friends", { parent = "Chat" }),
			AppLayoutsModule.page("Profile", { parent = "Friends" }),
			AppLayoutsModule.page("Settings")
		}
	})
	
	return CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		startup = { startupRoute = "Startup", landingRoute = "Landing" }
	}), CallbackResult
end

local function keys(p1)
	local Keys = {}
	
	for _, value in p1.state.pageStack(false) do
		table.insert(Keys, value.key)
	end
	return Keys
end

local function names(p2)
	local List = {}
	
	for _, value in p2.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("openDeepLink in a running app", function()
	-- upvalues: ItFunction (copy), setup (copy), keys (copy), ExpectFunction (copy), names (copy)
	ItFunction("keeps the stack's matching part and pushes only the rest, cause navigate", function()
		-- upvalues: setup (upval), keys (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.pressTab("Chat")
		SetupResult.commands.navigate("Friends")
		local KeysResult = keys(SetupResult)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Profile", routeParameters = { userId = 1 } })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Friends", "Profile" })
		local KeysResult1 = keys(SetupResult)
		ExpectFunction({ KeysResult1[1], KeysResult1[2] }).toEqual(KeysResult)
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("navigate")
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "sequential", direction = "forward" })
		SetupResult.destroy()
	end)
	ItFunction("replaces a page of the same route with other parameters, keeping what is under it", function()
		-- upvalues: setup (upval), keys (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.openDeepLink({ route = "Profile", routeParameters = { userId = 1 } })
		local KeysResult = keys(SetupResult)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Profile", routeParameters = { userId = 2 } })).toBe(true)
		local KeysResult1 = keys(SetupResult)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Friends", "Profile" })
		ExpectFunction({ KeysResult1[1], KeysResult1[2] }).toEqual({ KeysResult[1], KeysResult[2] })
		ExpectFunction(KeysResult1[3]).never.toBe(KeysResult[3])
		ExpectFunction(SetupResult.active(false).activePage.routeParameters).toEqual({ userId = 2 })
		SetupResult.destroy()
	end)
	ItFunction("pops to a target lower in the stack, and changes nothing when it is already shown", function()
		-- upvalues: setup (upval), keys (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.openDeepLink({ route = "Profile" })
		local KeysResult = keys(SetupResult)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Friends" })).toBe(true)
		ExpectFunction((keys(SetupResult))).toEqual({ KeysResult[1], KeysResult[2] })
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "sequential", direction = "backward" })
		local ActiveContextResult = SetupResult.state.activeContext(false)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Friends" })).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false)).toBe(ActiveContextResult)
		SetupResult.destroy()
	end)
	ItFunction("switches Screens keeping the old Screen's pages", function()
		-- upvalues: setup (upval), keys (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Settings")
		local KeysResult = keys(SetupResult)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Profile" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Friends", "Profile" })
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "lateral" })
		SetupResult.commands.pressTab("Home")
		ExpectFunction((keys(SetupResult))).toEqual(KeysResult)
		SetupResult.destroy()
	end)
	ItFunction("opens a link to a page with no declared tab on the current stack, keeping the tab under it", function()
		-- upvalues: setup (upval), keys (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.pressTab("Chat")
		SetupResult.commands.navigate("Friends")
		local KeysResult = keys(SetupResult)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Settings" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Friends", "Settings" })
		local KeysResult1 = keys(SetupResult)
		ExpectFunction({ KeysResult1[1], KeysResult1[2] }).toEqual(KeysResult)
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("navigate")
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "sequential", direction = "forward" })
		local ActiveContextResult = SetupResult.state.activeContext(false)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Settings" })).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false)).toBe(ActiveContextResult)
		SetupResult.destroy()
	end)
	ItFunction("switches to the link's tab and keeps that tab's matching pages", function()
		-- upvalues: setup (upval), keys (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.pressTab("Chat")
		SetupResult.commands.navigate("Friends")
		local KeysResult = keys(SetupResult)
		SetupResult.commands.pressTab("Home")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Profile" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Friends", "Profile" })
		local KeysResult1 = keys(SetupResult)
		ExpectFunction({ KeysResult1[1], KeysResult1[2] }).toEqual(KeysResult)
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "lateral" })
		SetupResult.destroy()
	end)
end)
DescribeFunction("openDeepLink with a page with no declared tab", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("dismisses the active page's Dialog before the push, as a link's change does", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Friends")
		SetupResult2.showDialog({
			title = "t",
			body = "b",
			actions = {
				{
					text = "ok",
					onActivated = function() end
				}
			}
		})
		ExpectFunction(#SetupResult.state.transients(false)).toBe(1)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Settings" })).toBe(true)
		ExpectFunction(#SetupResult.state.transients(false)).toBe(0)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Friends", "Settings" })
		SetupResult.destroy()
	end)
	ItFunction("changes nothing when a link's whole chain is already the end of the stack", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "OrphanChild" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Orphan", "OrphanChild" })
		local ActiveContextResult = SetupResult.state.activeContext(false)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "OrphanChild" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Orphan", "OrphanChild" })
		ExpectFunction(SetupResult.state.activeContext(false)).toBe(ActiveContextResult)
		SetupResult.destroy()
	end)
end)
DescribeFunction("openDeepLink through a pushed container with no declared tab", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("changes nothing when a link through the covered container repeats", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "UnderLoose" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Loose", "UnderLoose" })
		local ActiveContextResult = SetupResult.state.activeContext(false)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "UnderLoose" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Loose", "UnderLoose" })
		ExpectFunction(SetupResult.state.activeContext(false)).toBe(ActiveContextResult)
		SetupResult.destroy()
	end)
	ItFunction("reports a link to the shown container with its subtab named as handled", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({
			route = "Loose",
			routeParameters = { subtab = "LooseTab" }
		})).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Loose" })
		local ActiveContextResult = SetupResult.state.activeContext(false)
		ExpectFunction(SetupResult.commands.openDeepLink({
			route = "Loose",
			routeParameters = { subtab = "LooseTab" }
		})).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Loose" })
		ExpectFunction(SetupResult.state.activeContext(false)).toBe(ActiveContextResult)
		SetupResult.destroy()
	end)
end)
DescribeFunction("openDeepLink to a contextual Screen under a rootless page", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), SignalsModule (copy), names (copy)
	ItFunction("pushes the page and enters the Screen over it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Moment" })).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).entryType).toBe("contextual")
		SetupResult.destroy()
	end)
	ItFunction("changes nothing when the link repeats while the Screen is shown", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Moment" })).toBe(true)
		local ActiveContextResult = SetupResult.state.activeContext(false)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Moment" })).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false)).toBe(ActiveContextResult)
		SetupResult.destroy()
	end)
	ItFunction("opens only the Screen when it is active with a page over it: its parent never activates", function()
		-- upvalues: setup (upval), ExpectFunction (upval), SignalsModule (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Moment" })).toBe(true)
		SetupResult.commands.navigate("Friends")
		local Count = 0
		local v1 = false
		local Effect: () -> () = SignalsModule.createEffect(function(p3)
			-- upvalues: Count (ref), v1 (ref), names (upval), SetupResult (copy)
			Count += 1
			v1 = v1 or table.find(names(SetupResult), "Settings") ~= nil
			SetupResult.state.contexts(p3)
		end)
		Count = 0
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Moment" })).toBe(true)
		Effect()
		ExpectFunction(Count).toBe(1)
		ExpectFunction(v1).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Moment" })
		SetupResult.destroy()
	end)
	ItFunction("commits nothing for a Screen link its page refuses: the page's Dialog stays open", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.showDialog({
			title = "t",
			body = "b",
			actions = {
				{
					text = "ok",
					onActivated = function() end
				}
			}
		})
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Pinned" })).toBe(false)
		ExpectFunction(#SetupResult.state.transients(false)).toBe(1)
		SetupResult.destroy()
	end)
end)
DescribeFunction("openDeepLink with bad parameters", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("returns false for a link its page refuses, also when that page is already on top", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Invite", routeParameters = { inviteId = "a" } })).toBe(true)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Invite" })).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Invite" })
		SetupResult.destroy()
	end)
	ItFunction("commits nothing for a rootless link its page refuses: the page's Dialog stays open", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.showDialog({
			title = "t",
			body = "b",
			actions = {
				{
					text = "ok",
					onActivated = function() end
				}
			}
		})
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Invite" })).toBe(false)
		ExpectFunction(#SetupResult.state.transients(false)).toBe(1)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		SetupResult.destroy()
	end)
end)
DescribeFunction("openDeepLink signed in, in a shell with a startup flow", function()
	-- upvalues: ItFunction (copy), setupHeld (copy), keys (copy), ExpectFunction (copy), names (copy)
	ItFunction("makes the least change to the running stack, cause navigate, not a reset", function()
		-- upvalues: setupHeld (upval), keys (upval), ExpectFunction (upval), names (upval)
		local SetupHeldResult, SetupHeldResult2 = setupHeld()
		SetupHeldResult2.set.signInState("signedIn")
		SetupHeldResult.commands.pressTab("Chat")
		SetupHeldResult.commands.navigate("Friends")
		local KeysResult = keys(SetupHeldResult)
		ExpectFunction(SetupHeldResult.commands.openDeepLink({ route = "Settings" })).toBe(true)
		ExpectFunction((names(SetupHeldResult))).toEqual({ "Chat", "Friends", "Settings" })
		local KeysResult1 = keys(SetupHeldResult)
		ExpectFunction({ KeysResult1[1], KeysResult1[2] }).toEqual(KeysResult)
		ExpectFunction(SetupHeldResult.state.lastCause(false)).toBe("navigate")
		SetupHeldResult.destroy()
	end)
end)
DescribeFunction("openDeepLink held until sign-in", function()
	-- upvalues: ItFunction (copy), setupHeld (copy), ExpectFunction (copy), names (copy)
	ItFunction("held link with a tab root opens on that tab, not Home", function()
		-- upvalues: setupHeld (upval), ExpectFunction (upval), names (upval)
		local SetupHeldResult, SetupHeldResult2 = setupHeld()
		ExpectFunction(SetupHeldResult.commands.openDeepLink({ route = "Profile" })).toBe(true)
		SetupHeldResult2.set.signInState("signedIn")
		ExpectFunction((names(SetupHeldResult))).toEqual({ "Chat", "Friends", "Profile" })
		ExpectFunction(SetupHeldResult.state.lastCause(false)).toBe("reset")
		SetupHeldResult.destroy()
	end)
	ItFunction("puts Home under a held link with no tab root", function()
		-- upvalues: setupHeld (upval), ExpectFunction (upval), names (upval)
		local SetupHeldResult, SetupHeldResult2 = setupHeld()
		ExpectFunction(SetupHeldResult.commands.openDeepLink({ route = "Settings" })).toBe(true)
		SetupHeldResult2.set.signInState("signedIn")
		ExpectFunction((names(SetupHeldResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupHeldResult.state.lastCause(false)).toBe("reset")
		SetupHeldResult.destroy()
	end)
end)