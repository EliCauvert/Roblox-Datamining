-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarMainStackNavigationActionModule = require(script:FindFirstAncestor("AvatarExperienceNavigation").Enums.AvatarMainStackNavigationAction)

return function(RouteNames)
	-- upvalues: AvatarMainStackNavigationActionModule (copy)
	return {
		type = AvatarMainStackNavigationActionModule.ClearScreens,
		routeNames = RouteNames
	}
end