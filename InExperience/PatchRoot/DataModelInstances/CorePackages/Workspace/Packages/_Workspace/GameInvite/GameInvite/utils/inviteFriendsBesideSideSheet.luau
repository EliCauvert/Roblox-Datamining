-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("GameInvite").Parent
local _ = require(Parent.Signals)

local function getInviteFriendsIntegrationId() --[[ Line: 8 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Parent (copy)
	return require(Parent.InExperienceSideSheetStore.Constants).IntegrationIds.InviteFriends
end

local function getSideSheetStore()
	-- upvalues: Parent (copy)
	return require(Parent.InExperienceSideSheetStore.GetSideSheetStore)(false)
end

return {
	getInviteFriendsAreaBesideSideSheet = function(p1)
		-- upvalues: Parent (copy), getInviteFriendsIntegrationId (copy)
		return require(Parent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)(getInviteFriendsIntegrationId(), p1)
	end,
	isInviteFriendsClaimedBesideSideSheet = function(): boolean
		-- upvalues: Parent (copy), getInviteFriendsIntegrationId (copy)
		return require(Parent.InExperienceSideSheetStore.GetSideSheetStore)(false).getWindowShownBesideSideSheet(false) == getInviteFriendsIntegrationId()
	end,
	releaseInviteFriendsBesideSideSheet = function()
		-- upvalues: Parent (copy), getInviteFriendsIntegrationId (copy)
		local InviteClosed = require(Parent.InExperienceSideSheetStore.AnalyticsConstants).Source.InviteClosed
		require(Parent.InExperienceSideSheetStore.releaseWindowBesideSideSheet)(getInviteFriendsIntegrationId(), InviteClosed)
	end,
	dropInviteFriendsClaimBesideSideSheet = function()
		-- upvalues: Parent (copy), getInviteFriendsIntegrationId (copy)
		if require(Parent.InExperienceSideSheetStore.GetSideSheetStore)(false).getWindowShownBesideSideSheet(false) == getInviteFriendsIntegrationId() then
			require(Parent.InExperienceSideSheetStore.GetSideSheetStore)(false).setWindowShownBesideSideSheet(nil)
		end
	end
}