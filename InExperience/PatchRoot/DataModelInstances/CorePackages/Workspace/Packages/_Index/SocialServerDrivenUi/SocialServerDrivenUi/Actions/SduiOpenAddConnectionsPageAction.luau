local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local _ = require(Parent.SduiCoreSystem)

return function(_, _, p1, _)
	-- upvalues: AppPage (copy)
	p1.dependencies.getNavigation().navigate(AppPage.CoHubAddConnections)
end