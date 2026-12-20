local ChartsSortDetail = script:FindFirstAncestor("ChartsSortDetail")
local Parent = ChartsSortDetail.Parent
local RefreshFunction = require(Parent.Games.gamesListSorts).refresh
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local ChartsSortDetailPageExtensionsModule = require(ChartsSortDetail.ChartsSortDetailPageExtensions)

return function(p1)
	-- upvalues: Parent (copy), ChartsSortDetailPageExtensionsModule (copy), GetSduiClientPageScopeModule (copy), RefreshFunction (copy)
	p1.whileAttached(function(p2)
		-- upvalues: Parent (upval), p1 (copy), ChartsSortDetailPageExtensionsModule (upval), GetSduiClientPageScopeModule (upval)
		p2.effect(function(p3)
			-- upvalues: Parent (upval), p1 (upval), ChartsSortDetailPageExtensionsModule (upval), GetSduiClientPageScopeModule (upval)
			local RouteParametersResult = p1.routeParameters(p3)
			GetSduiClientPageScopeModule(ChartsSortDetailPageExtensionsModule.dataKey(RouteParametersResult)).set(require(Parent.DiscoverySdui.Charts.chartsScopeFields).SelectedSortId, RouteParametersResult.sortId)
		end)
	end)
	RefreshFunction()
	
	return {}
end