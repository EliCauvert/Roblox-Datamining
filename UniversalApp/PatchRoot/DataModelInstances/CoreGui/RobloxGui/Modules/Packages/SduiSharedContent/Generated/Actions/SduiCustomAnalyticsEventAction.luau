local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local _ = SduiSharedContent.Parent
local CustomAnalyticsEventModule = require(SduiSharedContent.Actions.customAnalyticsEvent)
local Tbl = {}
table.freeze(Tbl)

return {
	skipDefaultActionReport = true,
	handler = function(p1, p2, p3, p4)
		-- upvalues: Tbl (copy), CustomAnalyticsEventModule (copy)
		return CustomAnalyticsEventModule.handle(p1 and p1.actionParams or Tbl, p2, p3, p4, p1)
	end
}