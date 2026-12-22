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
local FilterPillModule = require(Parent.GameFilters.Components.FilterPill)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local InstallFunction = v1.install
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function _(FilterDisplayName, p1, p2)
	local FilterOptions = {
		{ optionId = "a", optionDisplayName = "A" },
		{ optionId = "b", optionDisplayName = "B" }
	}
	
	for i = 3, p2 or 2 do
		table.insert(FilterOptions, { optionId = `o{i}`, optionDisplayName = `Option {i}` })
	end
	return {
		defaultOptionId = "default",
		filterId = FilterDisplayName,
		filterType = FilterDisplayName,
		filterDisplayName = FilterDisplayName,
		selectedOptionId = p1 or "a",
		selectedOptionDisplayName = p1 or "A",
		filterOptions = FilterOptions
	}
end

DescribeFunction("FilterPill first frame", function()
	-- upvalues: ItFunction (copy), List (copy), SignalsModule (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), Callback (copy), InstallFunction (copy), AwaitFontsPreloadedModule (copy), CreateViewModelParentModule (copy), FilterPillModule (copy), Jest (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	ItFunction("draws the chip where it ends up, from one selection to another, at every width", function()
		-- upvalues: List (upval), SignalsModule (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), Callback (upval), InstallFunction (upval), AwaitFontsPreloadedModule (upval), CreateViewModelParentModule (upval), FilterPillModule (upval), Jest (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Signal, Signal2 = SignalsModule.createSignal({
			filterId = "one",
			filterType = "one",
			filterDisplayName = "one",
			defaultOptionId = "default",
			selectedOptionId = "a",
			selectedOptionDisplayName = "A",
			filterOptions = {
				{ optionId = "a", optionDisplayName = "A" },
				{ optionId = "b", optionDisplayName = "B" }
			}
		})
		ExpectFunction(FindLayoutShiftModule(function(X)
			-- upvalues: Callback (upval), InstallFunction (upval), AwaitFontsPreloadedModule (upval), Signal2 (copy), CreateViewModelParentModule (upval), List (upval), FilterPillModule (upval), SignalsModule (upval), Signal (copy), Jest (upval), ScreenGui (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
			local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(X, 600) })
			InstallFunction()
			AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
			Signal2({
				filterId = "one",
				filterType = "one",
				filterDisplayName = "one",
				defaultOptionId = "default",
				selectedOptionId = "a",
				selectedOptionDisplayName = "A",
				filterOptions = {
					{ optionId = "a", optionDisplayName = "A" },
					{ optionId = "b", optionDisplayName = "B" }
				}
			})
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(List, function()
				-- upvalues: ViewModelParentModule2 (copy), CallbackResult2 (copy)
				ViewModelParentModule2()
				CallbackResult2.destroy()
			end)
			local Child = ViewModelParentModule.createChild(FilterPillModule.definition, SignalsModule.createComputed(function(p3)
				-- upvalues: Signal (upval), Jest (upval)
				return {
					impressionsTag = "tag",
					index = 1,
					filter = Signal(p3),
					onFilterApplied = Jest.fn(),
					onChipChanged = Jest.fn(),
					sendFilterClick = Jest.fn()
				}
			end))
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(X, 200)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Pill = TypedReactModule.createElement(FilterPillModule.react(), { viewModel = Child(false) })
			}), { container = Frame })
			
			return Frame
		end, {
			widths = { 500, 1200 },
			act = ReactTestingLibraryModule.act,
			states = {
				{
					name = "another selection",
					cause = "userAction: the chip text changes with the selection",
					apply = function()
						-- upvalues: Signal2 (copy)
						Signal2({
							filterId = "one",
							filterType = "one",
							filterDisplayName = "one",
							defaultOptionId = "default",
							selectedOptionId = "b",
							selectedOptionDisplayName = "b",
							filterOptions = {
								{ optionId = "a", optionDisplayName = "A" },
								{ optionId = "b", optionDisplayName = "B" }
							}
						})
					end
				}
			}
		})).toEqual({})
	end)
end)