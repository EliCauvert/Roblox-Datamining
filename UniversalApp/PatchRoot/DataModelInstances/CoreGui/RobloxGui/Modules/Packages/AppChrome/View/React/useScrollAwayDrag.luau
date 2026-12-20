local _ = script:FindFirstAncestor("AppChrome").Parent

return function(p1)
	return if p1 == nil then nil else { dragBy = p1.dragBy, release = p1.release }
end