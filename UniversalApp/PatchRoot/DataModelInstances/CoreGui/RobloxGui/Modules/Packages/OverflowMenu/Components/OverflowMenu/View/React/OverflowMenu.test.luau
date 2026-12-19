local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ClaimTetheredModule = require(Parent.AppShell.claimTethered)
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = nil
Jest.mock(Parent.Foundation, function()
	-- upvalues: Jest (copy), Parent (copy), v1 (ref)
	local RequireActualResult = Jest.requireActual(Parent.Foundation)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	local Copy = table.clone(RequireActualResult)
	Copy.Menu = TypedReactModule.forwardRef(function(Tbl, Ref)
		-- upvalues: v1 (upval), TypedReactModule (copy), RequireActualResult (copy)
		v1 = Tbl
		local Copy = table.clone(Tbl)
		Copy.ref = Ref
		
		return TypedReactModule.createElement(RequireActualResult.Menu, Copy)
	end)
	
	return Copy
end)
local OverflowMenuModule = require(Parent.OverflowMenu.Components.OverflowMenu)
local ActFunction = ReactTestingLibraryModule.act
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), v1 (ref)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
	v1 = nil
end)

local function setup(p1, p2)
	-- upvalues: Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), List (copy), ClaimTetheredModule (copy), ReactTestingLibraryModule (copy), CreateViewModelParentModule (copy), OverflowMenuModule (copy), SignalsModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local _, CallbackResult2 = Callback(nil)
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	table.insert(List, function()
		-- upvalues: AppShellModule (copy), CallbackResult2 (copy)
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	local config = {
		shell = AppShellModule,
		activated = {},
		parentChanges = {}
	}
	
	if p2 then
		local Menu2
		config.parent, Menu2 = ClaimTetheredModule(AppShellModule.tethered, nil, "parent/menu", {
			onOpenChanged = function(p3)
				-- upvalues: config (copy)
				table.insert(config.parentChanges, p3)
			end
		})
		table.insert(List, Menu2)
	end
	local function _(Id, Text)
		-- upvalues: config (copy)
		return {
			id = Id,
			text = Text,
			onActivated = function()
				-- upvalues: config (upval), Text (copy)
				table.insert(config.activated, Text)
			end
		}
	end
	
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(800, 600)
	Frame.Parent = ReactTestingLibraryModule.document
	table.insert(List, function()
		-- upvalues: Frame (copy)
		Frame:Destroy()
	end)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = AppShellModule.tethered })
	local Flag = false
	
	function config.disposeViewModels()
		-- upvalues: Flag (ref), ViewModelParentModule2 (copy)
		if not Flag then
			Flag = true
			ViewModelParentModule2()
		end
	end
	
	table.insert(List, config.disposeViewModels)
	local Text = "Share"
	local Text1 = "Report"
	local Child = ViewModelParentModule.createChild(OverflowMenuModule.definition, (SignalsModule.createSignal({
		hasOverflowButton = true,
		menu = config.parent,
		shouldShowAnchor = not p1 or p1.shouldShowAnchor,
		layoutOrder = if p1 then p1.layoutOrder else nil,
		menuItems = {
			{
				id = 1,
				text = "Share",
				onActivated = function()
					-- upvalues: config (copy), Text (copy)
					table.insert(config.activated, Text)
				end
			},
			{
				id = 2,
				text = "Report",
				onActivated = function()
					-- upvalues: config (copy), Text1 (copy)
					table.insert(config.activated, Text1)
				end
			}
		}
	})))
	config.viewModel = Child(false)
	config.result = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
		Frame = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(400, 300)
		}, {
			Menu = TypedReactModule.createElement(OverflowMenuModule.react(), { viewModel = Child(false) })
		})
	}))
	
	return config
end

local function _(p1)
	-- upvalues: Callback1 (copy)
	Callback1(p1.result.getByTestId("--foundation-icon-button"))
end

