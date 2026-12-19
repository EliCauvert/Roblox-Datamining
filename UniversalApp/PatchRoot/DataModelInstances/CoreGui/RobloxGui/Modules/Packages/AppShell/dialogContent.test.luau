local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(p1)
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal(p1.StatusBarSize.Y), function() end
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
local SignalsModule = require(Parent.Signals)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local DialogContentModule = require(Parent.AppShell.dialogContent)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function setup(p1)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), CreateFakeInputStoreModule (copy), v1 (ref), SignalsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), DialogContentModule (copy), List (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 720) }, { createTransientRequests = CreateTransientRequestsModule })
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Cursor")
	v1 = FakeInputStoreModule
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		roles = { Home = { region = "content" } },
		transients = {
			AppLayoutsModule.transient("Rich", { dialog = { size = "Small" } }, nil, nil, function(p2)
				-- upvalues: DialogContentModule (upval), Signal (copy), List (upval)
				table.insert(List, (DialogContentModule.hold(p2.key, Signal)))
				
				return {}
			end),
			AppLayoutsModule.transient("Large", { dialog = { size = "Large" } }),
			AppLayoutsModule.transient("Small", { dialog = { size = "Small" } })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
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
	table.insert(List, RootLayoutModule.destroy)
	table.insert(List, AppShellModule.destroy)
	
	return CallbackResult, RootLayoutModule, Signal2
end

local function _(p1)
	local Transients = p1.surfaces(false).transients
	
	return Transients[#Transients]
end

ItFunction("draws a Dialog at the size its ViewModel holds, not the route's, and follows a change", function()
	-- upvalues: setup (copy), ExpectFunction (copy)
	local SetupResult, SetupResult2, SetupResult3 = setup({ size = "Large" })
	local Transients = SetupResult2.surfaces(false).transients
	local v2 = SetupResult2.entryWidthOf(Transients[#Transients].entry)(false)
	SetupResult.showDialog({ route = "Large" })()
	local Transients1 = SetupResult2.surfaces(false).transients
	local v3 = SetupResult2.entryWidthOf(Transients1[#Transients1].entry)(false)
	SetupResult.showDialog({ route = "Small" })()
	ExpectFunction(v2).toBeGreaterThan(v3)
	SetupResult.showDialog({ route = "Rich" })
	local Transients2 = SetupResult2.surfaces(false).transients
	local Transient = Transients2[#Transients2]
	ExpectFunction(Transient.entry.name).toBe("Rich")
	ExpectFunction(Transient.props.size).toBe("Large")
	ExpectFunction(SetupResult2.entryWidthOf(Transient.entry)(false)).toBe(v2)
	SetupResult3({ size = "Small" })
	local Transients3 = SetupResult2.surfaces(false).transients
	ExpectFunction(Transients3[#Transients3].props.size).toBe("Small")
	ExpectFunction(SetupResult2.entryWidthOf(Transient.entry)(false)).toBe(v3)
end)
ItFunction("keeps the route's size when the content names none or a size Foundation lacks", function()
	-- upvalues: setup (copy), ExpectFunction (copy)
	local Welcome, Welcome2, Welcome3 = setup({ title = "Welcome" })
	Welcome.showDialog({ route = "Rich" })
	local Transients = Welcome2.surfaces(false).transients
	ExpectFunction(Transients[#Transients].props.size).toBe("Small")
	Welcome3({ size = "Huge" })
	local Transients1 = Welcome2.surfaces(false).transients
	ExpectFunction(Transients1[#Transients1].props.size).toBe("Small")
end)
DescribeFunction("dialogContent hold and release", function()
	-- upvalues: Callback (copy), ItFunction (copy), SignalsModule (copy), DialogContentModule (copy), ExpectFunction (copy)
	local function _()
		-- upvalues: Callback (upval)
		Callback({ viewport = Vector2.new(1500, 720) })
	end
	
	ItFunction("follows a hold made after a computed first read the entry, and its release", function()
		-- upvalues: Callback (upval), SignalsModule (upval), DialogContentModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(1500, 720) })
		local Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: DialogContentModule (upval)
			return DialogContentModule.contentOf("late", p1)
		end)
		ExpectFunction(Computed(false)).toBeNil()
		local Late: () -> () = DialogContentModule.hold("late", (SignalsModule.createSignal({ title = "Late" })))
		ExpectFunction(Computed(false).title).toBe("Late")
		Late()
		ExpectFunction(Computed(false)).toBeNil()
	end)
	ItFunction("keeps a newer hold under the same key when an older release runs late", function()
		-- upvalues: Callback (upval), DialogContentModule (upval), SignalsModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(1500, 720) })
		local Same: () -> () = DialogContentModule.hold("same", (SignalsModule.createSignal({ title = "New" })))
		DialogContentModule.hold("same", (SignalsModule.createSignal({ title = "Old" })))()
		ExpectFunction(DialogContentModule.contentOf("same", false).title).toBe("New")
		Same()
		ExpectFunction(DialogContentModule.contentOf("same", false)).toBeNil()
	end)
	ItFunction("keeps each host's held content to that host", function()
		-- upvalues: Callback (upval), DialogContentModule (upval), SignalsModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(1500, 720) })
		DialogContentModule.hold("entry-1", (SignalsModule.createSignal({ title = "First host" })))
		ExpectFunction(DialogContentModule.contentOf("entry-1", false).title).toBe("First host")
		Callback({ viewport = Vector2.new(1500, 720) })
		ExpectFunction(DialogContentModule.contentOf("entry-1", false)).toBeNil()
	end)
end)