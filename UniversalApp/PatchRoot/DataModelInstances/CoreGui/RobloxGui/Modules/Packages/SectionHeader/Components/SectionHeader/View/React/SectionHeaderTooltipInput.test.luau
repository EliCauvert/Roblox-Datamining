local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SectionHeaderModule = require(Parent.SectionHeader.Components.SectionHeader)
local SignalsModule = require(Parent.Signals)
local ToggleModule = require(Parent.Tooltip.toggle)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local VirtualInputManager = game:GetService("VirtualInputManager")
local ShellTestStructureModuleResult = ShellTestStructureModule({ bar = { "Home" } })
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), VirtualInputManager (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
	VirtualInputManager:SendMouseMoveEvent(0, 0, game)
end)

local function _(p1, p2, p3)
	-- upvalues: WaitUntilModule (copy)
	WaitUntilModule(function(): boolean
		-- upvalues: p1 (copy), p2 (copy), p3 (copy)
		return p1.result.queryByTestId(p2) ~= nil == p3
	end, `{p2} {if p3 then "rendered" else "removed"}`)
end

local function mount(p4, X)
	-- upvalues: Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), SectionHeaderModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), WaitUntilModule (copy)
	local _, CallbackResult2 = Callback(if X then { viewport = Vector2.new(X, 800) } else nil)
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	InstallTestEnvironmentModule({})
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(X or 800, 600)
	Frame.BackgroundTransparency = 1
	Frame.Parent = ScreenGui
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = AppShellModule.tethered })
	table.insert(List, function()
		-- upvalues: ViewModelParentModule2 (copy), AppShellModule (copy), CallbackResult2 (copy), ScreenGui (copy)
		ViewModelParentModule2()
		AppShellModule.destroy()
		CallbackResult2.destroy()
		ScreenGui:Destroy()
	end)
	local Signal, Signal2 = SignalsModule.createSignal(p4)
	local Child = ViewModelParentModule.createChild(SectionHeaderModule.definition, Signal)
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
		Header = TypedReactModule.createElement(SectionHeaderModule.react(), { viewModel = Child(false) })
	}), { container = Frame })
	local config = {
		result = RenderResult,
		viewModel = Child(false),
		setInputs = Signal2,
		holder = Frame
	}
	WaitUntilModule(function(): boolean
		-- upvalues: RenderResult (copy), p4 (copy)
		return RenderResult.queryByText(p4.titleText) ~= nil
	end, "header rendered")
	
	return config
end

local _ = function(Frame: Frame)
	return Frame.AbsolutePosition.X + Frame.AbsoluteSize.X / 2, Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y / 2
end

local function waitOpenAfterDelay(ViewModel)
	-- upvalues: WaitUntilModule (copy), GetRuntimeHostFunction (copy), ExpectFunction (copy)
	WaitUntilModule(function(): boolean
		-- upvalues: ViewModel (copy)
		return ViewModel.infoTooltip(false) ~= nil
	end, "info tooltip built")
	local RuntimeHost = GetRuntimeHostFunction()
	RuntimeHost.advance(0.19)
	ExpectFunction(ViewModel.infoTooltip(false).isOpen(false)).toBe(false)
	RuntimeHost.advance(0.02)
	WaitUntilModule(function()
		-- upvalues: ViewModel (copy)
		return ViewModel.infoTooltip(false).isOpen(false)
	end, "info tooltip isOpen true")
end

local _ = function(p4, p5)
	-- upvalues: WaitUntilModule (copy)
	WaitUntilModule(function(): boolean
		-- upvalues: p4 (copy), p5 (copy)
		local InfoTooltipResult = p4.infoTooltip(false)
		
		return InfoTooltipResult ~= nil and InfoTooltipResult.isOpen(false) == p5
	end, `info tooltip isOpen {p5}`)
end

