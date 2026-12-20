local _ = script:FindFirstAncestor("DiscoverySdui").Parent

return function(p1)
	return if typeof(p1) == "string" then p1 else nil
end