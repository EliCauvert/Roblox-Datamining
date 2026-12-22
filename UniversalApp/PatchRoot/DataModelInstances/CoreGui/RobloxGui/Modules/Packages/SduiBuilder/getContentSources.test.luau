local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetContentSourcesModule = require(SduiBuilder.getContentSources)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("content sources", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetContentSourcesModule (copy), ExpectFunction (copy)
	ItFunction("reads a source by kind, lists hydration writers, and starts empty per host", function()
		-- upvalues: Callback (upval), GetContentSourcesModule (upval), ExpectFunction (upval)
		Callback()
		local t = {}
		local ContentSources = GetContentSourcesModule.getContentSources()
		ContentSources.register("policy", {
			kind = "client",
			read = function(Entry, _): string
				return `policy {Entry[2]}`
			end
		})
		ContentSources.register("marketplaceCatalogSort", {
			kind = "hydration",
			hydrationKey = "catalogSort",
			read = function(_, _)
				return nil
			end,
			write = function(MarketplaceCatalogSort)
				-- upvalues: t (copy)
				t.marketplaceCatalogSort = MarketplaceCatalogSort
			end
		})
		local PolicyClientSource = GetContentSourcesModule.getClientSource("policy")
		ExpectFunction(PolicyClientSource and PolicyClientSource.read({ "policy", "SearchBar" }, false)).toBe("policy SearchBar")
		ExpectFunction(GetContentSourcesModule.getHydrationSource("policy")).toBeNil()
		ExpectFunction(GetContentSourcesModule.getClientSource("marketplaceCatalogSort")).toBeNil()
		ExpectFunction(GetContentSourcesModule.getHydrationSource("missing")).toBeNil()
		local List = {}
		GetContentSourcesModule.forEachHydrationWriter(function(p1, Callback: (any) -> ())
			-- upvalues: List (copy)
			table.insert(List, p1)
			Callback({ count = 1 })
		end)
		ExpectFunction(List).toEqual({ "catalogSort" })
		ExpectFunction(t.marketplaceCatalogSort).toEqual({ count = 1 })
		Callback()
		ExpectFunction(GetContentSourcesModule.getClientSource("policy")).toBeNil()
	end)
end)