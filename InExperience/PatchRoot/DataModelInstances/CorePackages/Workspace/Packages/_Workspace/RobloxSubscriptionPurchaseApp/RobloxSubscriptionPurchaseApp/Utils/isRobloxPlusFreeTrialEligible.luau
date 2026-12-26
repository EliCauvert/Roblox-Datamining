-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local _ = require(RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionProducts)
local IsRobloxSubscriptionProductFreeTrialModule = require(RobloxSubscriptionPurchaseApp.Utils.isRobloxSubscriptionProductFreeTrial)

return function(Entry)
	-- upvalues: IsRobloxSubscriptionProductFreeTrialModule (copy)
	if type(Entry) == "table" and Entry[1] ~= nil then
		return IsRobloxSubscriptionProductFreeTrialModule(Entry[1])
	else
		return false
	end
end