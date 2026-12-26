-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("GameDetail").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local _ = require(Parent.NavigationRodux)
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local HasPageInCurrentRouteFunction = require(Parent.DiscoveryRouting).hasPageInCurrentRoute

return function(SessionService, p1)
	-- upvalues: HasPageInCurrentRouteFunction (copy), AppPage (copy), SessionType (copy)
	if not SessionService or not p1 then return end
	if not HasPageInCurrentRouteFunction(p1, AppPage.GameDetail, true) and not HasPageInCurrentRouteFunction(p1, AppPage.ExperienceDetail, true) then
		SessionService:RemoveSession(SessionType.StructuralIdentifier.GameDetailSource)
	end
end