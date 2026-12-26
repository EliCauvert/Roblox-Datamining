-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local RoduxModule = require(CancelSubscriptionApp.Parent.Rodux)
local _ = require(CancelSubscriptionApp.Enums.ErrorStateEnum)

return RoduxModule.makeActionCreator("CancelSubscriptionFailed", function(ErrorState, SubscriptionId)
	return { errorState = ErrorState, subscriptionId = SubscriptionId }
end)