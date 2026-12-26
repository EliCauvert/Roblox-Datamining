-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local BuildSubscriptionPurchaseFlowPayloadModule = require(RobloxSubscriptionPurchaseApp.Utils.buildSubscriptionPurchaseFlowPayload)
local SendSubscriptionPurchaseFlowEventModule = require(RobloxSubscriptionPurchaseApp.Utils.sendSubscriptionPurchaseFlowEvent)

return function(p1, List)
	-- upvalues: BuildSubscriptionPurchaseFlowPayloadModule (copy), SendSubscriptionPurchaseFlowEventModule (copy)
	local SubscriptionPurchaseFlowPayloadModule = BuildSubscriptionPurchaseFlowPayloadModule(p1)
	
	if List then
		for i, Value in pairs(List) do
			SubscriptionPurchaseFlowPayloadModule[i] = Value
		end
	end
	SendSubscriptionPurchaseFlowEventModule(SubscriptionPurchaseFlowPayloadModule)
end