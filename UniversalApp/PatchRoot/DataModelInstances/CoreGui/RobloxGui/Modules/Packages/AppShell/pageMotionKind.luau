return function(p1): string
	local Motion = p1.motion
	
	return if Motion == nil or not p1.isNavigation or p1.isResizing or p1.isReducedMotion then "none" elseif Motion.kind == "lateral" then "fade" elseif Motion.kind == "sequential" then if p1.isWideLayout then "fade" elseif Motion.direction == "backward" then "backward" else "forward" else "none"
end