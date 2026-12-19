local _ = script:FindFirstAncestor("PageRuntime").Parent

return function(p1, p2)
	p1.inherited.ruleVersion(p2)
	
	return p1.rule
end