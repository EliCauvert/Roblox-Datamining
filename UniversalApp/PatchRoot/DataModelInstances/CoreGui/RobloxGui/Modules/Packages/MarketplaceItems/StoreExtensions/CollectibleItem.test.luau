local MarketplaceItems = script:FindFirstAncestor("MarketplaceItems")
local Parent = MarketplaceItems.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CollectibleItemDataStoreModule = require(MarketplaceItems.Generated.DataStores.CollectibleItemDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("CollectibleItem normalize", function()
	-- upvalues: ItFunction (copy), CollectibleItemDataStoreModule (copy), Callback (copy), ExpectFunction (copy)
	ItFunction("camelCases nested keys on getNormalized and leaves the raw entry as written", function()
		-- upvalues: CollectibleItemDataStoreModule (upval), Callback (upval), ExpectFunction (upval)
		local NewCollectibleItemDataStore = CollectibleItemDataStoreModule.create(Callback())
		NewCollectibleItemDataStore.update("item1", {
			id = "item1",
			creator = { id = "1", target_id = "2", has_verified_badge = true },
			experiences = { { id = "3", detail_page_link = "link" } }
		})
		local DataResult = NewCollectibleItemDataStore.getNormalized("item1").data(false)
		ExpectFunction(DataResult.creator).toEqual({ id = "1", targetId = "2", hasVerifiedBadge = true })
		ExpectFunction(DataResult.experiences).toEqual({ { id = "3", detailPageLink = "link" } })
		local DataResult1 = NewCollectibleItemDataStore.get("item1").data(false)
		ExpectFunction(DataResult1.creator.target_id).toBe("2")
		ExpectFunction(DataResult1.experiences[1].detail_page_link).toBe("link")
		NewCollectibleItemDataStore.dispose()
	end)
end)