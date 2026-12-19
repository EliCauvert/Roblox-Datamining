local MarketplaceItems = script:FindFirstAncestor("MarketplaceItems")
local Parent = MarketplaceItems.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local MarketplaceBundleDataStoreModule = require(MarketplaceItems.Generated.DataStores.MarketplaceBundleDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("MarketplaceBundle normalize", function()
	-- upvalues: ItFunction (copy), MarketplaceBundleDataStoreModule (copy), Callback (copy), ExpectFunction (copy)
	ItFunction("camelCases nested keys on getNormalized and leaves the raw entry as written", function()
		-- upvalues: MarketplaceBundleDataStoreModule (upval), Callback (upval), ExpectFunction (upval)
		local NewMarketplaceBundleDataStore = MarketplaceBundleDataStoreModule.create(Callback())
		NewMarketplaceBundleDataStore.update("bundle1", {
			id = "bundle1",
			taxonomy = {
				{ taxonomy_id = "hats", taxonomy_name = "Hats" },
				{ taxonomyId = "shirts", taxonomyName = "Shirts" }
			},
			bundledItems = { { id = "1", asset_type = "Hat", type = "Asset" } }
		})
		local DataResult = NewMarketplaceBundleDataStore.getNormalized("bundle1").data(false)
		ExpectFunction(DataResult.taxonomy).toEqual({
			{ taxonomyId = "hats", taxonomyName = "Hats" },
			{ taxonomyId = "shirts", taxonomyName = "Shirts" }
		})
		ExpectFunction(DataResult.bundledItems).toEqual({ { id = "1", assetType = "Hat", type = "Asset" } })
		local DataResult1 = NewMarketplaceBundleDataStore.get("bundle1").data(false)
		ExpectFunction(DataResult1.taxonomy[1]).toEqual({ taxonomy_id = "hats", taxonomy_name = "Hats" })
		ExpectFunction(DataResult1.bundledItems[1].asset_type).toBe("Hat")
		NewMarketplaceBundleDataStore.dispose()
	end)
end)