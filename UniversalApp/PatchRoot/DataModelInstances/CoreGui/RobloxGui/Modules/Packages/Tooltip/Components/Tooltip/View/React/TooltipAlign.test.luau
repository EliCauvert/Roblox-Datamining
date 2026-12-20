local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactRobloxModule = require(Parent.ReactRoblox)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TooltipModule = require(Parent.Tooltip.Components.Tooltip)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local ToggleModule = require(Parent.Tooltip.toggle)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ReactResult = TooltipModule.react()
local UseStyleSheetFunction = TypedFoundationHooksReactModule.useStyleSheet
local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home" },
	pages = { AppLayoutsModule.page("Details") }
})

local function OverlayStyleLink(p1)
	-- upvalues: UseStyleSheetFunction (copy), ReactRobloxModule (copy), TypedReactModule (copy)
	return ReactRobloxModule.createPortal(TypedReactModule.createElement("StyleLink", { StyleSheet = UseStyleSheetFunction() }), p1.overlay)
end

local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function openCentres(p1)
	-- upvalues: Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), List (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), TooltipModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), OverlayStyleLink (copy), ReactResult (copy), ToggleModule (copy), WaitUntilModule (copy)
	local _, CallbackResult2 = Callback({ viewport = Vector2.new(800, 800) })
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
	InstallTestEnvironmentModule()
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(800, 800)
	Frame.BackgroundTransparency = 1
	Frame.Parent = ScreenGui
	local Frame1 = Instance.new("Frame")
	Frame1.Size = UDim2.fromOffset(40, 40)
	Frame1.Position = UDim2.fromOffset(380, 100)
	Frame1.BackgroundTransparency = 1
	Frame1.Parent = Frame
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ tethered = AppShellModule.tethered })
	table.insert(List, ViewModelParentModule2)
	local v1 = nil
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
		OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLink, { overlay = Frame }),
		Tooltip = TypedReactModule.createElement(ReactResult, {
			viewModel = ViewModelParentModule.createChild(TooltipModule.definition, function()
				-- upvalues: p1 (copy)
				return p1
			end)(),
			children = TypedReactModule.createElement("Frame", {
				Size = UDim2.fromOffset(40, 40),
				ref = function(p2)
					-- upvalues: v1 (ref)
					if p2 then
						v1 = p2
					end
				end
			})
		})
	}), { container = Frame1, baseElement = Frame })
	ReactTestingLibraryModule.act(function()
		-- upvalues: ToggleModule (upval), v1 (ref)
		ToggleModule(v1, nil)
	end)
	WaitUntilModule(function(): boolean
		-- upvalues: RenderResult (copy)
		local ATitleThatMakesTheTooltipWiderThanItsAnchor = RenderResult.queryByText("A title that makes the tooltip wider than its anchor")
		
		return ATitleThatMakesTheTooltipWiderThanItsAnchor ~= nil and ATitleThatMakesTheTooltipWiderThanItsAnchor.AbsoluteSize.X > 0
	end, "tooltip title laid out")
	local ATitleThatMakesTheTooltipWiderThanItsAnchorByText = RenderResult.getByText("A title that makes the tooltip wider than its anchor")
	local Frame2 = v1
	local NewX = ATitleThatMakesTheTooltipWiderThanItsAnchorByText.AbsolutePosition.X + ATitleThatMakesTheTooltipWiderThanItsAnchorByText.AbsoluteSize.X / 2
	local NewX1 = Frame2.AbsolutePosition.X + Frame2.AbsoluteSize.X / 2
	ReactTestingLibraryModule.cleanup()
	
	return NewX, NewX1
end

DescribeFunction("Tooltip align", function()
	-- upvalues: ItFunction (copy), openCentres (copy), ExpectFunction (copy)
	ItFunction("SHOULD draw the tooltip from the anchor's start, middle or end as named, and from its start by default", function()
		-- upvalues: openCentres (upval), ExpectFunction (upval)
		local OpenCentresResult, OpenCentresResult2 = openCentres({
			title = "A title that makes the tooltip wider than its anchor",
			side = "Bottom",
			align = "Start"
		})
		local OpenCentresResult1 = openCentres({
			title = "A title that makes the tooltip wider than its anchor",
			side = "Bottom",
			align = "Center"
		})
		local OpenCentresResult3 = openCentres({
			title = "A title that makes the tooltip wider than its anchor",
			side = "Bottom",
			align = "End"
		})
		local OpenCentresResult4 = openCentres({
			title = "A title that makes the tooltip wider than its anchor",
			side = "Bottom"
		})
		ExpectFunction(OpenCentresResult).toBeGreaterThan(OpenCentresResult1)
		ExpectFunction(OpenCentresResult1).toBeGreaterThan(OpenCentresResult3)
		ExpectFunction((math.abs(OpenCentresResult1 - OpenCentresResult2))).toBeLessThan(1)
		ExpectFunction(OpenCentresResult4).toBe(OpenCentresResult)
	end)
end)