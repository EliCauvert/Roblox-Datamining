-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local CleanupSubscriptionFlowModule = require(RobloxSubscriptionPurchaseApp.Actions.cleanupSubscriptionFlow)

return function()
	-- upvalues: RobloxSubscriptionStoreModule (copy), CleanupSubscriptionFlowModule (copy)
	RobloxSubscriptionStoreModule.get().triggerOnBackButtonActivated()
	CleanupSubscriptionFlowModule()
end