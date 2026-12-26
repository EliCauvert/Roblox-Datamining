-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("CatalogNetworking").Parent.Parent
local CreateGetItemAndBundleDetailsModule = require(script.networkRequests.createGetItemAndBundleDetails)
local _ = require(script.Types)
local FFlagSocialEnableProfileInspectAndBuy = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuy

return {
	config = function(p1)
		-- upvalues: CreateGetItemAndBundleDetailsModule (copy)
		return {
			GetItemAndBundleDetails = CreateGetItemAndBundleDetailsModule(p1)
		}
	end,
	PurchaseDetailsStore = if FFlagSocialEnableProfileInspectAndBuy then require(script.stores.PurchaseDetailsStore) else nil,
	CollectibleProductIdStore = if FFlagSocialEnableProfileInspectAndBuy then require(script.stores.CollectibleProductIdStore) else nil,
	BundleOwnershipStore = if FFlagSocialEnableProfileInspectAndBuy then require(script.stores.BundleOwnershipStore) else nil,
	ItemDetailsStore = if FFlagSocialEnableProfileInspectAndBuy then require(script.stores.ItemDetailsStore) else nil,
	["jest.config"] = script["jest.config"]
}