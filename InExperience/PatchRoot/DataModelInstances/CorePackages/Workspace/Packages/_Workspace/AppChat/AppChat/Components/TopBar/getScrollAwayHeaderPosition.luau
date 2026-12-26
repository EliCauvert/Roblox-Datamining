-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppNavBarModule = require(Parent.AppNavBar)
local _ = require(Parent.React)
local VisibilityControl = AppNavBarModule.VisibilityControl
local FFlagAppIaScrollAway = require(Parent.SharedFlags).FFlagAppIaScrollAway

return function(p1, p2)
	-- upvalues: FFlagAppIaScrollAway (copy), AppNavBarModule (copy), VisibilityControl (copy)
	if FFlagAppIaScrollAway and not p2 and AppNavBarModule.getScrollAwayEnabled() then
		return VisibilityControl.getHeaderBinding():map(function(A: number): UDim2
			-- upvalues: p1 (copy)
			return UDim2.new(0, 0, 0, (A - 1) * (p1 + 36))
		end)
	else
		return nil
	end
end