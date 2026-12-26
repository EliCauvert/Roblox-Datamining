-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarScreenPropertiesModule = require(script:FindFirstAncestor("AvatarExperienceNavigation").AvatarRoute.AvatarScreenProperties)

return function(p1)
	-- upvalues: AvatarScreenPropertiesModule (copy)
	if not p1 then
		return nil
	end
	local v1 = p1
	while v1 and v1.routes do
		local Route = v1.routes[v1.index]
		
		if Route == nil or not AvatarScreenPropertiesModule[Route.routeName] then break end
		v1 = Route
	end
	return v1
end