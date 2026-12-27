local Parent = script:FindFirstAncestor("AppChat").Parent
local AppNavBarModule = require(Parent.AppNavBar)
local _ = require(Parent.React)
local VisibilityControl = AppNavBarModule.VisibilityControl
local FFlagAppIaScrollAway = require(Parent.SharedFlags).FFlagAppIaScrollAway

return function(p1, p2)
	-- upvalues: FFlagAppIaScrollAway (copy), AppNavBarModule (copy), VisibilityControl (copy)
	return if FFlagAppIaScrollAway and not p2 and AppNavBarModule.getScrollAwayEnabled() then VisibilityControl.getHeaderBinding():map(function(p3: number): UDim2
		-- upvalues: p1 (copy)
		return UDim2.new(0, 0, 0, (p3 - 1) * (p1 + 36))
	end) else nil
end