DescribeFunction("OverflowMenu", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), Callback1 (copy), ActFunction (copy), v1 (ref)
	ItFunction("keeps the same menu items while its inputs are unchanged, so opening another menu does not rebuild them", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.viewModel.menuItems(false)).toBe(SetupResult.viewModel.menuItems(false))
	end)
	ItFunction("draws only the button until it is pressed, then the menu", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Callback1 (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.result.queryByTestId("--foundation-menu--container")).toBeNil()
		Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).never.toBeNil()
		ExpectFunction(#SetupResult.result.getAllByTestId("--foundation-menu-item")).toBe(2)
		Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBeNil()
	end)
	ItFunction("draws nothing without shouldShowAnchor while closed", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		ExpectFunction(setup({ shouldShowAnchor = false }).result.queryByTestId("--foundation-icon-button")).toBeNil()
	end)
	ItFunction("closes on an outside press", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), ActFunction (upval), v1 (upval)
		local SetupResult = setup()
		Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		ExpectFunction(SetupResult.result.getByTestId("--overflow-menu--backdrop")).toBeDefined()
		ActFunction(function()
			-- upvalues: v1 (upval)
			v1.onPressedOutside()
		end)
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBeNil()
		ExpectFunction(SetupResult.result.queryByTestId("--overflow-menu--backdrop")).toBeNil()
	end)
	ItFunction("an item press runs its onActivated, closes", function()
		-- upvalues: setup (upval), Callback1 (upval), ActFunction (upval), v1 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		ActFunction(function()
			-- upvalues: v1 (upval)
			v1.items[2].onActivated()
		end)
		ExpectFunction(SetupResult.activated).toEqual({ "Report" })
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBeNil()
	end)
	ItFunction("Back closes it", function()
		-- upvalues: setup (upval), Callback1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup()
		Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), SetupResult (copy)
			ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
		end)
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBeNil()
	end)
	ItFunction("another tethered owner opening closes it", function()
		-- upvalues: setup (upval), Callback1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup()
		Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.tethered.open("other")
		end)
		ExpectFunction(SetupResult.result.queryByTestId("--foundation-menu-item")).toBeNil()
	end)
	ItFunction("uses a parent's controller as is: claims nothing, and the parent's close closes it", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), ActFunction (upval)
		local SetupResult = setup(nil, true)
		local Parent = SetupResult.parent
		Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBe(Parent.key)
		ExpectFunction(#SetupResult.result.getAllByTestId("--foundation-menu-item")).toBe(2)
		ActFunction(function()
			-- upvalues: Parent (copy)
			Parent.close()
		end)
		ExpectFunction(SetupResult.result.queryByTestId("--foundation-menu-item")).toBeNil()
		ExpectFunction(SetupResult.parentChanges).toEqual({ false, true })
	end)
	ItFunction("closes a parent's controller when it unmounts while open", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, true)
		local Parent = SetupResult.parent
		Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBe(Parent.key)
		SetupResult.disposeViewModels()
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBeNil()
		ExpectFunction(SetupResult.parentChanges).toEqual({ false })
	end)
end)
DescribeFunction("OverflowMenu cost", function()
	-- upvalues: Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), List (copy), CreateViewModelParentModule (copy), SignalsModule (copy), ItFunction (copy), CountOwnNodesModule (copy), OverflowMenuModule (copy), ExpectFunction (copy), setup (copy), CountNodesModule (copy), Callback1 (copy)
	local function build()
		-- upvalues: Callback (upval), CreateAppShellModule (upval), ShellTestStructureModuleResult (upval), List (upval), CreateViewModelParentModule (upval), SignalsModule (upval)
		local _, CallbackResult2 = Callback(nil)
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		table.insert(List, function()
			-- upvalues: AppShellModule (copy), CallbackResult2 (copy)
			AppShellModule.destroy()
			CallbackResult2.destroy()
		end)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = AppShellModule.tethered })
		table.insert(List, ViewModelParentModule2)
		
		return AppShellModule, ViewModelParentModule, (SignalsModule.createSignal({
			hasOverflowButton = true,
			shouldShowAnchor = true,
			menuItems = {}
		}))
	end
	
	local config = { viewModel = { signals = 0, computeds = 0, effects = 0 } }
	ItFunction("SHOULD hold a closed menu's nodes at or under lua-apps' hooks in the same unit", function()
		-- upvalues: CountOwnNodesModule (upval), build (copy), OverflowMenuModule (upval), config (copy), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: build (upval), OverflowMenuModule (upval)
			local _, BuildResult2, BuildResult3 = build()
			local Copy = table.clone(OverflowMenuModule.definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: BuildResult2 (copy), Copy (copy), BuildResult3 (copy)
				BuildResult2.createChild(Copy, BuildResult3)(false)
			end
		end)
		local config1 = { signals = 0, computeds = 0, effects = 0 }
		
		for _, value in config do
			config1.signals += value.signals
			config1.computeds += value.computeds
			config1.effects += value.effects
		end
		ExpectFunction(CountOwnNodesModuleResult).toEqual(config1)
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(5)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBeLessThanOrEqual(7)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(4)
	end)
	ItFunction("SHOULD build the same nodes on every open, none on a close: reopening does not accumulate", function()
		-- upvalues: setup (upval), CountNodesModule (upval), Callback1 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		
		local function _()
			-- upvalues: CountNodesModule (upval), SetupResult (copy), Callback1 (upval)
			return CountNodesModule(function()
				-- upvalues: SetupResult (upval), Callback1 (upval)
				Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
			end), (CountNodesModule(function()
				-- upvalues: SetupResult (upval), Callback1 (upval)
				Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
			end))
		end
		
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: SetupResult (copy), Callback1 (upval)
			Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		end)
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: SetupResult (copy), Callback1 (upval)
			Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		end)
		local CountNodesModuleResult2 = CountNodesModule(function()
			-- upvalues: SetupResult (copy), Callback1 (upval)
			Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		end)
		local CountNodesModuleResult3 = CountNodesModule(function()
			-- upvalues: SetupResult (copy), Callback1 (upval)
			Callback1(SetupResult.result.getByTestId("--foundation-icon-button"))
		end)
		ExpectFunction(CountNodesModuleResult2).toEqual(CountNodesModuleResult)
		ExpectFunction(CountNodesModuleResult3).toEqual(CountNodesModuleResult1)
		ExpectFunction(CountNodesModuleResult1.effects).toBe(0)
	end)
end)