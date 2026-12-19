return {
	x = function(p1)
		local Support = p1.regions.support
		
		return if Support == nil then 0 elseif p1.variant == "splitLeft" then Support.x + Support.width else Support.x
	end,
	widthAfterDrag = function(p1, p2)
		local Support = p1.regions.support
		local Width = if Support then Support.width else 0
		
		return if p1.variant == "splitLeft" then Width + p2 else Width - p2
	end
}