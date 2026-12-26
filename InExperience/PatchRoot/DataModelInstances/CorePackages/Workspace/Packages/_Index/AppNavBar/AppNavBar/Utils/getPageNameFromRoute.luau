-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.Navigation)
local NavigationRoduxModule = require(Parent.NavigationRodux)
local Map = {
	[NavigationRoduxModule.Constants.TempRnSwitchNavigatorName] = true
}

if require(Parent.SharedFlags).FFlagAppIaHomeSubTab then
	Map[NavigationRoduxModule.Constants.HomeContainerName] = true
end
return function(Route)
	-- upvalues: Map (copy)
	if not Route then
		return nil
	end
	local Route1 = Route
	while Map[Route1.routeName] and (Route1.routes and Route1.index) do
		Route1 = Route1.routes[Route1.index]
	end
	return Route1.routeName
end