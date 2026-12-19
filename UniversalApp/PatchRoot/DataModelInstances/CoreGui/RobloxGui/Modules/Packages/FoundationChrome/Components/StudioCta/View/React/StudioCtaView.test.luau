local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local StudioCtaModule = require(Parent.FoundationChrome.Components.StudioCta)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ReactResult = StudioCtaModule.react()
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)
DescribeFunction("StudioCtaView first frame", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), List (copy), CreateViewModelParentModule (copy), StudioCtaModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), WaitForLayoutModule (copy), ExpectFunction (copy)
	ItFunction("centers the logo in the rail on the first frame", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), List (upval), CreateViewModelParentModule (upval), StudioCtaModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval), WaitForLayoutModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(1200, 800) })
		InstallTestEnvironmentModule()
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(72, 800)
		Frame.BackgroundTransparency = 1
		Frame.Parent = ScreenGui
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
			Slot = TypedReactModule.createElement(FoundationModule.View, {
				tag = "auto-y",
				testId = "slot",
				Position = UDim2.fromOffset(12, 0),
				Size = UDim2.new(0, 48, 0, 0)
			}, {
				Item = TypedReactModule.createElement(ReactResult, {
					viewModel = ViewModelParentModule.createChild(StudioCtaModule.definition, function()
						return {}
					end)(false)
				})
			})
		}), { container = Frame })
		WaitForLayoutModule(Frame)
		local StudioCtaByTestId = RenderResult.getByTestId("studio-cta")
		ExpectFunction(StudioCtaByTestId.AbsolutePosition.X - Frame.AbsolutePosition.X + StudioCtaByTestId.AbsoluteSize.X / 2).toBe(36)
	end)
end)