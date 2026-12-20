local Parent = script:FindFirstAncestor("MarginFixture").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local MenuItemsModule = require(Parent.MarginFixture.menuItems)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local Callback = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
local Registry = ShellTestStructureModuleResult.registry
local List = {}

local function withChildren(Tbl, Tethered, EntryKey)
	-- upvalues: CreateViewModelParentModule (copy), List (copy), CreateChildrenModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = Tethered, entryKey = EntryKey })
	table.insert(List, ViewModelParentModule2)
	local ChildrenModule = CreateChildrenModule(ViewModelParentModule)
	local Copy = if Tbl then table.clone(Tbl) else {}
	Copy.popover = ChildrenModule.popover(false)
	Copy.menu = ChildrenModule.menu(false)
	
	return Copy
end

DescribeFunction("MarginFixture", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), List (copy), ItFunction (copy), Callback1 (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy), withChildren (copy), Callback (copy), ExpectFunction (copy), DescribeFunction (copy), CreateAppShellModule (copy), Registry (copy), ShellTestStructureModuleResult (copy), Callback2 (copy), ActFunction (copy), MenuItemsModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval), List (upval)
		ReactTestingLibraryModule.cleanup()
		
		for i = #List, 1, -1 do
			List[i]()
		end
		table.clear(List)
	end)
	ItFunction("fills the content width", function()
		-- upvalues: Callback1 (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), MarginFixtureModule (upval), withChildren (upval), Callback (upval), ExpectFunction (upval)
		Callback1(nil)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Content = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(320, 600) }, {
				Fixture = TypedReactModule.createElement(MarginFixtureModule, (withChildren()))
			})
		}))
		local MarginFixtureFrameByTestId = RenderResult.getByTestId("MarginFixtureFrame")
		Callback(function()
			-- upvalues: ExpectFunction (upval), MarginFixtureFrameByTestId (copy)
			ExpectFunction(MarginFixtureFrameByTestId.AbsoluteSize.X).toBe(320)
		end)
		ExpectFunction(RenderResult.getByText("Margin fixture")).toBeDefined()
		ExpectFunction(RenderResult.getByText("Focus target 1")).toBeDefined()
		ExpectFunction(RenderResult.getByText("Focus target 2")).toBeDefined()
		ExpectFunction(RenderResult.getByText("Text input")).toBeDefined()
		ExpectFunction(RenderResult.queryByText("Multi-line text")).toBeNull()
	end)
	ItFunction("adds the multi-line field when textArea is true", function()
		-- upvalues: Callback1 (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), MarginFixtureModule (upval), withChildren (upval), ExpectFunction (upval)
		Callback1(nil)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Content = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(320, 600) }, {
				Fixture = TypedReactModule.createElement(MarginFixtureModule, (withChildren({ textArea = true })))
			})
		}))
		ExpectFunction(RenderResult.getByText("Text input")).toBeDefined()
		ExpectFunction(RenderResult.getByText("Multi-line text")).toBeDefined()
	end)
	ItFunction("renders no focus-target buttons when focusTargets is false", function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), MarginFixtureModule (upval), ExpectFunction (upval)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Content = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(320, 600) }, {
				Fixture = TypedReactModule.createElement(MarginFixtureModule, { focusTargets = false })
			})
		}))
		ExpectFunction(RenderResult.getByText("Margin fixture")).toBeDefined()
		ExpectFunction(RenderResult.queryByText("Focus target 1")).toBeNull()
		ExpectFunction(RenderResult.queryByText("Focus target 2")).toBeNull()
		ExpectFunction(RenderResult.queryByText("Text input")).toBeNull()
	end)
	DescribeFunction("inline controls", function()
		-- upvalues: AfterEachFunction (upval), Callback1 (upval), CreateAppShellModule (upval), Registry (upval), ShellTestStructureModuleResult (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), MarginFixtureModule (upval), withChildren (upval), ItFunction (upval), ExpectFunction (upval), Callback2 (upval), ActFunction (upval), MenuItemsModule (upval)
		local List = {}
		AfterEachFunction(function()
			-- upvalues: List (copy)
			for i = #List, 1, -1 do
				List[i]()
			end
			table.clear(List)
		end)
		
		local function setup(p1)
			-- upvalues: Callback1 (upval), CreateAppShellModule (upval), Registry (upval), ShellTestStructureModuleResult (upval), ReactTestingLibraryModule (upval), List (copy), TypedReactModule (upval), FoundationModule (upval), MarginFixtureModule (upval), withChildren (upval)
			local _, CallbackResult2 = Callback1(nil)
			local AppShellModule = CreateAppShellModule({
				registry = Registry,
				navigationStructure = ShellTestStructureModuleResult.structure,
				display = CallbackResult2
			})
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(800, 600)
			Frame.Parent = ReactTestingLibraryModule.document
			table.insert(List, function()
				-- upvalues: Frame (copy), AppShellModule (copy), CallbackResult2 (copy)
				Frame:Destroy()
				AppShellModule.destroy()
				CallbackResult2.destroy()
			end)
			
			return AppShellModule, (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
				Content = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(320, 600) }, {
					Fixture = TypedReactModule.createElement(MarginFixtureModule, (withChildren(p1, AppShellModule.tethered)))
				})
			})))
		end
		
		ItFunction("draws the overflow menu button, the popover trigger and the tooltip trigger", function()
			-- upvalues: setup (copy), ExpectFunction (upval)
			local _, SetupResult2 = setup()
			ExpectFunction(#SetupResult2.getAllByTestId("--foundation-icon-button")).toBe(2)
			ExpectFunction(SetupResult2.getByText("Open popover")).toBeDefined()
		end)
		ItFunction("omits all three with focusTargets = false", function()
			-- upvalues: setup (copy), ExpectFunction (upval)
			local _, SetupResult2 = setup({ focusTargets = false })
			ExpectFunction(SetupResult2.queryByTestId("--foundation-icon-button")).toBeNil()
			ExpectFunction(SetupResult2.queryByText("Open popover")).toBeNil()
		end)
		ItFunction("Back closes the fixture's open menu", function()
			-- upvalues: setup (copy), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
			local SetupResult, SetupResult2 = setup()
			
			for _, value in SetupResult2.getAllByTestId("--foundation-icon-button") do
				Callback2(value)
			end
			ExpectFunction(SetupResult.tethered.openKey(false)).never.toBeNil()
			ExpectFunction(#SetupResult2.getAllByTestId("--foundation-menu-item")).toBe(2)
			ActFunction(function()
				-- upvalues: ExpectFunction (upval), SetupResult (copy)
				ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
			end)
			ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		end)
		
		local function setupTwoEntries()
			-- upvalues: Callback1 (upval), CreateAppShellModule (upval), Registry (upval), ShellTestStructureModuleResult (upval), ReactTestingLibraryModule (upval), List (copy), TypedReactModule (upval), MarginFixtureModule (upval), withChildren (upval), FoundationModule (upval)
			local _, CallbackResult2 = Callback1(nil)
			local AppShellModule = CreateAppShellModule({
				registry = Registry,
				navigationStructure = ShellTestStructureModuleResult.structure,
				display = CallbackResult2
			})
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(800, 600)
			Frame.Parent = ReactTestingLibraryModule.document
			table.insert(List, function()
				-- upvalues: Frame (copy), AppShellModule (copy), CallbackResult2 (copy)
				Frame:Destroy()
				AppShellModule.destroy()
				CallbackResult2.destroy()
			end)
			
			local function entry(p1, EntryKey, Visible, ZIndex)
				-- upvalues: TypedReactModule (upval), MarginFixtureModule (upval), withChildren (upval), AppShellModule (copy)
				return TypedReactModule.createElement("Frame", {
					Visible = Visible,
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(320, 600),
					ZIndex = ZIndex,
					[TypedReactModule.Tag] = `data-testid=Entry-{p1}`
				}, {
					Fixture = TypedReactModule.createElement(MarginFixtureModule, (withChildren(nil, AppShellModule.tethered, EntryKey)))
				})
			end
			
			local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
				Below = entry("below", "below", false, 1),
				Top = entry("top", AppShellModule.tethered.topKey(false), true, 2)
			}))
			
			return AppShellModule, RenderResult, ReactTestingLibraryModule.within(Frame), ReactTestingLibraryModule.within(RenderResult.getByTestId("Entry-top"))
		end
		
		ItFunction("one press on the top page's fixture opens exactly one popover and one menu", function()
			-- upvalues: setupTwoEntries (copy), Callback2 (upval), ExpectFunction (upval), ActFunction (upval), MenuItemsModule (upval)
			local SetupTwoEntriesResult, _, SetupTwoEntriesResult3, SetupTwoEntriesResult4 = setupTwoEntries()
			Callback2(SetupTwoEntriesResult4.getByText("Open popover").Parent)
			ExpectFunction(#SetupTwoEntriesResult3.queryAllByText("Popover action")).toBe(1)
			local Parent = SetupTwoEntriesResult4.getByText("Open popover").Parent
			local PopoverActionByText = SetupTwoEntriesResult3.getByText("Popover action")
			ExpectFunction(math.abs(PopoverActionByText.AbsolutePosition.X - (Parent.AbsolutePosition.X + Parent.AbsoluteSize.X / 2)) < 1).toBe(true)
			ExpectFunction(math.abs(PopoverActionByText.AbsolutePosition.Y - (Parent.AbsolutePosition.Y + Parent.AbsoluteSize.Y) - 5) < 0.5).toBe(true)
			ActFunction(function()
				-- upvalues: ExpectFunction (upval), SetupTwoEntriesResult (copy)
				ExpectFunction(SetupTwoEntriesResult.commands.handleBackButton()).toBe(true)
			end)
			ExpectFunction(#SetupTwoEntriesResult3.queryAllByText("Popover action")).toBe(0)
			
			for _, value in SetupTwoEntriesResult4.getAllByTestId("--foundation-icon-button") do
				Callback2(value)
			end
			ExpectFunction(#SetupTwoEntriesResult3.queryAllByTestId("--foundation-menu-item")).toBe(#MenuItemsModule)
		end)
	end)
end)