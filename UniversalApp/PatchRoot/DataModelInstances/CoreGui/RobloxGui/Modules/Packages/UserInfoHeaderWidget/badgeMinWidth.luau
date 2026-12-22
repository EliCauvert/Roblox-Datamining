local WholePixelsModule = require(script:FindFirstAncestor("UserInfoHeaderWidget").Parent.LayoutCore.wholePixels)
local BadgeNameModule = require(script.Parent.badgeName)

return function(p1, p2)
	-- upvalues: BadgeNameModule (copy), WholePixelsModule (copy)
	if p1 == nil or BadgeNameModule(p1) == nil then
		return nil
	end
	local WholePixelsModuleResult = WholePixelsModule(p2.Gap.Small)
	local NewWholePixelsModuleResult = WholePixelsModule(p2.Size.Size_900) + WholePixelsModuleResult
	local NewWholePixelsModuleResult1 = WholePixelsModuleResult + WholePixelsModule(p2.Size.Size_400)
	
	if p1.isVerified then
		NewWholePixelsModuleResult += NewWholePixelsModuleResult1
	end
	if p1.hasRobloxSubscription then
		NewWholePixelsModuleResult += NewWholePixelsModuleResult1
	end
	return NewWholePixelsModuleResult
end