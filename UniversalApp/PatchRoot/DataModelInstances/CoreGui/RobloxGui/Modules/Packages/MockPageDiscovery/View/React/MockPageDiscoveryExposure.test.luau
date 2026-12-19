local MockPageDiscovery = script:FindFirstAncestor("MockPageDiscovery")
local Parent = MockPageDiscovery.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local MockPageDiscoveryExperimentsModule = require(MockPageDiscovery.Generated.MockPageDiscoveryExperiments)
local CreateEntryViewModel = require(MockPageDiscovery.MockPageDiscoveryPage).createEntryViewModel
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEach)
local Callback = TestEntriesModule(AfterEach)
DescribeFunction("MockPageDiscovery route.exposures", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), MockPageDiscoveryExperimentsModule (copy), ExpectFunction (copy), Callback (copy), CreateEntryViewModel (copy)
	ItFunction("logs the declared layer once per route entry", function()
		-- upvalues: Callback1 (upval), MockPageDiscoveryExperimentsModule (upval), ExpectFunction (upval), Callback (upval), CreateEntryViewModel (upval)
		local CallbackResult = Callback1()
		local config = {
			layer = MockPageDiscoveryExperimentsModule.Mount.layer,
			kind = MockPageDiscoveryExperimentsModule.Mount.kind
		}
		ExpectFunction(CallbackResult.recorded.exposures).toEqual({})
		Callback({ createEntryViewModel = CreateEntryViewModel })
		ExpectFunction(CallbackResult.recorded.exposures).toEqual({ config })
		Callback({ createEntryViewModel = CreateEntryViewModel })
		ExpectFunction(CallbackResult.recorded.exposures).toEqual({ config, config })
	end)
end)