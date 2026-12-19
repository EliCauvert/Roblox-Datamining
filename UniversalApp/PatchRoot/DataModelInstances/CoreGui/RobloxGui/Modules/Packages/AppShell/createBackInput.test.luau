local Parent = script:FindFirstAncestor("AppShell").Parent
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateBackInputModule = require(Parent.AppShell.createBackInput)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local GetServiceFunction = game.GetService
local t = {}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), t (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: t (upval), GetServiceFunction (upval)
		local Entry = t[p1]
		
		return if Entry == nil then GetServiceFunction(game, p1) else Entry
	end)
end)
AfterEachFunction(function()
	-- upvalues: t (ref)
	t = {}
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function fakeEngine()
	-- upvalues: t (ref), DeliverSignalsModule (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local Broadcasts = {}
	t = {
		GuiService = {
			ShowLeaveConfirmation = BindableEvent.Event,
			BroadcastNotification = function(_, p1, p2)
				-- upvalues: Broadcasts (copy)
				table.insert(Broadcasts, { p1, p2 })
			end
		}
	}
	
	return {
		systemBack = function()
			-- upvalues: BindableEvent (copy), DeliverSignalsModule (upval)
			BindableEvent:Fire()
			DeliverSignalsModule()
		end,
		broadcasts = Broadcasts
	}
end

local function setup()
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), fakeEngine (copy), CreateBackInputModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		pages = { AppLayoutsModule.page("Settings") },
		transients = {
			AppLayoutsModule.transient("Share"),
			AppLayoutsModule.transient("Menu", { sheet = {} }),
			AppLayoutsModule.transient("Alert", { dialog = {} }),
			AppLayoutsModule.transient("Gate", { isDismissible = false, dialog = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local FakeEngineResult = fakeEngine()
	local BackInputModule = CreateBackInputModule({ shell = AppShellModule })
	
	return AppShellModule, FakeEngineResult, function()
		-- upvalues: BackInputModule (copy), AppShellModule (copy)
		BackInputModule.destroy()
		AppShellModule.destroy()
	end
end

local function names(p1)
	local List = {}
	
	for _, value in p1.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("createBackInput", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("system back pops, and at the root broadcasts BACK_BUTTON_NOT_CONSUMED", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.commands.navigate("Settings")
		SetupResult2.systemBack()
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(SetupResult2.broadcasts).toEqual({})
		SetupResult2.systemBack()
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(SetupResult2.broadcasts).toEqual({ { "", 7 } })
		SetupResult3()
	end)
	ItFunction("system back dismisses a transient on top first", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.commands.navigate("Settings")
		SetupResult.commands.navigate("Share")
		SetupResult2.systemBack()
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult2.broadcasts).toEqual({})
		SetupResult3()
	end)
	ItFunction("system back is consumed by a non-dismissible Dialog: no dismissal, no exit dialog", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.commands.navigate("Gate")
		SetupResult2.systemBack()
		SetupResult2.systemBack()
		ExpectFunction(SetupResult.active(false).transient.name).toBe("Gate")
		ExpectFunction(SetupResult2.broadcasts).toEqual({})
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		SetupResult3()
	end)
	ItFunction("system back closes an open tethered element first, calling its onBackClose, with no exit dialog", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.commands.navigate("Settings")
		SetupResult.commands.navigate("Share")
		local Count = 0
		SetupResult.tethered.open("menu", {
			onBackClose = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		SetupResult2.systemBack()
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		ExpectFunction(Count).toBe(1)
		ExpectFunction(SetupResult.active(false).transient.name).toBe("Share")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		SetupResult2.systemBack()
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		ExpectFunction(Count).toBe(1)
		SetupResult3()
	end)
	ItFunction("system back with a tethered element open at the bare root is consumed, not broadcast", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.tethered.open("menu")
		SetupResult2.systemBack()
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		ExpectFunction(SetupResult2.broadcasts).toEqual({})
		SetupResult2.systemBack()
		ExpectFunction(SetupResult2.broadcasts).toEqual({ { "", 7 } })
		SetupResult3()
	end)
	ItFunction("listens to nothing after destroy", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.commands.navigate("Settings")
		SetupResult3()
		SetupResult2.systemBack()
		ExpectFunction(SetupResult2.broadcasts).toEqual({})
	end)
end)