local ChartsSortDetail = script:FindFirstAncestor("ChartsSortDetail")
local Parent = ChartsSortDetail.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local ChartsSortDetailPageExtensionsModule = require(ChartsSortDetail.ChartsSortDetailPageExtensions)
local ChartsSortDetailDefinitionModule = require(ChartsSortDetail.Generated.ChartsSortDetailDefinition)
local PreloadFunction = require(ChartsSortDetail.ChartsSortDetailPage).preload
assert(PreloadFunction ~= nil, "the sort detail route declares a preload")
local Callback = FakeRuntimeHostsModule(AfterEach)
DescribeFunction("ChartsSortDetail preload", function()
	-- upvalues: ItFunction (copy), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PreloadFunction (copy), ExpectFunction (copy), CreatePageFunction (copy), ChartsSortDetailDefinitionModule (copy), CreateSduiAdapterModule (copy), ChartsSortDetailPageExtensionsModule (copy)
	ItFunction("SHOULD send the request at navigate under the sort's page key", function()
		-- upvalues: Callback (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), PreloadFunction (upval), ExpectFunction (upval), CreatePageFunction (upval), ChartsSortDetailDefinitionModule (upval), CreateSduiAdapterModule (upval), ChartsSortDetailPageExtensionsModule (upval)
		local CallbackResult = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
		local Count = 0
		
		function CallbackResult.transport.request()
			-- upvalues: Count (ref)
			Count += 1
			
			return function() end
		end
		
		local RouteParameters = { sortId = "sort-a" }
		PreloadFunction({
			key = "entry-1",
			source = "navigate",
			at = CallbackResult.clock.now(),
			routeParameters = RouteParameters
		})
		ExpectFunction(Count).toBe(1)
		ExpectFunction(CreatePageFunction({
			definition = ChartsSortDetailDefinitionModule,
			adapter = CreateSduiAdapterModule(ChartsSortDetailDefinitionModule, ChartsSortDetailPageExtensionsModule, RouteParameters),
			key = ChartsSortDetailPageExtensionsModule.dataKey(RouteParameters)
		}).isInFlight()).toBe(true)
	end)
end)