-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script:FindFirstAncestor("AvatarWorkshop").Navigation.NavigationTypes)

return function(p1)
	return p1.state.routes[p1.state.index]
end