-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RobloxSubscriptionStoreModule = require(script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Store.RobloxSubscriptionStore)

return function()
	-- upvalues: RobloxSubscriptionStoreModule (copy)
	local GetResult = RobloxSubscriptionStoreModule.get()
	GetResult.setPurchaseUIOptions({})
	GetResult.setPurchaseFlowOptions({})
	GetResult.setOnFlowComplete(nil)
	GetResult.setOnBackButtonActivated(nil)
	GetResult.setOnCtaOverride(nil)
end