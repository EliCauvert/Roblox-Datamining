local HomeSubtabs = script:FindFirstAncestor("HomeSubtabs")
local Parent = HomeSubtabs.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeInputStoreMockModule = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeInputStoreMockModuleResult = FakeInputStoreMockModule(AfterEachFunction)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback1 = TestEntriesModule(AfterEachFunction)
DescribeFunction("HomeContainer subtab row cost", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), HomeSubtabs (copy), FakeInputStoreMockModuleResult (copy), Callback (copy), MeasureMountModule (copy), Callback1 (copy), SignalsModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD mount the row over two subtabs with the ViewSwitcher's own 97 reactive nodes", function()
		-- upvalues: HomeSubtabs (upval), FakeInputStoreMockModuleResult (upval), Callback (upval), MeasureMountModule (upval), Callback1 (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval)
		local HomeSubtabsPageModule = require(HomeSubtabs.HomeSubtabsPage)
		local v1 = nil
		
		for _ = 1, 2 do
			FakeInputStoreMockModuleResult.install()
			Callback()
			local MeasureMountModuleResult = MeasureMountModule(function()
				-- upvalues: Callback1 (upval), SignalsModule (upval), HomeSubtabsPageModule (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
				local list = {
					{ id = "a", route = "A", labelKey = "A" },
					{ id = "b", route = "B", labelKey = "B" }
				}
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
					Host = TypedReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						Size = UDim2.fromOffset(700, 100)
					}, {
						Row = TypedReactModule.createElement(assert(HomeSubtabsPageModule.subtabRow, "a container route has a subtab row").react(), {
							headerKey = Callback1({
								createEntryViewModel = function(p1, Tbl)
									-- upvalues: list (copy), SignalsModule (upval), HomeSubtabsPageModule (upval)
									local Copy = table.clone(Tbl)
									Copy.subtabs = {
										visible = function()
											-- upvalues: list (upval)
											return list
										end,
										selectedSubtab = SignalsModule.createSignal("A"),
										pressSubtab = function(_) end
									}
									
									return HomeSubtabsPageModule.createEntryViewModel(p1, Copy)
								end
							}).entry.key
						})
					})
				}))
				ReactTestingLibraryModule.act(function() end)
			end)
			MeasureMountModuleResult.stop()
			ReactTestingLibraryModule.cleanup()
			v1 = MeasureMountModuleResult
		end
		local TheLoopMeasuredAtLeastOnce = assert(v1, "the loop measured at least once")
		ExpectFunction(TheLoopMeasuredAtLeastOnce.renders.ViewSwitcherView).toBe(1)
		ExpectFunction(TheLoopMeasuredAtLeastOnce.nodes).toEqual({ signals = 45, computeds = 46, effects = 6 })
	end)
end)