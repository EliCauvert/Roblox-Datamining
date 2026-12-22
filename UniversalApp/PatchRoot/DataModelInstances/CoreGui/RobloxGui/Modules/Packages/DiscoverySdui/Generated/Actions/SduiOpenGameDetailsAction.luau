local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local _ = DiscoverySdui.Parent
local OpenGameDetailsModule = require(DiscoverySdui.Actions.openGameDetails)
local Tbl = {}
table.freeze(Tbl)

return {
	handler = function(p1, p2, p3, p4)
		-- upvalues: Tbl (copy), OpenGameDetailsModule (copy)
		return OpenGameDetailsModule.handle(p1 and p1.actionParams or Tbl, p2, p3, p4, p1)
	end
}