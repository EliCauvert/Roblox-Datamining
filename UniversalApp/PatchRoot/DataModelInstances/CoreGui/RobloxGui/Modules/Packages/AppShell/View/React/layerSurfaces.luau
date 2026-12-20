local _ = script:FindFirstAncestor("AppShell").Parent

return {
	layerSurfaces = function(p1, p2)
		return if p2 == "app" then p1.appTransients else p1.transients
	end
}