local SubscriptionPurchaseSdui = script:FindFirstAncestor("SubscriptionPurchaseSdui")
local _ = SubscriptionPurchaseSdui.Parent
local OpenFaeTrialUpsellModule = require(SubscriptionPurchaseSdui.Actions.openFaeTrialUpsell)
local Tbl = {}
table.freeze(Tbl)

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: Tbl (copy), OpenFaeTrialUpsellModule (copy)
		return OpenFaeTrialUpsellModule.handle(p1 and p1.actionParams or Tbl, p2, p3, p4, p1)
	end
}