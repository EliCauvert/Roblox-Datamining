-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local RobloxSubscriptionStoreModule = require(script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Store.RobloxSubscriptionStore)

return function()
	-- upvalues: RobloxSubscriptionStoreModule (copy)
	RobloxSubscriptionStoreModule.get().triggerUnmountUI()
	RobloxSubscriptionStoreModule.cleanup()
end