local SocialSdui = script:FindFirstAncestor("SocialSdui")
local _ = SocialSdui.Parent
local HideProfileCompletionModule = require(SocialSdui.Actions.hideProfileCompletion)
local Tbl = {}
table.freeze(Tbl)

return {
	handler = function(p1, p2, p3, p4)
		-- upvalues: Tbl (copy), HideProfileCompletionModule (copy)
		return HideProfileCompletionModule.handle(p1 and p1.actionParams or Tbl, p2, p3, p4, p1)
	end
}