local _ = require(script:FindFirstAncestor("AvatarWorkshop").Navigation.NavigationTypes)

return function(p1)
	local Route = p1.routes[p1.index]
	while Route.routes and Route.index do
		Route = Route.routes[Route.index]
	end
	return Route
end