DescribeFunction("SectionHeader info tooltip input", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy), VirtualInputManager (copy), waitOpenAfterDelay (copy), WaitUntilModule (copy), ActFunction (copy), ToggleModule (copy), FindLayoutShiftModule (copy)
	ItFunction("builds and opens the tooltip on the first real hover of the info button, and closes it on leave", function()
		-- upvalues: mount (upval), ExpectFunction (upval), VirtualInputManager (upval), waitOpenAfterDelay (upval), WaitUntilModule (upval)
		local MountResult = mount({ titleText = "Title", infoText = "Info" })
		local InfoIconButtonByTestId = MountResult.result.getByTestId("--info-icon-button")
		ExpectFunction(MountResult.viewModel.infoTooltip(false)).toBeNil()
		VirtualInputManager:SendMouseMoveEvent(InfoIconButtonByTestId.AbsolutePosition.X + InfoIconButtonByTestId.AbsoluteSize.X / 2, InfoIconButtonByTestId.AbsolutePosition.Y + InfoIconButtonByTestId.AbsoluteSize.Y / 2, game)
		waitOpenAfterDelay(MountResult.viewModel)
		VirtualInputManager:SendMouseMoveEvent(0, 0, game)
		local ViewModel = MountResult.viewModel
		local IsOpen = false
		WaitUntilModule(function(): boolean
			-- upvalues: ViewModel (copy), IsOpen (copy)
			local InfoTooltipResult = ViewModel.infoTooltip(false)
			
			return InfoTooltipResult ~= nil and InfoTooltipResult.isOpen(false) == IsOpen
		end, `info tooltip isOpen {false}`)
	end)
	ItFunction("opens on a real hover for an info text set after the mount", function()
		-- upvalues: mount (upval), ExpectFunction (upval), ActFunction (upval), WaitUntilModule (upval), VirtualInputManager (upval), waitOpenAfterDelay (upval)
		local MountResult = mount({ titleText = "Title" })
		ExpectFunction(MountResult.result.queryByTestId("--info-icon-button")).toBeNil()
		ActFunction(function()
			-- upvalues: MountResult (copy)
			MountResult.setInputs({ titleText = "Title", infoText = "Late info" })
		end)
		local v1 = "--info-icon-button"
		local v2 = true
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult (copy), v1 (copy), v2 (copy)
			return MountResult.result.queryByTestId(v1) ~= nil == v2
		end, "--info-icon-button rendered")
		local InfoIconButtonByTestId = MountResult.result.getByTestId("--info-icon-button")
		ExpectFunction(MountResult.viewModel.infoTooltip(false)).toBeNil()
		VirtualInputManager:SendMouseMoveEvent(InfoIconButtonByTestId.AbsolutePosition.X + InfoIconButtonByTestId.AbsoluteSize.X / 2, InfoIconButtonByTestId.AbsolutePosition.Y + InfoIconButtonByTestId.AbsoluteSize.Y / 2, game)
		waitOpenAfterDelay(MountResult.viewModel)
	end)
	ItFunction("releases the tooltip when the info button unmounts, and builds it anew on the next use", function()
		-- upvalues: mount (upval), ActFunction (upval), ToggleModule (upval), ExpectFunction (upval), WaitUntilModule (upval)
		local MountResult = mount({ titleText = "Title", infoText = "Info" })
		ActFunction(function()
			-- upvalues: ToggleModule (upval), MountResult (copy)
			ToggleModule(MountResult.result.getByTestId("--info-icon-button"), nil)
		end)
		local InfoTooltipResult = MountResult.viewModel.infoTooltip(false)
		ExpectFunction(InfoTooltipResult).never.toBeNil()
		ActFunction(function()
			-- upvalues: MountResult (copy)
			MountResult.setInputs({ titleText = "Title" })
		end)
		local v1 = "--info-icon-button"
		local v2 = false
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult (copy), v1 (copy), v2 (copy)
			return MountResult.result.queryByTestId(v1) ~= nil == v2
		end, "--info-icon-button removed")
		ExpectFunction(MountResult.result.queryByTestId("--info-icon-button")).toBeNil()
		ExpectFunction(MountResult.viewModel.infoTooltip(false)).toBeNil()
		ActFunction(function()
			-- upvalues: MountResult (copy)
			MountResult.setInputs({ titleText = "Title", infoText = "Info again" })
		end)
		local v3 = "--info-icon-button"
		local v4 = true
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult (copy), v3 (copy), v4 (copy)
			return MountResult.result.queryByTestId(v3) ~= nil == v4
		end, "--info-icon-button rendered")
		ActFunction(function()
			-- upvalues: ToggleModule (upval), MountResult (copy)
			ToggleModule(MountResult.result.getByTestId("--info-icon-button"), nil)
		end)
		local InfoTooltipResult1 = MountResult.viewModel.infoTooltip(false)
		ExpectFunction(InfoTooltipResult1).never.toBeNil()
		ExpectFunction(InfoTooltipResult1).never.toBe(InfoTooltipResult)
		ExpectFunction(InfoTooltipResult1.isOpen(false)).toBe(true)
	end)
	ItFunction("draws the open tooltip's body below the button, its first frame its settled frame at every width", function()
		-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), mount (upval), ActFunction (upval), ToggleModule (upval), WaitUntilModule (upval)
		ExpectFunction(FindLayoutShiftModule(function(p4)
			-- upvalues: mount (upval), ActFunction (upval), ToggleModule (upval), WaitUntilModule (upval), ExpectFunction (upval)
			local MountResult = mount({
				titleText = "Title",
				infoText = "Some info text for the tooltip body"
			}, p4)
			local InfoIconButtonByTestId = MountResult.result.getByTestId("--info-icon-button")
			ActFunction(function()
				-- upvalues: ToggleModule (upval), InfoIconButtonByTestId (copy)
				ToggleModule(InfoIconButtonByTestId, nil)
			end)
			WaitUntilModule(function(): boolean
				-- upvalues: MountResult (copy)
				local SomeInfoTextForTheTooltipBody = MountResult.result.queryByText("Some info text for the tooltip body")
				
				return SomeInfoTextForTheTooltipBody ~= nil and SomeInfoTextForTheTooltipBody.AbsoluteSize.Y > 0
			end, "tooltip body laid out")
			ExpectFunction(MountResult.result.getByText("Some info text for the tooltip body").AbsolutePosition.Y).toBeGreaterThanOrEqual(InfoIconButtonByTestId.AbsolutePosition.Y + InfoIconButtonByTestId.AbsoluteSize.Y)
			
			return MountResult.holder
		end, { widths = { 500, 1200 }, act = ActFunction })).toEqual({})
	end)
end)