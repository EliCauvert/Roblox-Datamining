local VerificationUpsellSdui = script:FindFirstAncestor("VerificationUpsellSdui")
local _ = VerificationUpsellSdui.Parent
local OpenPhoneUpsellModalModule = require(VerificationUpsellSdui.Actions.openPhoneUpsellModal)
local Tbl = {}
table.freeze(Tbl)

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: Tbl (copy), OpenPhoneUpsellModalModule (copy)
		return OpenPhoneUpsellModalModule.handle(p1 and p1.actionParams or Tbl, p2, p3, p4, p1)
	end
}