-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("AvatarWorkshop").Navigation.NavigationTypes)

return function(p1)
	local Route = p1.routes[p1.index]
	while Route.routes and Route.index do
		Route = Route.routes[Route.index]
	end
	return Route
end