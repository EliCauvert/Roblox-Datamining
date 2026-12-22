local Parent = script:FindFirstAncestor("ServerConfiguredEvents").Parent

return function(p1, p2, p3, p4, p5, p6)
	-- upvalues: Parent (copy)
	return require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder).buildAndValidateCollectionAnalyticsData(p5, p1.ancestorAnalyticsData, p1.analyticsData, p2, p3, p4, nil, p2, p6)
end