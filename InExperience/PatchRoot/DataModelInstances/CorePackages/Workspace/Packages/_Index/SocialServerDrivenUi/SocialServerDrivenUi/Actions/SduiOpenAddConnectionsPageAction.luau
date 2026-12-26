-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local _ = require(Parent.SduiCoreSystem)

return function(_, _, p1, _)
	-- upvalues: AppPage (copy)
	p1.dependencies.getNavigation().navigate(AppPage.CoHubAddConnections)
end