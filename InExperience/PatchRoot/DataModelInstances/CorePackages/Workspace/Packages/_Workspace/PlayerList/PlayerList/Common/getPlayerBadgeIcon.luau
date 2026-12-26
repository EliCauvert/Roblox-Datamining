-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local BuilderIconModule = require(Parent.Common.builderIcon)
local SharedFlagsModule = require(Parent1.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlagsModule.FFlagEnableBlackbirdCheck
local FFlagHidePremiumIconography = SharedFlagsModule.FFlagHidePremiumIconography
local Map = {
	[Enum.FriendStatus.Friend] = BuilderIconModule("two-people", "Filled"),
	[Enum.FriendStatus.FriendRequestReceived] = BuilderIconModule("person-clock", "Filled")
}
local CircleSlash = BuilderIconModule("circle-slash")
local HammerCode = BuilderIconModule("hammer-code", "Filled")
local PersonCheck = BuilderIconModule("person-check", "Filled")
local Premium = BuilderIconModule("premium")

local function getSocialIcon(p1) --[[ Line: 20 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: CircleSlash (copy), Map (copy)
	return if p1 then if p1.isBlocked then CircleSlash else Map[p1.friendStatus] else nil
end

return function(p1, Player: Player, p2, p3)
	-- upvalues: CircleSlash (copy), Map (copy), HammerCode (copy), PersonCheck (copy), FFlagEnableBlackbirdCheck (copy), FFlagHidePremiumIconography (copy), Premium (copy), getSocialIcon (copy)
	if not p1 then
		return nil
	end
	local SocialIcon = getSocialIcon(p3)
	
	if SocialIcon then
		return SocialIcon
	end
	if p2 and p2.isPlaceOwner then
		return HammerCode
	end
	if p1.CustomPlayerIcons and p1.CustomPlayerIcons[Player.UserId] then
		return p1.CustomPlayerIcons[Player.UserId]
	end
	if p2 and p2.specialGroupIcon then
		return p2.specialGroupIcon
	end
	if p3 and p3.isFollowing then
		return PersonCheck
	end
	local IsMembershipTypeMatch = Player.MembershipType == Enum.MembershipType.Premium
	
	if FFlagEnableBlackbirdCheck then
		if game:GetEngineFeature("ReadHasRobloxSubscriptionLua") and Player.HasRobloxSubscription then
			return p1.SubscriptionIcon
		elseif not FFlagHidePremiumIconography and IsMembershipTypeMatch then
			return Premium
		end
	elseif IsMembershipTypeMatch then
		return Premium
	end
	return nil
end