local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TooltipModule = require(Parent.Tooltip.Components.Tooltip)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactRobloxModule = require(Parent.ReactRoblox)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SignalsModule = require(Parent.Signals)
local ToggleModule = require(Parent.Tooltip.toggle)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ReactResult = TooltipModule.react()
local UseStyleSheetFunction = TypedFoundationHooksReactModule.useStyleSheet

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
DescribeFunction("Tooltip first frame", function()
	-- upvalues: ItFunction (copy), List (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), TooltipModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), OverlayStyleLink (copy), ReactResult (copy), ToggleModule (copy)
	ItFunction("draws the open tooltip's body where it ends up, at every width, for short and long text", function()
		-- upvalues: List (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), CreateViewModelParentModule (upval), TooltipModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), OverlayStyleLink (upval), ReactResult (upval), ToggleModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		
		for _, value in {
			{ title = "Short", text = "Body" },
			{
				title = "A long title A tooltip body long enough that it wraps at the width cap and is drawn over several lines on every screen.",
				text = "A tooltip body long enough that it wraps at the width cap and is drawn over several lines on every screen."
			}
		} do
			ExpectFunction(FindLayoutShiftModule(function(X: number)
				-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), ScreenGui (copy), CreateViewModelParentModule (upval), List (upval), TooltipModule (upval), SignalsModule (upval), value (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), OverlayStyleLink (upval), ReactResult (upval), ToggleModule (upval)
				Callback({ viewport = Vector2.new(X, 800) })
				InstallTestEnvironmentModule()
				local Frame = Instance.new("Frame")
				Frame.Size = UDim2.fromOffset(X, 800)
				Frame.BackgroundTransparency = 1
				Frame.Parent = ScreenGui
				local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
				table.insert(List, ViewModelParentModule2)
				local ViewModel = ViewModelParentModule.createChild(TooltipModule.definition, SignalsModule.createComputed(function()
					-- upvalues: value (upval)
					return { title = value.title, text = value.text }
				end))(false)
				local Frame1 = Instance.new("Frame")
				Frame1.Size = UDim2.fromOffset(40, 40)
				Frame1.Position = UDim2.fromOffset(X / 2, 100)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
					OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLink, { overlay = Frame }),
					Tooltip = TypedReactModule.createElement(ReactResult, {
						viewModel = ViewModel,
						children = TypedReactModule.createElement("Frame", {
							Size = UDim2.fromOffset(40, 40),
							Position = UDim2.fromOffset(X / 2, 100),
							ref = function(p1)
								-- upvalues: Frame1 (ref)
								if p1 then
									Frame1 = p1
								end
							end
						})
					})
				}), { container = Frame })
				ReactTestingLibraryModule.act(function()
					-- upvalues: ToggleModule (upval), Frame1 (ref)
					ToggleModule(Frame1, nil)
				end)
				
				return Frame
			end, {
				widths = { 500, 1200 },
				act = ReactTestingLibraryModule.act
			})).toEqual({})
		end
	end)
end)