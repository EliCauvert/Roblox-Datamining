local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local ReactModule = require(Parent.React)
local RoactAppExperimentModule = require(Parent.RoactAppExperiment)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UnseenRequestsStore = require(Parent.DataHydration.FriendsRequests).UnseenRequestsStore
local FStringNewFriendRequestsBadgeLayer = require(Parent.SharedFlags).FStringNewFriendRequestsBadgeLayer
local FFlagSocialCarouselEnableNewFriendRequestsBadgeForAllModule = require(SocialCarousel.Flags.FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll)

return function()
	-- upvalues: FFlagSocialCarouselEnableNewFriendRequestsBadgeForAllModule (copy), RoactAppExperimentModule (copy), FStringNewFriendRequestsBadgeLayer (copy), ReactModule (copy), UnseenRequestsStore (copy), UseSignalStateFunction (copy)
	local UseSignalStateResult = UseSignalStateFunction(ReactModule.useMemo(function()
		-- upvalues: UnseenRequestsStore (upval)
		return UnseenRequestsStore.get().getUnseenRequestCount()
	end, {}).data) or 0
	local Text = tostring(UseSignalStateResult)
	
	return if (if FFlagSocialCarouselEnableNewFriendRequestsBadgeForAllModule then true else RoactAppExperimentModule.useUserExperiment({ FStringNewFriendRequestsBadgeLayer }, function(p1)
		-- upvalues: FStringNewFriendRequestsBadgeLayer (upval)
		return (p1[FStringNewFriendRequestsBadgeLayer] or {}).showNewFriendRequestsBadge
	end)) and UseSignalStateResult > 0 then Text else nil
end