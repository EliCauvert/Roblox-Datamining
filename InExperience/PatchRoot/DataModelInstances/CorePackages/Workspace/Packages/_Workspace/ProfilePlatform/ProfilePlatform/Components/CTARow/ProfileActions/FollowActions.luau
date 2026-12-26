-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local FoundationModule = require(Parent.Foundation)
local FFlagSocialFollowAttribution = require(Parent.SharedFlags).FFlagSocialFollowAttribution
local FollowAttributionModule = if FFlagSocialFollowAttribution then require(Parent.SocialCommon.FollowAttribution) else nil
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local GroupsNetworkingModule = require(ProfilePlatform.Networking.GroupsNetworking)
local NotifyCommunityMembershipChangedModule = require(ProfilePlatform.Utils.notifyCommunityMembershipChanged)
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local GetProfilePlatformModule = require(ProfilePlatform.Networking.getProfilePlatform)
local RefreshProfilePlatformActionInfoModule = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local GetAvailableCommunityComponentsModule = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.CTARow.Types)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = EnumsModule.ProfileTypes
local FFlagProfilePlatformEnableUserFollowModule = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableUserFollow)
local FollowingModule = require(Parent.DataHydration.Following)
local FollowingStore = FollowingModule.FollowingStore
local FollowingUpdateErrorTypeEnum = FollowingModule.FollowingUpdateErrorTypeEnum
local CreateChallengeNetworkFunction = require(Parent.GenericChallenges).Middleware.createChallengeNetwork

local function handleUpdateUserFollowStatus(p1, Callback, ToastMessage, Callback1)
	-- upvalues: CreateChallengeNetworkFunction (copy), FFlagSocialFollowAttribution (copy), SetCurrentToastMessageFunction (copy), RefreshProfilePlatformActionInfoModule (copy), FollowingUpdateErrorTypeEnum (copy)
	return Callback(p1.profileId, CreateChallengeNetworkFunction()):andThen(function()
		-- upvalues: FFlagSocialFollowAttribution (upval), Callback1 (copy), p1 (copy), SetCurrentToastMessageFunction (upval), ToastMessage (copy), RefreshProfilePlatformActionInfoModule (upval)
		if FFlagSocialFollowAttribution and Callback1 then
			Callback1()
		end
		p1.dispatch(SetCurrentToastMessageFunction({ isLocalized = true, toastMessage = ToastMessage }))
		
		return p1.dispatch(RefreshProfilePlatformActionInfoModule(p1.profileId, p1.actionsComponentRequest))
	end, function(p2)
		-- upvalues: p1 (copy), SetCurrentToastMessageFunction (upval), FollowingUpdateErrorTypeEnum (upval)
		p1.dispatch(SetCurrentToastMessageFunction({
			isLocalized = true,
			toastMessage = if p2 == nil or p2.errorType ~= FollowingUpdateErrorTypeEnum.Captcha then p1.localized.somethingIsWrongToast else p1.localized.userNotPassedCaptchaError
		}))
	end)
end

return {
	[EnumsModule.ProfileActions.Follow] = function(p1)
		-- upvalues: ButtonVariant (copy), EnumsModule (copy), ProfileTypes (copy), FFlagProfilePlatformEnableUserFollowModule (copy), EventNamesModule (copy), handleUpdateUserFollowStatus (copy), FollowingStore (copy), FFlagSocialFollowAttribution (copy), FollowAttributionModule (copy), GroupsNetworkingModule (copy), GetProfilePlatformModule (copy), GetAvailableCommunityComponentsModule (copy), FFlagEnableGroupSidebarSdui (copy), NotifyCommunityMembershipChangedModule (copy)
		return {
			variant = ButtonVariant.Standard,
			text = p1.localized[EnumsModule.ProfileActions.Follow],
			onActivated = {
				[ProfileTypes.User] = if FFlagProfilePlatformEnableUserFollowModule then function()
					-- upvalues: p1 (copy), EventNamesModule (upval), handleUpdateUserFollowStatus (upval), FollowingStore (upval), FFlagSocialFollowAttribution (upval), FollowAttributionModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonFollow, { buttonSurface = p1.buttonSurface })
					
					return handleUpdateUserFollowStatus(p1, FollowingStore.get().Follow, p1.localized.followedToast, if FFlagSocialFollowAttribution then function()
						-- upvalues: FollowAttributionModule (upval), p1 (upval)
						FollowAttributionModule.reportFollowSuccess({
							surface = FollowAttributionModule.Surface.Profile,
							source = p1.profileWrapperContext.sourceInfo.source
						})
					end else nil)
				end else nil,
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), GroupsNetworkingModule (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonFollow, { buttonSurface = p1.buttonSurface })
					
					return p1.dispatch(GroupsNetworkingModule.JoinGroup.API({ groupId = p1.profileId })):andThen(function()
						-- upvalues: p1 (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
						p1.dispatch(GetProfilePlatformModule.API({
							includeComponentOrdering = true,
							profileType = p1.profileType,
							profileId = p1.profileId,
							components = GetAvailableCommunityComponentsModule()
						}))
						
						if FFlagEnableGroupSidebarSdui then
							NotifyCommunityMembershipChangedModule()
						end
					end)
				end
			}
		}
	end,
	[EnumsModule.ProfileActions.Unfollow] = function(p1)
		-- upvalues: ProfileTypes (copy), EnumsModule (copy), FFlagProfilePlatformEnableUserFollowModule (copy), EventNamesModule (copy), handleUpdateUserFollowStatus (copy), FollowingStore (copy), GroupsNetworkingModule (copy), GetProfilePlatformModule (copy), GetAvailableCommunityComponentsModule (copy), FFlagEnableGroupSidebarSdui (copy), NotifyCommunityMembershipChangedModule (copy)
		return if p1.profileType == ProfileTypes.Community and p1.viewerOwnsOpenCommunity then nil else {
			text = p1.localized[EnumsModule.ProfileActions.Unfollow],
			onActivated = {
				[ProfileTypes.User] = if FFlagProfilePlatformEnableUserFollowModule then function()
					-- upvalues: p1 (copy), EventNamesModule (upval), handleUpdateUserFollowStatus (upval), FollowingStore (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.ContextualMenuButtonUnfollow, { buttonSurface = p1.buttonSurface })
					
					return handleUpdateUserFollowStatus(p1, FollowingStore.get().Unfollow, p1.localized.unfollowedToast)
				end else nil,
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), GroupsNetworkingModule (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.ContextualMenuButtonUnfollow, { buttonSurface = p1.buttonSurface })
					
					return p1.dispatch(GroupsNetworkingModule.LeaveGroup.API({ groupId = p1.profileId, userId = p1.localUserId })):andThen(function()
						-- upvalues: p1 (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
						p1.dispatch(GetProfilePlatformModule.API({
							includeComponentOrdering = true,
							profileType = p1.profileType,
							profileId = p1.profileId,
							components = GetAvailableCommunityComponentsModule()
						}))
						
						if FFlagEnableGroupSidebarSdui then
							NotifyCommunityMembershipChangedModule()
						end
					end)
				end
			}
		}
	end
}