-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local ReactModule = require(Parent.React)
local UseJoinUserInExperienceFunction = require(Parent.SocialExperienceJoin).useJoinUserInExperience
local DataHydrationModule = require(Parent.DataHydration)
local UseCTAForRowModule = require(SocialTabsPage.Hooks.useCTAForRow)
local _ = require(SocialTabsPage.Common.Types)
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local Data = {
	lastLocation = "",
	userPresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType.Offline
}

return ReactModule.memo(function(p1)
	-- upvalues: UseGetPresenceByUserIdFunction (copy), Data (copy), UseJoinUserInExperienceFunction (copy), UseCTAForRowModule (copy)
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(p1.entity.id) or Data
	local UserPresenceType = UseGetPresenceByUserIdResult.userPresenceType
	local UseJoinUserInExperienceResult = UseJoinUserInExperienceFunction(p1.entity.id, { presence = UseGetPresenceByUserIdResult })
	
	return p1.createRow({
		presence = UserPresenceType,
		primaryCta = UseCTAForRowModule(p1.ctaResult, p1.actionHandlers, p1.entity.id, UseJoinUserInExperienceResult)
	})
end)