-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagLuaAppDevStoreSeeAllForceRefreshOnNavigate = require(Parent.SharedFlags).FFlagLuaAppDevStoreSeeAllForceRefreshOnNavigate
local SduiLoadTimer = require(Parent.SduiSharedUtilities).SduiLoadTimer
local FetchDevStoreSeeAllPageIfNeededModule = require(ExperienceStoreServerDrivenUi.Api.fetchDevStoreSeeAllPageIfNeeded)

return function(p1, UniverseId)
	-- upvalues: SduiLoadTimer (copy), AppPage (copy), FFlagLuaAppDevStoreSeeAllForceRefreshOnNavigate (copy), FetchDevStoreSeeAllPageIfNeededModule (copy)
	local LoadTimer = SduiLoadTimer.createLoadTimer(AppPage.DevStoreSeeAll)
	LoadTimer.start("navigate")
	p1.navigate(AppPage.DevStoreSeeAll, {
		universeId = UniverseId,
		pageTimer = LoadTimer,
		url = FetchDevStoreSeeAllPageIfNeededModule(UniverseId, LoadTimer, if FFlagLuaAppDevStoreSeeAllForceRefreshOnNavigate then true else nil)
	})
end