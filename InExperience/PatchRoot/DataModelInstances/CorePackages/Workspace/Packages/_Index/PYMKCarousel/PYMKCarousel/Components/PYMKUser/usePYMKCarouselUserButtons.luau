-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local TextKeysModule = require(Parent.Common.TextKeys)
local FriendshipOriginSourceType = DependenciesModule.NetworkingFriendsEnums.FriendshipOriginSourceType
local SocialCommonModule = require(Parent1.SocialCommon)
local Images = DependenciesModule.UIBlox.App.ImageSet.Images
local React = DependenciesModule.React
local UseDispatchFunction = DependenciesModule.Hooks.useDispatch
local UseSelectorFunction = DependenciesModule.Hooks.useSelector
local NetworkingFriends = DependenciesModule.NetworkingFriends
local NetworkStatus = DependenciesModule.RoduxNetworking.Enum.NetworkStatus
local RoduxFriends = DependenciesModule.RoduxFriends
local _ = RoduxFriends.Enums.RecommendationContextType
local GetDeepValueFunction = DependenciesModule.SocialLibraries.Dictionary.getDeepValue
local EventNames = require(Parent.Analytics).EventNames
local ContextualInfoTypes = SocialCommonModule.Enums.ContextualInfoTypes
local _ = require(Parent.Common.DirectRecommendationTypes)
local GetFFlagPYMKDisableButtonsOnFetchModule = require(Parent.Flags.getFFlagPYMKDisableButtonsOnFetch)
local FFlagMigrateFriendshipStatusesPYMKModule = require(Parent.Flags.FFlagMigrateFriendshipStatusesPYMK)
local FFlagPYMKViewProfileAfterAcceptModule = require(Parent.Flags.FFlagPYMKViewProfileAfterAccept)
local FFlagLuaAppEnableSduiHomePage = require(Parent1.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = require(Parent1.SharedFlags).FFlagPymkCarouselExtendProps
local UseGetFriendshipStatusFunction = require(Parent1.FriendsHydrationReact).useGetFriendshipStatus
local FriendsStoreChallengeNetworkModule = require(Parent.friendsStoreChallengeNetwork)
local GetResult = require(Parent1.DataHydration).Friends.FriendsStore.get()
local FocusNavigationEventNameEnum = require(Parent1.FocusNavigationUtils).FocusNavigationEventNameEnum
local _ = require(Parent1.UserList)
local Flags = { skipFetch = true }
local Flags1 = { isContact = true }

local function v27(p1, AcceptFriendRequestFromUserId, TargetUserId): boolean --[[ Line: 68 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: NetworkStatus (copy)
	return AcceptFriendRequestFromUserId.getStatus(p1, TargetUserId) == NetworkStatus.Fetching
end

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseSelectorFunction (copy), FFlagMigrateFriendshipStatusesPYMKModule (copy), UseGetFriendshipStatusFunction (copy), Flags (copy), RoduxFriends (copy), FFlagLuaAppEnableSduiHomePage (copy), FFlagPymkCarouselExtendProps (copy), GetDeepValueFunction (copy), GetFFlagPYMKDisableButtonsOnFetchModule (copy), NetworkingFriends (copy), NetworkStatus (copy), React (copy), Images (copy), FFlagPYMKViewProfileAfterAcceptModule (copy), EventNames (copy), GetResult (copy), TextKeysModule (copy), FocusNavigationEventNameEnum (copy), HttpService (copy), ContextualInfoTypes (copy), FriendshipOriginSourceType (copy), Flags1 (copy), FriendsStoreChallengeNetworkModule (copy), v27 (copy)
	local Text = tostring(p1.userId)
	local UseDispatchResult = UseDispatchFunction()
	local UseSelectorResult = UseSelectorFunction(function(p2): string
		return (tostring(p2.LocalUserId))
	end)
	local UseGetFriendshipStatusResult = nil
	UseGetFriendshipStatusResult = if FFlagMigrateFriendshipStatusesPYMKModule then UseGetFriendshipStatusFunction(Text, Flags) else UseSelectorFunction(function(p2)
		-- upvalues: RoduxFriends (upval), Text (copy)
		return RoduxFriends.Selectors.selectFriendshipStatusesByUserIds(p2)({ Text })[Text] or nil
	end)
	local Recommendation = nil
	local IsHasIncomingFriendRequest = nil
	
	if FFlagLuaAppEnableSduiHomePage then
		Recommendation = p1.recommendation or {}
		IsHasIncomingFriendRequest = p1.recommendation and p1.recommendation.hasIncomingFriendRequest == true
	elseif FFlagPymkCarouselExtendProps then
		Recommendation = UseSelectorFunction(function(p2)
			-- upvalues: RoduxFriends (upval), UseSelectorResult (copy), Text (copy)
			return RoduxFriends.Selectors.selectRecommendationsForUserId(p2)(UseSelectorResult)[Text] or {}
		end)
		IsHasIncomingFriendRequest = UseSelectorFunction(function(p2)
			-- upvalues: GetDeepValueFunction (upval), Text (copy)
			return GetDeepValueFunction(p2, string.format("PYMKCarousel.Friends.recommendations.hasIncomingFriendRequest.%s", Text)) or false
		end)
		
		if p1.recommendation then
			Recommendation = p1.recommendation
			IsHasIncomingFriendRequest = p1.recommendation.hasIncomingFriendRequest == true
		end
	else
		Recommendation = UseSelectorFunction(function(p2)
			-- upvalues: RoduxFriends (upval), UseSelectorResult (copy), Text (copy)
			return RoduxFriends.Selectors.selectRecommendationsForUserId(p2)(UseSelectorResult)[Text] or {}
		end)
		IsHasIncomingFriendRequest = UseSelectorFunction(function(p2)
			-- upvalues: GetDeepValueFunction (upval), Text (copy)
			return GetDeepValueFunction(p2, string.format("PYMKCarousel.Friends.recommendations.hasIncomingFriendRequest.%s", Text)) or false
		end)
	end
	local UseSelectorResult1 = if GetFFlagPYMKDisableButtonsOnFetchModule() then UseSelectorFunction(function(p2)
		-- upvalues: NetworkingFriends (upval), Text (copy), NetworkStatus (upval), v27 (upval)
		return {
			RequestFriendshipFromUserId = v27(p2, NetworkingFriends.RequestFriendshipFromUserId, Text),
			AcceptFriendRequestFromUserId = v27(p2, NetworkingFriends.AcceptFriendRequestFromUserId, Text)
		}
	end) else nil
	local UseMemoResult = React.useMemo(function()
		-- upvalues: UseGetFriendshipStatusResult (ref), Images (upval), FFlagPYMKViewProfileAfterAcceptModule (upval), p1 (copy), IsHasIncomingFriendRequest (ref), FFlagMigrateFriendshipStatusesPYMKModule (upval), GetFFlagPYMKDisableButtonsOnFetchModule (upval), UseSelectorResult1 (copy), EventNames (upval), Recommendation (ref), Text (copy), GetResult (upval), UseDispatchResult (copy), NetworkingFriends (upval), UseSelectorResult (copy), TextKeysModule (upval), FocusNavigationEventNameEnum (upval), HttpService (upval), ContextualInfoTypes (upval), FriendshipOriginSourceType (upval), Flags1 (upval), FriendsStoreChallengeNetworkModule (upval)
		return if UseGetFriendshipStatusResult == Enum.FriendStatus.FriendRequestSent then {
			{
				isSecondary = true,
				isDisabled = true,
				isLoading = false,
				buttonType = "Pending",
				focusEvent = nil,
				icon = Images["icons/actions/friends/friendpending"],
				onActivated = function() end
			}
		} elseif FFlagPYMKViewProfileAfterAcceptModule and UseGetFriendshipStatusResult == Enum.FriendStatus.Friend then {
			{
				isSecondary = false,
				isDisabled = false,
				isLoading = false,
				buttonType = "View",
				focusEvent = nil,
				icon = Images["icons/menu/profile"],
				onActivated = function()
					-- upvalues: p1 (upval)
					if p1.onViewProfile then
						p1.onViewProfile()
					end
				end
			}
		} elseif IsHasIncomingFriendRequest or FFlagMigrateFriendshipStatusesPYMKModule and UseGetFriendshipStatusResult == Enum.FriendStatus.FriendRequestReceived then {
			{
				isSecondary = false,
				buttonType = "Accept",
				icon = Images["icons/actions/friends/friendAdd"],
				isDisabled = if GetFFlagPYMKDisableButtonsOnFetchModule() and UseSelectorResult1 then UseSelectorResult1.AcceptFriendRequestFromUserId else false,
				onActivated = function()
					-- upvalues: p1 (upval), EventNames (upval), Recommendation (upval), Text (upval), FFlagMigrateFriendshipStatusesPYMKModule (upval), GetResult (upval), UseDispatchResult (upval), NetworkingFriends (upval), UseSelectorResult (upval), TextKeysModule (upval)
					p1.fireAnalyticsEvent(EventNames.AcceptFriendship, {
						recommendationContextType = Recommendation.contextType,
						requestedId = Text,
						recommendationRank = Recommendation.rank,
						absolutePosition = p1.absolutePosition,
						presence = p1.userPresenceType
					});
					(if FFlagMigrateFriendshipStatusesPYMKModule then GetResult.AcceptFriendRequest(Text) else UseDispatchResult(NetworkingFriends.AcceptFriendRequestFromUserId.API({ currentUserId = UseSelectorResult, targetUserId = Text }))):andThen(function()
						-- upvalues: p1 (upval), TextKeysModule (upval)
						p1.showToast(TextKeysModule.ConnectionAddedToast)
					end):catch(function()
						-- upvalues: p1 (upval), TextKeysModule (upval)
						p1.showToast(TextKeysModule.SomethingIsWrongToast)
					end)
				end,
				isLoading = if UseSelectorResult1 then UseSelectorResult1.AcceptFriendRequestFromUserId else false,
				focusEvent = FocusNavigationEventNameEnum.HoldToAcceptFriendRequest
			}
		} elseif UseGetFriendshipStatusResult and UseGetFriendshipStatusResult ~= Enum.FriendStatus.NotFriend then {} else {
			{
				isSecondary = false,
				buttonType = "Add",
				icon = Images["icons/actions/friends/friendAdd"],
				isDisabled = if GetFFlagPYMKDisableButtonsOnFetchModule() and UseSelectorResult1 then UseSelectorResult1.RequestFriendshipFromUserId else false,
				onActivated = function()
					-- upvalues: p1 (upval), EventNames (upval), Recommendation (upval), Text (upval), HttpService (upval), FFlagMigrateFriendshipStatusesPYMKModule (upval), NetworkingFriends (upval), UseSelectorResult (upval), ContextualInfoTypes (upval), FriendshipOriginSourceType (upval), UseDispatchResult (upval), GetResult (upval), Flags1 (upval), FriendsStoreChallengeNetworkModule (upval), TextKeysModule (upval)
					p1.fireAnalyticsEvent(EventNames.RequestFriendship, {
						recommendationContextType = Recommendation.contextType,
						requestedId = Text,
						contactId = p1.contactId,
						recommendationRank = Recommendation.rank,
						absolutePosition = p1.absolutePosition,
						positionInRow = p1.absolutePosition,
						presence = p1.userPresenceType,
						interactionUuid = HttpService:GenerateGUID(false)
					})
					local APIResult = if FFlagMigrateFriendshipStatusesPYMKModule then nil elseif p1.contactId then NetworkingFriends.RequestFriendshipFromContactId.API({
						currentUserId = UseSelectorResult,
						targetUserId = Text,
						contactId = p1.contactId,
						contextType = ContextualInfoTypes.Contacts,
						friendshipOriginSourceType = FriendshipOriginSourceType.FriendRecommendations.rawValue()
					}) else NetworkingFriends.RequestFriendshipFromUserId.API({
						currentUserId = UseSelectorResult,
						targetUserId = Text,
						friendshipOriginSourceType = FriendshipOriginSourceType.FriendRecommendations.rawValue()
					});
					(if FFlagMigrateFriendshipStatusesPYMKModule then if p1.contactId then GetResult.RequestFriendship(p1.contactId, FriendshipOriginSourceType.FriendRecommendations.rawValue(), Flags1, FriendsStoreChallengeNetworkModule) else GetResult.RequestFriendship(Text, FriendshipOriginSourceType.FriendRecommendations.rawValue(), nil, FriendsStoreChallengeNetworkModule) else UseDispatchResult(APIResult)):andThen(function()
						-- upvalues: p1 (upval), TextKeysModule (upval)
						p1.showToast(TextKeysModule.ConnectionRequestSentToast)
					end):catch(function()
						-- upvalues: p1 (upval), TextKeysModule (upval)
						p1.showToast(TextKeysModule.SomethingIsWrongToast)
					end)
				end,
				isLoading = if UseSelectorResult1 then UseSelectorResult1.RequestFriendshipFromUserId else false,
				focusEvent = FocusNavigationEventNameEnum.HoldToAddFriend
			}
		}
	end, {
		UseGetFriendshipStatusResult, Text, IsHasIncomingFriendRequest, Recommendation,
		UseSelectorResult, UseDispatchResult, p1.userPresenceType,
		if FFlagPYMKViewProfileAfterAcceptModule then p1.onViewProfile else nil
	})
	
	return React.useCallback(function()
		-- upvalues: UseMemoResult (copy)
		return UseMemoResult
	end, { UseMemoResult })
end