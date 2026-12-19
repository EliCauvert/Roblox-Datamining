local RouteInfoOfFunction = require(script:FindFirstAncestor("SduiPage").Parent.SduiBuilder.sduiContextRouteInfo).routeInfoOf

return function(p1)
	-- upvalues: RouteInfoOfFunction (copy)
	return (RouteInfoOfFunction(p1))
end