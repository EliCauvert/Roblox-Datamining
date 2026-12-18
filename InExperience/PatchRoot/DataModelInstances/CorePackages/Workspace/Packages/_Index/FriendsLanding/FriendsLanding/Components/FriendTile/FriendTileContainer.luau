local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local ReactModule = require(Parent.React)
local UserProfilesModule = require(Parent.UserProfiles)
local DashModule = require(Parent.Dash)
local DataHydrationModule = require(Parent.DataHydration)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local SignalsModule = require(Parent.Signals)
local FriendTileModule = require(script.Parent.FriendTile)
local FriendsLandingCtaConfigModule = require(FriendsLanding.Common.FriendsLandingCtaConfig)
local SocialCommonModule = require(Parent.SocialCommon)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local EnteredChatFromEntryPointFunction = SocialCommonModule.Actions.EnteredChatFromEntryPoint
local GetChatEntryConfigStoreFunction = SocialCommonModule.Stores.GetChatEntryConfigStore
local FFlagFriendsPageUserListEnabled = require(Parent.SharedFlags).FFlagFriendsPageUserListEnabled
local UseIsRobloxSubscriberFunction = UserProfilesModule.Hooks.useIsRobloxSubscriber
local GetResult = DataHydrationModule.TrustedConnections.TrustedConnectionsStore.get()

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseSignalStateFunction (copy), GetChatEntryConfigStoreFunction (copy), ReactModule (copy), FriendsLandingCtaConfigModule (copy), EnteredChatFromEntryPointFunction (copy), FFlagFriendsPageUserListEnabled (copy), UserProfilesModule (copy), UseIsRobloxSubscriberFunction (copy), SignalsModule (copy), GetResult (copy), FriendTileModule (copy), DashModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseUserProfilesFetchResult = if FFlagFriendsPageUserListEnabled then nil else UserProfilesModule.Hooks.useUserProfilesFetch({
		userIds = { p1.user.id },
		query = UserProfilesModule.Queries.userProfilesFriendsLandingQueryByUserIds
	})
	
	return ReactModule.createElement(FriendTileModule, DashModule.join(p1, {
		userProfile = if FFlagFriendsPageUserListEnabled then nil elseif UseUserProfilesFetchResult.data then UseUserProfilesFetchResult.data.userProfiles[1] else nil,
		openChat = ReactModule.useCallback(function(p2)
			-- upvalues: FriendsLandingCtaConfigModule (upval), UseDispatchResult (copy), EnteredChatFromEntryPointFunction (upval)
			if FriendsLandingCtaConfigModule.chatEntryPoint ~= nil then
				UseDispatchResult(EnteredChatFromEntryPointFunction(FriendsLandingCtaConfigModule.chatEntryPoint))
			end
			if FriendsLandingCtaConfigModule.openChat ~= nil then
				FriendsLandingCtaConfigModule.openChat(p2, UseDispatchResult)
			end
		end, { UseDispatchResult }),
		showChatButton = UseSignalStateFunction(GetChatEntryConfigStoreFunction().getShowFriendsPageChatButton),
		trustedConnection = UseSignalStateFunction((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), p1 (copy), GetResult (upval)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: p1 (upval), GetResult (upval)
				return if p1.user and p1.user.id and p1.user.id ~= "" then GetResult.getIsTrustedConnection(p1.user.id).data(p2) else nil
			end)
		end, { if p1.user then p1.user.id else nil }))),
		isRobloxSubscriber = UseIsRobloxSubscriberFunction(if p1.user and p1.user.id then p1.user.id else nil)
	}))
end