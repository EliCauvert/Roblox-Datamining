local _ = script:FindFirstAncestor("AppShell").Parent

return function(p1)
	return {
		top = math.max(0, p1.top),
		bottom = math.max(0, p1.bottom)
	}
end