local Parent = script:FindFirstAncestor("SduiCollections").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local FilterPillsCarouselModule = require(Parent.SduiCollections.Components.FilterPillsCarousel)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function createSduiContext()
	return {
		appPage = "Charts",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = {
				reportError = function() end,
				reportCounter = function() end
			}
		}
	}
end

local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback = nil
AfterEachFunction(function()
	-- upvalues: Callback (ref), ReactTestingLibraryModule (copy)
	if Callback then
		Callback()
		Callback = nil
	end
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("FilterPillsCarousel", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), CreateViewModelParentModule (copy), Callback (ref), FilterPillsCarouselModule (copy), createSduiContext (copy), InstallFunction (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep an empty selectedOptionId as the selection, as lua-apps does", function()
		-- upvalues: Callback1 (upval), CreateViewModelParentModule (upval), Callback (upval), FilterPillsCarouselModule (upval), createSduiContext (upval), InstallFunction (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		Callback1({ viewport = Vector2.new(1200, 800) })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		Callback = ViewModelParentModule2
		local ViewModel = ViewModelParentModule.createChild(FilterPillsCarouselModule.definition, function()
			-- upvalues: createSduiContext (upval)
			return {
				filterGroups = {
					{
						filterId = "device",
						filterType = "device",
						displayName = "Device",
						defaultOptionId = "all",
						selectedOptionId = "",
						options = {
							{ optionId = "all", displayName = "All devices" },
							{ optionId = "phone", displayName = "Phone" }
						}
					}
				},
				sduiContext = createSduiContext(),
				analyticsContext = {}
			}
		end)()
		InstallFunction()
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Carousel = TypedReactModule.createElement(FilterPillsCarouselModule.react(), { viewModel = ViewModel })
		}))
		ExpectFunction(RenderResult.queryByText("chevron-large-down")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("All devices")).toBeNil()
	end)
end)