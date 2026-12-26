-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local _ = require(DataHydration.DataHydrationTypes)
local _ = require(DataHydration.creatorApiHttp)

return {
	ProductStatusType = {
		Inactive = 1,
		Active = 2,
		ToBeActivated = 3,
		ToBeDeactivated = 4,
		ToBeDeleted = 5,
		Deleted = 6,
		OffSale = 7
	},
	DeveloperSubscriptionProductType = { Consumable = 1, Currency = 2, Durable = 3 },
	CurrencyType = { Robux = 1, Fiat = 2 }
}