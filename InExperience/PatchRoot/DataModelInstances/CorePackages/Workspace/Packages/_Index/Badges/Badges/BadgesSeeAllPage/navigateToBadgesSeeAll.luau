-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Badges = script:FindFirstAncestor("Badges")
local Parent = Badges.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiLoadTimer = require(Parent.SduiSharedUtilities).SduiLoadTimer
local FetchBadgesSeeAllPageIfNeededModule = require(Badges.BadgesSeeAllPage.fetchBadgesSeeAllPageIfNeeded)

return function(p1, UniverseId)
	-- upvalues: SduiLoadTimer (copy), AppPage (copy), FetchBadgesSeeAllPageIfNeededModule (copy)
	local LoadTimer = SduiLoadTimer.createLoadTimer(AppPage.BadgesSeeAll)
	LoadTimer.start("navigate")
	p1.navigate(AppPage.BadgesSeeAll, {
		universeId = UniverseId,
		pageTimer = LoadTimer,
		url = FetchBadgesSeeAllPageIfNeededModule(UniverseId, LoadTimer)
	})
end