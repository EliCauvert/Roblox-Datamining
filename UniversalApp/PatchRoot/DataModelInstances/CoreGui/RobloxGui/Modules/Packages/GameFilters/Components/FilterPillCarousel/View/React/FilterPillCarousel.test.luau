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
local FilterPillCarouselModule = require(Parent.GameFilters.Components.FilterPillCarousel)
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

local function filterModel(FilterDisplayName)
	return {
		defaultOptionId = "default",
		selectedOptionId = "a",
		selectedOptionDisplayName = "A",
		filterId = FilterDisplayName,
		filterType = FilterDisplayName,
		filterDisplayName = FilterDisplayName,
		filterOptions = {
			{ optionId = "a", optionDisplayName = "A" },
			{ optionId = "b", optionDisplayName = "B" }
		}
	}
end

DescribeFunction("FilterPillCarousel first frame", function()
	-- upvalues: ItFunction (copy), List (copy), SignalsModule (copy), filterModel (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), Callback (copy), InstallFunction (copy), AwaitFontsPreloadedModule (copy), CreateViewModelParentModule (copy), FilterPillCarouselModule (copy), Jest (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	ItFunction("draws the row where it ends up, from one filter to two, at every width", function()
		-- upvalues: List (upval), SignalsModule (upval), filterModel (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), Callback (upval), InstallFunction (upval), AwaitFontsPreloadedModule (upval), CreateViewModelParentModule (upval), FilterPillCarouselModule (upval), Jest (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Signal, Signal2 = SignalsModule.createSignal({ (filterModel("a")) })
		local Callback1 = nil
		ExpectFunction(FindLayoutShiftModule(function(X)
			-- upvalues: Callback1 (ref), Callback (upval), InstallFunction (upval), AwaitFontsPreloadedModule (upval), Signal2 (copy), filterModel (upval), CreateViewModelParentModule (upval), List (upval), FilterPillCarouselModule (upval), SignalsModule (upval), Signal (copy), Jest (upval), ScreenGui (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
			if Callback1 ~= nil then
				Callback1()
				Callback1 = nil
			end
			local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(X, 600) })
			InstallFunction()
			AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
			Signal2({ (filterModel("a")) })
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			
			local function disposeAll()
				-- upvalues: ViewModelParentModule2 (copy), CallbackResult2 (copy)
				ViewModelParentModule2()
				CallbackResult2.destroy()
			end
			
			Callback1 = disposeAll
			table.insert(List, disposeAll)
			local Child = ViewModelParentModule.createChild(FilterPillCarouselModule.definition, SignalsModule.createComputed(function(p1)
				-- upvalues: Signal (upval), Jest (upval)
				return {
					title = "Filters",
					sortIndex = 1,
					filters = Signal(p1),
					onFilterApplied = Jest.fn(),
					containerRef = { current = nil },
					sendImpressions = Jest.fn(),
					sendFilterClick = Jest.fn()
				}
			end))
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(X, 200)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Carousel = TypedReactModule.createElement(FilterPillCarouselModule.react(), { viewModel = Child(false) })
			}), { container = Frame })
			
			return Frame
		end, {
			widths = { 500, 1200 },
			act = ReactTestingLibraryModule.act,
			states = {
				{
					name = "a second filter",
					apply = function()
						-- upvalues: Signal2 (copy), filterModel (upval)
						Signal2({ filterModel("a"), (filterModel("b")) })
					end
				}
			}
		})).toEqual({})
	end)
end)
DescribeFunction("FilterPillCarousel header and order", function()
	-- upvalues: List (copy), Callback (copy), InstallFunction (copy), AwaitFontsPreloadedModule (copy), CreateViewModelParentModule (copy), filterModel (copy), FilterPillCarouselModule (copy), SignalsModule (copy), Jest (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function mount(Title, SortIndex, p1)
		-- upvalues: List (upval), Callback (upval), InstallFunction (upval), AwaitFontsPreloadedModule (upval), CreateViewModelParentModule (upval), filterModel (upval), FilterPillCarouselModule (upval), SignalsModule (upval), Jest (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(500, 600) })
		InstallFunction()
		AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, function()
			-- upvalues: ViewModelParentModule2 (copy), CallbackResult2 (copy)
			ViewModelParentModule2()
			CallbackResult2.destroy()
		end)
		local Filters = {}
		
		for i = 1, p1 or 2 do
			table.insert(Filters, (filterModel(`f{i}`)))
		end
		local Child = ViewModelParentModule.createChild(FilterPillCarouselModule.definition, SignalsModule.createComputed(function()
			-- upvalues: Title (copy), Filters (copy), SortIndex (copy), Jest (upval)
			return {
				title = Title,
				filters = Filters,
				sortIndex = SortIndex,
				onFilterApplied = Jest.fn(),
				containerRef = { current = nil },
				sendImpressions = Jest.fn(),
				sendFilterClick = Jest.fn()
			}
		end))
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(500, 200)
		Frame.BackgroundTransparency = 1
		Frame.Parent = ScreenGui
		
		return Frame, ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Carousel = TypedReactModule.createElement(FilterPillCarouselModule.react(), { viewModel = Child(false) })
		}), { container = Frame }), Child(false)
	end
	
	ItFunction("draws the title above the pills", function()
		-- upvalues: mount (copy), ExpectFunction (upval)
		local _, Filters2 = mount("Filters", 1)
		ExpectFunction(Filters2.queryByText("Filters")).never.toBeNil()
	end)
	ItFunction("places the row at its sort index in the parent's list", function()
		-- upvalues: mount (copy), ExpectFunction (upval)
		local _, _, MountResult3 = mount(nil, 7)
		ExpectFunction(MountResult3.carousel(false).LayoutOrder(false)).toBe(7)
	end)
	ItFunction("orders the pills by their index in the filters", function()
		-- upvalues: mount (copy), ExpectFunction (upval)
		local _, MountResult2 = mount(nil, 1, 12)
		local GameFilterPillControl = MountResult2.queryAllByTestId("--game-filter-pill--control")
		ExpectFunction(#GameFilterPillControl).toBe(12)
		local List = {}
		
		for _, Frame in GameFilterPillControl do
			table.insert(List, Frame.LayoutOrder)
		end
		table.sort(List)
		
		for i = 1, 12 do
			ExpectFunction(List[i]).toBe(i)
		end
	end)
end)