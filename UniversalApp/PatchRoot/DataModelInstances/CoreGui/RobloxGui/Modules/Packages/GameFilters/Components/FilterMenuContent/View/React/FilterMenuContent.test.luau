local Parent = script:FindFirstAncestor("GameFilters").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local FilterMenuContentModule = require(Parent.GameFilters.Components.FilterMenuContent)
local ReactResult = FilterMenuContentModule.react()
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local list = {
	{ optionId = "first", optionDisplayName = "First option" },
	{ optionId = "second", optionDisplayName = "Second option" }
}
DescribeFunction("FilterMenuContent", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), list (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), Callback (copy), InstallFunction (copy), AwaitFontsPreloadedModule (copy), CreateViewModelParentModule (copy), FilterMenuContentModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy)
	ItFunction("SHOULD draw the menu where it ends up on the first frame, at every width, and when the options change", function()
		-- upvalues: SignalsModule (upval), list (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), Callback (upval), InstallFunction (upval), AwaitFontsPreloadedModule (upval), CreateViewModelParentModule (upval), FilterMenuContentModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Signal, Signal2 = SignalsModule.createSignal(list)
		local List = {}
		ExpectFunction(FindLayoutShiftModule(function(X)
			-- upvalues: Callback (upval), InstallFunction (upval), AwaitFontsPreloadedModule (upval), Signal2 (copy), list (upval), CreateViewModelParentModule (upval), List (copy), FilterMenuContentModule (upval), SignalsModule (upval), Signal (copy), ScreenGui (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval)
			local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(X, 800) })
			InstallFunction()
			AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
			Signal2(list)
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(List, ViewModelParentModule2)
			local Child = ViewModelParentModule.createChild(FilterMenuContentModule.definition, SignalsModule.createComputed(function()
				-- upvalues: Signal (upval)
				return {
					title = "Filter",
					selectedOptionId = "first",
					isApplyEnabled = false,
					options = Signal(),
					onSelectedOptionChanged = function() end,
					onApply = function() end,
					onClose = function() end
				}
			end))
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(X, 800)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Menu = TypedReactModule.createElement(ReactResult, { viewModel = Child(false) })
			}), { container = Frame })
			
			return Frame
		end, {
			widths = { 500, 1200 },
			act = ReactTestingLibraryModule.act,
			states = {
				{
					name = "an option added",
					apply = function()
						-- upvalues: Signal2 (copy), list (upval)
						Signal2({
							list[1],
							list[2],
							{ optionId = "third", optionDisplayName = "Third option" }
						})
					end
				}
			}
		})).toEqual({})
		
		for _, value in List do
			value()
		end
		ScreenGui:Destroy()
	end)
end)