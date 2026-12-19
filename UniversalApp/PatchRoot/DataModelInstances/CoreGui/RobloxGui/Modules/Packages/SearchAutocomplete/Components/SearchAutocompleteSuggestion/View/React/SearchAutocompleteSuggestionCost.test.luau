local SearchAutocomplete = script:FindFirstAncestor("SearchAutocomplete")
local Parent = SearchAutocomplete.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SearchAutocompleteSuggestionViewModule = require(SearchAutocomplete.Components.SearchAutocompleteSuggestion.View.React.SearchAutocompleteSuggestionView)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function mountRows(p1)
	-- upvalues: Callback (copy), TypedReactModule (copy), SearchAutocompleteSuggestionViewModule (copy), CountNodesModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	Callback({ localeTables = { ["en-us"] = {} } })
	local CreateElementFunction = TypedReactModule.createElement
	local Count = 0
	
	function TypedReactModule.createElement(...)
		-- upvalues: Count (ref), CreateElementFunction (copy)
		Count += 1
		
		return CreateElementFunction(...)
	end
	
	local Elements = {}
	
	for i = 1, p1 do
		Elements["Row" .. i] = TypedReactModule.createElement(SearchAutocompleteSuggestionViewModule, { isRich = false, title = "obby " .. i, layoutOrder = i })
	end
	TypedReactModule.createElement = CreateElementFunction
	
	return Count, (CountNodesModule(function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), Elements (copy)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Rows = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(500, 500) }, Elements)
		}))
	end))
end

DescribeFunction("SearchAutocompleteSuggestion cost", function()
	-- upvalues: ItFunction (copy), mountRows (copy), ExpectFunction (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	ItFunction("SHOULD make no reactive nodes per row and the same createElement count for every added row", function()
		-- upvalues: mountRows (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local MountRowsResult, MountRowsResult2 = mountRows(1)
		local MountRowsResult1, MountRowsResult2_1 = mountRows(3)
		local MountRowsResult3, MountRowsResult2_2 = mountRows(6)
		ExpectFunction(MountRowsResult2_1).toEqual(MountRowsResult2)
		ExpectFunction(MountRowsResult2_2).toEqual(MountRowsResult2)
		ExpectFunction((MountRowsResult1 - MountRowsResult) / 2).toBe((MountRowsResult3 - MountRowsResult1) / 3)
		AssertWithinCostModule(ParityCostsModule["search-autocomplete:modules/discovery/server-driven-ui/src/Content/SduiSearchAutocompleteSuggestion.lua"].mount, {
			signals = (MountRowsResult2_1.signals - MountRowsResult2.signals) / 2,
			effects = (MountRowsResult2_1.effects - MountRowsResult2.effects) / 2
		})
	end)
end)