local AvatarExperienceSdui = script:FindFirstAncestor("AvatarExperienceSdui")
local _ = AvatarExperienceSdui.Parent
local OpenMarketplaceModule = require(AvatarExperienceSdui.Actions.openMarketplace)
local Tbl = {}
table.freeze(Tbl)

return {
	handler = function(p1, p2, p3, p4)
		-- upvalues: Tbl (copy), OpenMarketplaceModule (copy)
		return OpenMarketplaceModule.handle(p1 and p1.actionParams or Tbl, p2, p3, p4, p1)
	end
}