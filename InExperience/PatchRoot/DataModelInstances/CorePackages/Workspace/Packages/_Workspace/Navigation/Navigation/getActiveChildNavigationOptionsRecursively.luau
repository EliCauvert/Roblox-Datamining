-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.types)

return function(p1, p2)
	local State = p1.state
	local Router = p1.router
	local GetChildNavigationFunction = p1.getChildNavigation
	local Routes = State.routes
	local ScreenOptions = nil
	while Routes do
		local ChildNavigation = GetChildNavigationFunction(Routes[State.index].key)
		ScreenOptions = Router.getScreenOptions(ChildNavigation, p2)
		
		if not ChildNavigation then break end
		GetChildNavigationFunction = ChildNavigation.getChildNavigation
		State = ChildNavigation.state
		Routes = State.routes
		Router = ChildNavigation.router
	end
	return ScreenOptions
end