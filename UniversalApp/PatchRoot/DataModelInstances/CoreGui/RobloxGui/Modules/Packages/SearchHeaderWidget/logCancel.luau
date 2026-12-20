local SearchAnalyticsModule = require(script.Parent.SearchAnalytics)

return function()
	-- upvalues: SearchAnalyticsModule (copy)
	SearchAnalyticsModule.logSearch("cancel")
end