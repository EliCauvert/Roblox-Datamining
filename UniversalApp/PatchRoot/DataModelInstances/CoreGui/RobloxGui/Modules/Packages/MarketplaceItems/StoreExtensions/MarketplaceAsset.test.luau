local MarketplaceItems = script:FindFirstAncestor("MarketplaceItems")
local Parent = MarketplaceItems.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local MarketplaceAssetDataStoreModule = require(MarketplaceItems.Generated.DataStores.MarketplaceAssetDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("MarketplaceAsset on an account switch", function()
	-- upvalues: ItFunction (copy), Callback (copy), MarketplaceAssetDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("drops the previous user's owned and purchasable fields", function()
		-- upvalues: Callback (upval), MarketplaceAssetDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local NewMarketplaceAssetDataStore = MarketplaceAssetDataStoreModule.create(CallbackResult)
		NewMarketplaceAssetDataStore.update("asset1", { id = "asset1", owned = true, isPurchasable = false })
		ExpectFunction(NewMarketplaceAssetDataStore.get("asset1").data(false).owned).toBe(true)
		CallbackResult.set.userId(2)
		local DataResult = NewMarketplaceAssetDataStore.get("asset1").data(false)
		ExpectFunction(DataResult == nil or DataResult.owned == nil).toBe(true)
		NewMarketplaceAssetDataStore.dispose()
	end)
end)