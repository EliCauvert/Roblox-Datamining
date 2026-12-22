local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local _ = DiscoverySdui.Parent
local RefreshHomeModule = require(DiscoverySdui.Actions.refreshHome)
local Tbl = {}
table.freeze(Tbl)

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: Tbl (copy), RefreshHomeModule (copy)
		return RefreshHomeModule.handle(p1 and p1.actionParams or Tbl, p2, p3, p4, p1)
	end
}