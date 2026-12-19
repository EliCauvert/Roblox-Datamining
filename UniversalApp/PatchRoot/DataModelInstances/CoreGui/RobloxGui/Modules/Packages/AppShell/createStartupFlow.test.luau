local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local SignalsModule = require(Parent.Signals)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)

local function setup(p1, Ready)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil)
	CallbackResult.set.signInState(p1)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat" },
		contextual = { "Startup", "Landing" },
		pages = {
			AppLayoutsModule.page("Settings"),
			AppLayoutsModule.page("Profile")
		}
	})
	
	return CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		startup = {
			startupRoute = "Startup",
			landingRoute = "Landing",
			ready = Ready
		}
	}), CallbackResult
end

local function contextNames(SignedIn)
	local List = {}
	
	for _, value in SignedIn.state.contexts(false) do
		table.insert(List, value.pageStack[1].name)
	end
	return List
end

DescribeFunction("createStartupFlow", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), setup (copy), ExpectFunction (copy), contextNames (copy)
	ItFunction("holds Startup until ready, then shows the sign-in state's root", function()
		-- upvalues: SignalsModule (upval), setup (upval), ExpectFunction (upval), contextNames (upval)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local SignedIn = setup("signedIn", Signal)
		ExpectFunction((contextNames(SignedIn))).toEqual({ "Startup" })
		Signal2(true)
		ExpectFunction((contextNames(SignedIn))).toEqual({ "Home" })
		SignedIn.destroy()
	end)
	ItFunction("shows Startup while unknown, the initial route signed in, Landing on logout with every tab dropped", function()
		-- upvalues: setup (upval), ExpectFunction (upval), contextNames (upval)
		local Unknown, Unknown2 = setup("unknown")
		ExpectFunction((contextNames(Unknown))).toEqual({ "Startup" })
		Unknown2.set.signInState("signedIn")
		ExpectFunction((contextNames(Unknown))).toEqual({ "Home" })
		Unknown.commands.pressTab("Chat")
		Unknown2.set.signInState("signedOut")
		ExpectFunction((contextNames(Unknown))).toEqual({ "Landing" })
		Unknown.destroy()
	end)
	ItFunction("starts on Landing when signed out", function()
		-- upvalues: setup (upval), ExpectFunction (upval), contextNames (upval)
		local SignedOut = setup("signedOut")
		ExpectFunction((contextNames(SignedOut))).toEqual({ "Landing" })
		SignedOut.destroy()
	end)
	ItFunction("never marks the app interactive on Startup or Landing, only once signed in", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local Unknown, Unknown2 = setup("unknown")
		
		local function _(): number
			-- upvalues: Unknown2 (copy)
			local Count = 0
			
			for _, call in Unknown2.calls do
				if call.method == "markInteractive" then
					Count += 1
				end
			end
			return Count
		end
		
		Unknown.reportSettled(Unknown.active(false).activePage.key)
		Unknown2.set.signInState("signedOut")
		Unknown.reportSettled(Unknown.active(false).activePage.key)
		local Count = 0
		
		for _, call in Unknown2.calls do
			if call.method == "markInteractive" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		Unknown2.set.signInState("signedIn")
		local Count1 = 0
		
		for _, call1 in Unknown2.calls do
			if call1.method == "markInteractive" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(0)
		Unknown.reportSettled(Unknown.active(false).activePage.key)
		local Count2 = 0
		
		for _, call2 in Unknown2.calls do
			if call2.method == "markInteractive" then
				Count2 += 1
			end
		end
		ExpectFunction(Count2).toBe(1)
		Unknown.destroy()
	end)
	ItFunction("holds a link before sign-in, the newest replacing the older, and applies it once signed in", function()
		-- upvalues: setup (upval), ExpectFunction (upval), contextNames (upval)
		local Unknown, Unknown2 = setup("unknown")
		ExpectFunction(Unknown.commands.openDeepLink({ route = "Settings" })).toBe(true)
		ExpectFunction(Unknown.commands.openDeepLink({ route = "Profile" })).toBe(true)
		ExpectFunction((contextNames(Unknown))).toEqual({ "Startup" })
		Unknown2.set.signInState("signedIn")
		local List = {}
		
		for _, value in Unknown.state.pageStack(false) do
			table.insert(List, value.name)
		end
		ExpectFunction(List).toEqual({ "Home", "Profile" })
		Unknown.destroy()
	end)
	ItFunction("lands a held link as a reset: cause reset, the initial tab under a page with no parent", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local Unknown, Unknown2 = setup("unknown")
		ExpectFunction(Unknown.commands.openDeepLink({ route = "Settings" })).toBe(true)
		Unknown2.set.signInState("signedIn")
		ExpectFunction(Unknown.state.lastCause(false)).toBe("reset")
		ExpectFunction(Unknown.state.pageStack(false)[1].name).toBe("Home")
		ExpectFunction(Unknown.active(false).activePage.name).toBe("Settings")
		Unknown.destroy()
	end)
end)