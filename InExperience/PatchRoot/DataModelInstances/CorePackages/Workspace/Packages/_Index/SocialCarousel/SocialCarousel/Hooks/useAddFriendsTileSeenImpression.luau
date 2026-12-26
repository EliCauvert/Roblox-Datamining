-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local ReactModule = require(Parent.React)
local NavigationModule = require(Parent.Navigation)
local RoactAppExperimentModule = require(Parent.RoactAppExperiment)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UnseenRequestsStore = require(Parent.DataHydration.FriendsRequests).UnseenRequestsStore
local UseNavigationFocusFunction = NavigationModule.useNavigationFocus
local UseSocialCarouselAnalyticsModule = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local GetBadgeAnalyticsFieldsModule = require(SocialCarousel.Analytics.getBadgeAnalyticsFields)
local FStringNewFriendRequestsBadgeLayer = require(Parent.SharedFlags).FStringNewFriendRequestsBadgeLayer
local FFlagSocialCarouselEnableNewFriendRequestsBadgeForAllModule = require(SocialCarousel.Flags.FFlagSocialCarouselEnableNewFriendRequestsBadgeForAll)

return function(AbsolutePosition)
	-- upvalues: UseSocialCarouselAnalyticsModule (copy), UseNavigationFocusFunction (copy), ReactModule (copy), FFlagSocialCarouselEnableNewFriendRequestsBadgeForAllModule (copy), RoactAppExperimentModule (copy), FStringNewFriendRequestsBadgeLayer (copy), UnseenRequestsStore (copy), UseSignalStateFunction (copy), GetBadgeAnalyticsFieldsModule (copy)
	local AddFriendsTileSeenFunction = UseSocialCarouselAnalyticsModule().addFriendsTileSeen
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseUserExperimentResult = nil
	UseUserExperimentResult = if FFlagSocialCarouselEnableNewFriendRequestsBadgeForAllModule then true else RoactAppExperimentModule.useUserExperiment({ FStringNewFriendRequestsBadgeLayer }, function(p1): boolean
		-- upvalues: FStringNewFriendRequestsBadgeLayer (upval)
		return (p1[FStringNewFriendRequestsBadgeLayer] or {}).showNewFriendRequestsBadge == true
	end)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UnseenRequestsStore (upval)
		return UnseenRequestsStore.get().getUnseenRequestCount()
	end, {})
	local UseSignalStateResult = UseSignalStateFunction(UseMemoResult.data)
	local IsReady = UseSignalStateFunction(UseMemoResult.status) == "Ready"
	local UseSignalStateResult1 = UseSignalStateResult or 0
	ReactModule.useEffect(function()
		-- upvalues: IsReady (copy), AbsolutePosition (copy), GetBadgeAnalyticsFieldsModule (upval), UseSignalStateResult1 (copy), UseUserExperimentResult (ref), UseRefResult (copy), UseRefResult1 (copy), UseNavigationFocusResult (copy), AddFriendsTileSeenFunction (copy)
		if not IsReady or AbsolutePosition == nil then return end
		local BadgeAnalyticsFieldsModule = GetBadgeAnalyticsFieldsModule(UseSignalStateResult1, UseUserExperimentResult)
		local Current = UseRefResult.current
		
		if Current == UseSignalStateResult1 and UseRefResult1.current == BadgeAnalyticsFieldsModule.badgeShown then return end
		if not UseNavigationFocusResult then return end
		if AddFriendsTileSeenFunction then
			AddFriendsTileSeenFunction({
				newRequestCount = BadgeAnalyticsFieldsModule.newRequestCount,
				previousCount = Current,
				trigger = if Current == nil then "initial" else "valueChanged",
				badgeEnabled = BadgeAnalyticsFieldsModule.badgeEnabled,
				badgeShown = BadgeAnalyticsFieldsModule.badgeShown,
				badgeCapped = BadgeAnalyticsFieldsModule.badgeCapped,
				absolutePosition = AbsolutePosition
			})
			UseRefResult.current = UseSignalStateResult1
			UseRefResult1.current = BadgeAnalyticsFieldsModule.badgeShown
		end
	end, {
		AbsolutePosition, UseNavigationFocusResult, UseSignalStateResult1,
		UseUserExperimentResult, IsReady, AddFriendsTileSeenFunction
	})
end