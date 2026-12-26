-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.types)

local function getCurrentNavigationState(Route)
	-- upvalues: getCurrentNavigationState (copy)
	if Route.routes and Route.index then
		return getCurrentNavigationState(Route.routes[Route.index])
	else
		return Route
	end
end

return getCurrentNavigationState