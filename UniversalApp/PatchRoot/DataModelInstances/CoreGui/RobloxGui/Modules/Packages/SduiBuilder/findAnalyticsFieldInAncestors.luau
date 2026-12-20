local _ = script:FindFirstAncestor("SduiBuilder")

return function(p1, p2, p3)
	return if p2 then if p2.analyticsData and p2.analyticsData[p1] ~= nil then p2.analyticsData[p1] elseif p2.ancestorAnalyticsData and p2.ancestorAnalyticsData[p1] ~= nil then p2.ancestorAnalyticsData[p1] elseif p3 == nil then nil else p3 else nil
end