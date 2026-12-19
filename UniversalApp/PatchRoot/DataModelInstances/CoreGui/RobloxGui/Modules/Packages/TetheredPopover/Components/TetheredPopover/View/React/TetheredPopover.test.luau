local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ClaimTetheredModule = require(Parent.AppShell.claimTethered)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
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
	local ForwardRefResult = TypedReactModule.forwardRef(function(Tbl, Ref)
		-- upvalues: v1 (upval), TypedReactModule (copy), RequireActualResult (copy)
		v1 = Tbl
		local Copy = table.clone(Tbl)
		Copy.ref = Ref
		
		return TypedReactModule.createElement(RequireActualResult.Popover.Content, Copy)
	end)
	local Copy = table.clone(RequireActualResult)
	Copy.Popover = table.clone(RequireActualResult.Popover)
	Copy.Popover.Content = ForwardRefResult
	
	return Copy
end)
local TetheredPopoverModule = require(Parent.TetheredPopover.Components.TetheredPopover)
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
	-- upvalues: Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), List (copy), ClaimTetheredModule (copy), ReactTestingLibraryModule (copy), CreateViewModelParentModule (copy), TetheredPopoverModule (copy), SignalsModule (copy), TypedReactModule (copy), FoundationModule (copy)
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
	local config = { shell = AppShellModule, changes = {}, parentChanges = {} }
	
	if p2 then
		local Popover2
		config.parent, Popover2 = ClaimTetheredModule(AppShellModule.tethered, nil, "parent/popover", {
			onOpenChanged = function(p3)
				-- upvalues: config (copy)
				table.insert(config.parentChanges, p3)
			end
		})
		table.insert(List, Popover2)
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
	config.result = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
		Tethered = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Frame = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(400, 300)
			}, {
				Popover = TypedReactModule.createElement(TetheredPopoverModule.react(), {
					viewModel = ViewModelParentModule.createChild(TetheredPopoverModule.definition, SignalsModule.createComputed(function()
						-- upvalues: config (copy)
						return {
							popover = config.parent,
							onOpenChanged = function(p3)
								-- upvalues: config (upval)
								table.insert(config.changes, p3)
							end
						}
					end))(false),
					renderAnchor = function(OnActivated)
						-- upvalues: TypedReactModule (upval), FoundationModule (upval)
						return TypedReactModule.createElement(FoundationModule.Button, {
							text = "Trigger",
							testId = "trigger",
							onActivated = OnActivated
						})
					end,
					contentProps = { hasArrow = false },
					renderContent = if p1 then function(OnActivated)
						-- upvalues: TypedReactModule (upval), FoundationModule (upval)
						return TypedReactModule.createElement(FoundationModule.Button, {
							text = "Content close",
							testId = "content-close",
							onActivated = OnActivated
						})
					end else nil
				}, {
					Body = TypedReactModule.createElement("TextLabel", { Text = "Popover body", Size = UDim2.fromOffset(100, 20) })
				})
			})
		})
	}))
	
	return config
end

local function _(p1)
	-- upvalues: Callback1 (copy)
	Callback1(p1.result.getByTestId("trigger"))
end

DescribeFunction("TetheredPopover", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), Callback1 (copy), v1 (ref), ActFunction (copy)
	ItFunction("the trigger toggles the content, reporting the previous state", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Callback1 (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.result.queryByText("Popover body")).toBeNil()
		Callback1(SetupResult.result.getByTestId("trigger"))
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).never.toBeNil()
		ExpectFunction(SetupResult.result.getByText("Popover body")).toBeDefined()
		Callback1(SetupResult.result.getByTestId("trigger"))
		ExpectFunction(SetupResult.result.queryByText("Popover body")).toBeNil()
		ExpectFunction(SetupResult.changes).toEqual({ false, true })
	end)
	ItFunction("closes on an outside press and reports a close; content props pass through", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), v1 (upval), ActFunction (upval)
		local SetupResult = setup()
		Callback1(SetupResult.result.getByTestId("trigger"))
		ExpectFunction(v1.hasArrow).toBe(false)
		ActFunction(function()
			-- upvalues: v1 (upval)
			v1.onPressedOutside()
		end)
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBeNil()
		ExpectFunction(SetupResult.result.queryByText("Popover body")).toBeNil()
		ExpectFunction(SetupResult.changes).toEqual({ false, true })
	end)
	ItFunction("Back closes it and reports a close", function()
		-- upvalues: setup (upval), Callback1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup()
		Callback1(SetupResult.result.getByTestId("trigger"))
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), SetupResult (copy)
			ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
		end)
		ExpectFunction(SetupResult.result.queryByText("Popover body")).toBeNil()
		ExpectFunction(SetupResult.changes).toEqual({ false, true })
	end)
	ItFunction("renderContent draws the content and its close closes the popover, reporting a close", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		Callback1(SetupResult.result.getByTestId("trigger"))
		ExpectFunction(SetupResult.result.queryByText("Popover body")).toBeNil()
		Callback1(SetupResult.result.getByTestId("content-close"))
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBeNil()
		ExpectFunction(SetupResult.changes).toEqual({ false, true })
	end)
	ItFunction("another tethered owner opening closes it", function()
		-- upvalues: setup (upval), Callback1 (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup()
		Callback1(SetupResult.result.getByTestId("trigger"))
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.tethered.open("other")
		end)
		ExpectFunction(SetupResult.result.queryByText("Popover body")).toBeNil()
	end)
	ItFunction("uses a parent's controller as is: claims nothing, and the parent's close closes it", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), ActFunction (upval)
		local SetupResult = setup(false, true)
		local Parent = SetupResult.parent
		Callback1(SetupResult.result.getByTestId("trigger"))
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBe(Parent.key)
		ExpectFunction(SetupResult.result.getByText("Popover body")).toBeDefined()
		ActFunction(function()
			-- upvalues: Parent (copy)
			Parent.close()
		end)
		ExpectFunction(SetupResult.result.queryByText("Popover body")).toBeNil()
		ExpectFunction(SetupResult.parentChanges).toEqual({ false, true })
		ExpectFunction(SetupResult.changes).toEqual({})
	end)
	ItFunction("closes a parent's controller when it unmounts while open", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval)
		local SetupResult = setup(false, true)
		local Parent = SetupResult.parent
		Callback1(SetupResult.result.getByTestId("trigger"))
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBe(Parent.key)
		SetupResult.disposeViewModels()
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBeNil()
		ExpectFunction(SetupResult.parentChanges).toEqual({ false })
	end)
end)