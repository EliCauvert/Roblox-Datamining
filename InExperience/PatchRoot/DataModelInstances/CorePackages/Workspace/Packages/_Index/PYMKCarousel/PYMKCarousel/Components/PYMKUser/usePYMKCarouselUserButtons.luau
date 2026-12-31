local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local TextKeysModule = require(Parent.Common.TextKeys)
local FriendshipOriginSourceType = DependenciesModule.NetworkingFriendsEnums.FriendshipOriginSourceType
local Images = DependenciesModule.UIBlox.App.ImageSet.Images
local React = DependenciesModule.React
local UseDispatchFunction = DependenciesModule.Hooks.useDispatch
local UseSelectorFunction = DependenciesModule.Hooks.useSelector
local RoduxFriends = DependenciesModule.RoduxFriends
local _ = RoduxFriends.Enums.RecommendationContextType
local GetDeepValueFunction = DependenciesModule.SocialLibraries.Dictionary.getDeepValue
local EventNames = require(Parent.Analytics).EventNames
local _ = require(Parent.Common.DirectRecommendationTypes)
local FFlagPYMKViewProfileAfterAcceptModule = require(Parent.Flags.FFlagPYMKViewProfileAfterAccept)
local FFlagLuaAppEnableSduiHomePage = require(Parent1.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = require(Parent1.SharedFlags).FFlagPymkCarouselExtendProps
local UseGetFriendshipStatusFunction = require(Parent1.FriendsHydrationReact).useGetFriendshipStatus
local FriendsStoreChallengeNetworkModule = require(Parent.friendsStoreChallengeNetwork)
local GetResult = require(Parent1.DataHydration).Friends.FriendsStore.get()
local FocusNavigationEventNameEnum = require(Parent1.FocusNavigationUtils).FocusNavigationEventNameEnum
local _ = require(Parent1.UserList)
local config = { skipFetch = true }
local config1 = { isContact = true }

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseSelectorFunction (copy), UseGetFriendshipStatusFunction (copy), config (copy), FFlagLuaAppEnableSduiHomePage (copy), FFlagPymkCarouselExtendProps (copy), RoduxFriends (copy), GetDeepValueFunction (copy), React (copy), Images (copy), FFlagPYMKViewProfileAfterAcceptModule (copy), EventNames (copy), GetResult (copy), TextKeysModule (copy), FocusNavigationEventNameEnum (copy), HttpService (copy), FriendshipOriginSourceType (copy), config1 (copy), FriendsStoreChallengeNetworkModule (copy)
	local Text = tostring(p1.userId)
	local UseDispatchResult = UseDispatchFunction()
	local UseSelectorResult = UseSelectorFunction(function(p2): string
		return (tostring(p2.LocalUserId))
	end)
	local UseGetFriendshipStatusResult = UseGetFriendshipStatusFunction(Text, config)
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
	local UseMemoResult = React.useMemo(function()
		-- upvalues: UseGetFriendshipStatusResult (copy), Images (upval), FFlagPYMKViewProfileAfterAcceptModule (upval), p1 (copy), IsHasIncomingFriendRequest (ref), EventNames (upval), Recommendation (ref), Text (copy), GetResult (upval), TextKeysModule (upval), FocusNavigationEventNameEnum (upval), HttpService (upval), FriendshipOriginSourceType (upval), config1 (upval), FriendsStoreChallengeNetworkModule (upval)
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
		} elseif IsHasIncomingFriendRequest or UseGetFriendshipStatusResult == Enum.FriendStatus.FriendRequestReceived then {
			{
				isSecondary = false,
				isDisabled = false,
				isLoading = false,
				buttonType = "Accept",
				icon = Images["icons/actions/friends/friendAdd"],
				onActivated = function()
					-- upvalues: p1 (upval), EventNames (upval), Recommendation (upval), Text (upval), GetResult (upval), TextKeysModule (upval)
					p1.fireAnalyticsEvent(EventNames.AcceptFriendship, {
						recommendationContextType = Recommendation.contextType,
						requestedId = Text,
						recommendationRank = Recommendation.rank,
						absolutePosition = p1.absolutePosition,
						presence = p1.userPresenceType
					})
					GetResult.AcceptFriendRequest(Text):andThen(function()
						-- upvalues: p1 (upval), TextKeysModule (upval)
						p1.showToast(TextKeysModule.ConnectionAddedToast)
					end):catch(function()
						-- upvalues: p1 (upval), TextKeysModule (upval)
						p1.showToast(TextKeysModule.SomethingIsWrongToast)
					end)
				end,
				focusEvent = FocusNavigationEventNameEnum.HoldToAcceptFriendRequest
			}
		} elseif UseGetFriendshipStatusResult and UseGetFriendshipStatusResult ~= Enum.FriendStatus.NotFriend then {} else {
			{
				isSecondary = false,
				isDisabled = false,
				isLoading = false,
				buttonType = "Add",
				icon = Images["icons/actions/friends/friendAdd"],
				onActivated = function()
					-- upvalues: p1 (upval), EventNames (upval), Recommendation (upval), Text (upval), HttpService (upval), GetResult (upval), FriendshipOriginSourceType (upval), config1 (upval), FriendsStoreChallengeNetworkModule (upval), TextKeysModule (upval)
					p1.fireAnalyticsEvent(EventNames.RequestFriendship, {
						recommendationContextType = Recommendation.contextType,
						requestedId = Text,
						contactId = p1.contactId,
						recommendationRank = Recommendation.rank,
						absolutePosition = p1.absolutePosition,
						positionInRow = p1.absolutePosition,
						presence = p1.userPresenceType,
						interactionUuid = HttpService:GenerateGUID(false)
					});
					(if p1.contactId then GetResult.RequestFriendship(p1.contactId, FriendshipOriginSourceType.FriendRecommendations.rawValue(), config1, FriendsStoreChallengeNetworkModule) else GetResult.RequestFriendship(Text, FriendshipOriginSourceType.FriendRecommendations.rawValue(), nil, FriendsStoreChallengeNetworkModule)):andThen(function()
						-- upvalues: p1 (upval), TextKeysModule (upval)
						p1.showToast(TextKeysModule.ConnectionRequestSentToast)
					end):catch(function()
						-- upvalues: p1 (upval), TextKeysModule (upval)
						p1.showToast(TextKeysModule.SomethingIsWrongToast)
					end)
				end,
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