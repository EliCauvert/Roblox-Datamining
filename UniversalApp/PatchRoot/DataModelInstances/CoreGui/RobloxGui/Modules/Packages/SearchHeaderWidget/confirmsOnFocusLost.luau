local _ = script:FindFirstAncestor("SearchHeaderWidget").Parent

return function(p1, p2): boolean
	return p1 and p2 ~= "Touch"
end