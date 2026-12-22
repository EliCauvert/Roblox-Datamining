local ShowSearchTabModule = require(script:FindFirstAncestor("SearchGamesPage").Parent.SearchResults.showSearchTab)

return function(p1)
	-- upvalues: ShowSearchTabModule (copy)
	p1.whileAttached(function()
		-- upvalues: p1 (copy), ShowSearchTabModule (upval)
		local RouteParametersResult = p1.routeParameters(false)
		ShowSearchTabModule("Games", RouteParametersResult.gamesSearchUuid, RouteParametersResult.searchKeyword, RouteParametersResult.globalSessionId, RouteParametersResult.searchOriginPage)
	end)
	
	return {}
end