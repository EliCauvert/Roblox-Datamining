local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback1 = nil
Jest.mock(Parent.GameFilters.Components.FilterPillCarousel, function()
	-- upvalues: Callback1 (ref)
	return {
		definition = {
			name = "FilterPillCarouselStub",
			viewModel = function(p1)
				-- upvalues: Callback1 (upval)
				Callback1 = function()
					-- upvalues: p1 (copy)
					return p1.inputs(false)
				end
				
				return {}
			end
		}
	}
end)
local FilterPillsCarouselModule = require(Components.FilterPillsCarousel)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function groups()
	return {
		{
			filterId = "f",
			filterType = "t",
			displayName = "F",
			defaultOptionId = "a",
			options = {
				{ optionId = "a", displayName = "A" },
				{ optionId = "b", displayName = "B" }
			}
		}
	}
end

DescribeFunction("FilterPillsCarousel ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), groups (copy), FilterPillsCarouselModule (copy), Jest (copy), Callback1 (ref), ExpectFunction (copy), CountOwnNodesModule (copy)
	ItFunction("SHOULD keep a pick across detach and attach, and reset it for a new filterGroups table", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), groups (upval), FilterPillsCarouselModule (upval), Jest (upval), Callback1 (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = Signal })
		local Signal1, Signal2_1 = SignalsModule.createSignal((groups()))
		ViewModelParentModule.createChild(FilterPillsCarouselModule.definition, function(p1)
			-- upvalues: Signal1 (copy), Jest (upval)
			return {
				filterGroups = Signal1(p1),
				onFilterApplied = Jest.fn(),
				analyticsContext = {},
				sduiContext = {
					appPage = "Charts",
					dataUpdatedTimestamp = 0,
					dependencies = {
						logger = {
							reportError = function() end,
							reportCounter = function() end
						}
					}
				}
			}
		end)()
		
		local function _()
			-- upvalues: Callback1 (upval)
			return Callback1().filters[1].selectedOptionId
		end
		
		ExpectFunction(Callback1().filters[1].selectedOptionId).toBe("a")
		Callback1().onFilterApplied("t", "b")
		ExpectFunction(Callback1().filters[1].selectedOptionId).toBe("b")
		Signal2(false)
		Signal2(true)
		ExpectFunction(Callback1().filters[1].selectedOptionId).toBe("b")
		Signal2_1((groups()))
		ExpectFunction(Callback1().filters[1].selectedOptionId).toBe("a")
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD build the component's own nodes", function()
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), CreateViewModelParentModule (upval), FilterPillsCarouselModule (upval), groups (upval), Jest (upval), ExpectFunction (upval)
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), CreateViewModelParentModule (upval), FilterPillsCarouselModule (upval), groups (upval), Jest (upval)
			Callback()
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			local Copy = table.clone(FilterPillsCarouselModule.definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), groups (upval), Jest (upval), ViewModelParentModule2 (copy)
				ViewModelParentModule.createChild(Copy, function()
					-- upvalues: groups (upval), Jest (upval)
					return {
						filterGroups = groups(),
						onFilterApplied = Jest.fn(),
						analyticsContext = {},
						sduiContext = {
							appPage = "Charts",
							dataUpdatedTimestamp = 0,
							dependencies = {
								logger = {
									reportError = function() end,
									reportCounter = function() end
								}
							}
						}
					}
				end)()
				ViewModelParentModule2()
			end
		end)
		ExpectFunction(CountOwnNodesModuleResult.signals).toBeLessThanOrEqual(1)
		ExpectFunction(CountOwnNodesModuleResult.computeds).toBeLessThanOrEqual(2)
		ExpectFunction(CountOwnNodesModuleResult.effects).toBeLessThanOrEqual(1)
	end)
end)