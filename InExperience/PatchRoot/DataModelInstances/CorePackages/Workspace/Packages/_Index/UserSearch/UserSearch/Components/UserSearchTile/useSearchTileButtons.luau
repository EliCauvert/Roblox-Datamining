-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local DashModule = require(Parent.Dash)
local UIBloxModule = require(Parent.UIBlox)
local Images = UIBloxModule.App.ImageSet.Images
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local _ = require(UserSearch.Common.LocalTypes)
local UseRelationshipSelectorModule = require(script.Parent.useRelationshipSelector)
local EventNamesModule = require(UserSearch.Analytics.EventNames)
local RoactUtilsModule = require(Parent.RoactUtils)
local UseJoinUserInExperienceFunction = require(Parent.SocialExperienceJoin).useJoinUserInExperience
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local PresenceHelpersModule = require(UserSearch.Utils.PresenceHelpers)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local FFlagUserSearchAddFocusActionsSupport = require(Parent.SharedFlags).FFlagUserSearchAddFocusActionsSupport
local FFlagSocialPlayIarcRatingLogo = require(Parent.SharedFlags).FFlagSocialPlayIarcRatingLogo
local FFlagUserSearchJoinPassStorePresenceModule = require(UserSearch.Flags.FFlagUserSearchJoinPassStorePresence)
local UseIsUserBlockedModule = require(script.Parent.useIsUserBlocked)
local FriendsStoreChallengeNetworkModule = require(UserSearch.Networking.friendsStoreChallengeNetwork)
local GetResult = require(Parent.DataHydration).Friends.FriendsStore.get()
local Enums = require(Parent.DataHydration).Friends.Enums

return function(p1, Callback)
	-- upvalues: UseDispatchFunction (copy), UseRelationshipSelectorModule (copy), UseStyleFunction (copy), UseIsUserBlockedModule (copy), UseJoinUserInExperienceFunction (copy), Contexts (copy), FFlagUserSearchJoinPassStorePresenceModule (copy), Images (copy), PresenceHelpersModule (copy), FFlagSocialPlayIarcRatingLogo (copy), FFlagUserSearchAddFocusActionsSupport (copy), FocusNavigationEventNameEnum (copy), GetResult (copy), SetCurrentToastMessageFunction (copy), EventNamesModule (copy), DashModule (copy), Enums (copy), FriendsStoreChallengeNetworkModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseRelationshipSelectorModuleResult = UseRelationshipSelectorModule(p1.userId)
	local UseStyleResult = UseStyleFunction()
	local UseIsUserBlockedModuleResult = UseIsUserBlockedModule(p1.userId)
	local UseJoinUserInExperienceResult = UseJoinUserInExperienceFunction(p1.userId, {
		analyticProps = { context = Contexts.PlayerSearch, subpage = p1.subpage },
		presence = if FFlagUserSearchJoinPassStorePresenceModule then p1.userPresence else nil
	})
	local IconsCommonPlusSmall = if p1.shouldUseCompactTiles then Images["icons/common/plus_small"] else Images["icons/actions/friends/friendAdd"]
	local IconsCommonPlusSmall1 = if p1.shouldUseCompactTiles then Images["icons/common/plus_small"] else Images["icons/actions/friends/friendpending"]
	local IconsCommonPlay = Images["icons/common/play"]
	
	return if UseIsUserBlockedModuleResult then nil elseif UseRelationshipSelectorModuleResult.status == Enum.FriendStatus.Friend and p1.shouldUseCompactTiles and PresenceHelpersModule.isUserInGame(p1.userPresence) then {
		{
			isSecondary = false,
			icon = IconsCommonPlay,
			isDisabled = (not FFlagSocialPlayIarcRatingLogo or not p1.onPlayActivated) and UseJoinUserInExperienceResult.isLoading,
			onActivated = function()
				-- upvalues: FFlagSocialPlayIarcRatingLogo (upval), p1 (copy), UseJoinUserInExperienceResult (copy)
				if FFlagSocialPlayIarcRatingLogo and p1.onPlayActivated then
					p1.onPlayActivated()
				else
					UseJoinUserInExperienceResult.joinExperience()
				end
			end,
			imageColor = UseStyleResult.Theme.ContextualPrimaryContent.Color,
			backgroundColor = UseStyleResult.Theme.OnlineStatus.Color,
			focusEventName = if FFlagUserSearchAddFocusActionsSupport and p1.shouldAddFocusEventName then FocusNavigationEventNameEnum.HoldToPlay else nil
		}
	} elseif UseRelationshipSelectorModuleResult.isMyself or UseRelationshipSelectorModuleResult.status == Enum.FriendStatus.Friend then nil elseif UseRelationshipSelectorModuleResult.status == Enum.FriendStatus.FriendRequestReceived then {
		{
			isSecondary = false,
			isDisabled = false,
			icon = IconsCommonPlusSmall,
			focusEventName = if FFlagUserSearchAddFocusActionsSupport and p1.shouldAddFocusEventName then FocusNavigationEventNameEnum.HoldToAcceptFriendRequest else nil,
			onActivated = function()
				-- upvalues: GetResult (upval), p1 (copy), UseDispatchResult (copy), SetCurrentToastMessageFunction (upval), Callback (copy), EventNamesModule (upval)
				GetResult.AcceptFriendRequest(p1.userId):andThen(function()
					-- upvalues: UseDispatchResult (upval), SetCurrentToastMessageFunction (upval)
					UseDispatchResult(SetCurrentToastMessageFunction({ toastMessage = "Feature.Friends.Action.FriendAdded" }))
				end):catch(function()
					-- upvalues: UseDispatchResult (upval), SetCurrentToastMessageFunction (upval)
					UseDispatchResult(SetCurrentToastMessageFunction({
						toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong"
					}))
				end)
				
				if Callback then
					Callback(EventNamesModule.PlayerFriendAccept)
				end
			end
		}
	} elseif UseRelationshipSelectorModuleResult.status == Enum.FriendStatus.FriendRequestSent then {
		{
			isSecondary = false,
			isDisabled = true,
			icon = IconsCommonPlusSmall1,
			onActivated = DashModule.noop()
		}
	} elseif UseRelationshipSelectorModuleResult.status and UseRelationshipSelectorModuleResult.status ~= Enum.FriendStatus.NotFriend then nil else {
		{
			isSecondary = false,
			isDisabled = false,
			icon = IconsCommonPlusSmall,
			focusEventName = if FFlagUserSearchAddFocusActionsSupport and p1.shouldAddFocusEventName then FocusNavigationEventNameEnum.HoldToAddFriend else nil,
			onActivated = function()
				-- upvalues: GetResult (upval), p1 (copy), Enums (upval), FriendsStoreChallengeNetworkModule (upval), UseDispatchResult (copy), SetCurrentToastMessageFunction (upval), Callback (copy), EventNamesModule (upval)
				GetResult.RequestFriendship(p1.userId, Enums.FriendshipOriginSourceType.PlayerSearch, nil, FriendsStoreChallengeNetworkModule):andThen(function()
					-- upvalues: UseDispatchResult (upval), SetCurrentToastMessageFunction (upval)
					UseDispatchResult(SetCurrentToastMessageFunction({
						toastMessage = "Feature.Friends.Action.FriendRequestSent"
					}))
				end):catch(function()
					-- upvalues: UseDispatchResult (upval), SetCurrentToastMessageFunction (upval)
					UseDispatchResult(SetCurrentToastMessageFunction({
						toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong"
					}))
				end)
				
				if Callback then
					Callback(EventNamesModule.PlayerFriendRequest)
				end
			end
		}
	}
end