local SocialSdui = script:FindFirstAncestor("SocialSdui")
local _ = SocialSdui.Parent
local RequestFriendshipModule = require(SocialSdui.Actions.requestFriendship)
local Tbl = {}
table.freeze(Tbl)

return {
	skipDefaultActionReport = true,
	handler = function(p1, p2, p3, p4)
		-- upvalues: Tbl (copy), RequestFriendshipModule (copy)
		return RequestFriendshipModule.handle(p1 and p1.actionParams or Tbl, p2, p3, p4, p1)
	end
}