local ShowSearchTabModule = require(script:FindFirstAncestor("SearchResultsPage").Parent.SearchResults.showSearchTab)

return function(p1)
	-- upvalues: ShowSearchTabModule (copy)
	p1.whileAttached(function()
		-- upvalues: p1 (copy), ShowSearchTabModule (upval)
		local RouteParametersResult = p1.routeParameters(false)
		ShowSearchTabModule("TopResults", RouteParametersResult.topResultsSearchUuid, RouteParametersResult.searchKeyword, RouteParametersResult.globalSessionId, RouteParametersResult.searchOriginPage)
	end)
	
	return {}
end