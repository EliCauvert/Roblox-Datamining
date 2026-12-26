-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local PurchasableStateEnumModule = require(script.Parent.PurchasableStateEnum)

return {
	[PurchasableStateEnumModule.Unknown] = Enum.MarketplaceItemPurchaseStatus.SystemError,
	[PurchasableStateEnumModule.AlreadyOwned] = Enum.MarketplaceItemPurchaseStatus.AlreadyOwned,
	[PurchasableStateEnumModule.QuantityLimitExceeded] = Enum.MarketplaceItemPurchaseStatus.QuantityLimitExceeded,
	[PurchasableStateEnumModule.NotForSale] = Enum.MarketplaceItemPurchaseStatus.NotForSale,
	[PurchasableStateEnumModule.SoldOut] = Enum.MarketplaceItemPurchaseStatus.NotForSale
}