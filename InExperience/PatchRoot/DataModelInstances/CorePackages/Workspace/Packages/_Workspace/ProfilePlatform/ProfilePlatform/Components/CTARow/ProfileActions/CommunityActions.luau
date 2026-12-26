-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ButtonVariant = require(Parent.Foundation).Enums.ButtonVariant
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local Default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Url = require(Parent.Http).Url
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local GroupsNetworkingModule = require(ProfilePlatform.Networking.GroupsNetworking)
local GetProfilePlatformModule = require(ProfilePlatform.Networking.getProfilePlatform)
local RefreshProfilePlatformModule = require(ProfilePlatform.Networking.refreshProfilePlatform)
local GetAvailableCommunityComponentsModule = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.CTARow.Types)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local MakeViewGroupPageModule = require(ProfilePlatform.Utils.makeViewGroupPage)
local OpenViewGroupPageModule = require(ProfilePlatform.Utils.openViewGroupPage)
local NotifyCommunityMembershipChangedModule = require(ProfilePlatform.Utils.notifyCommunityMembershipChanged)
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local ProfileTypes = EnumsModule.ProfileTypes
local ShareName: string = `{Url.BASE_URL}share/g/%s`

return {
	[EnumsModule.ProfileActions.CopyLink] = function(p1)
		-- upvalues: EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), Default (copy), Contexts (copy), ShareName (copy), SetCurrentToastMessageFunction (copy), TextKeysModule (copy)
		return {
			text = p1.localized[EnumsModule.ProfileActions.CopyLink],
			onActivated = {
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), Default (upval), Contexts (upval), ShareName (upval), SetCurrentToastMessageFunction (upval), TextKeysModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.ContextualMenuButtonCopyLink, { buttonSurface = p1.buttonSurface })
					Default:setClipboardText({
						context = Contexts.ProfileCard,
						text = string.format(ShareName, p1.profileId)
					})
					p1.dispatch(SetCurrentToastMessageFunction({ toastMessage = TextKeysModule.LinkCopied }))
				end
			}
		}
	end,
	[EnumsModule.ProfileActions.JoinCommunity] = function(p1)
		-- upvalues: ButtonVariant (copy), EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), GroupsNetworkingModule (copy), GetProfilePlatformModule (copy), GetAvailableCommunityComponentsModule (copy), FFlagEnableGroupSidebarSdui (copy), NotifyCommunityMembershipChangedModule (copy)
		return {
			variant = ButtonVariant.Emphasis,
			text = p1.localized[EnumsModule.ProfileActions.JoinCommunity],
			onActivated = {
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), GroupsNetworkingModule (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonJoinCommunity, {
						buttonSurface = p1.buttonSurface,
						btnContext = p1.profileWrapperContext.sourceInfo.source
					})
					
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
	[EnumsModule.ProfileActions.CancelJoinCommunityRequest] = function(p1)
		-- upvalues: ButtonVariant (copy), EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), GroupsNetworkingModule (copy), RefreshProfilePlatformModule (copy), FFlagEnableGroupHeader (copy), NotifyCommunityMembershipChangedModule (copy)
		return {
			variant = ButtonVariant.Standard,
			text = p1.localized[EnumsModule.ProfileActions.CancelJoinCommunityRequest],
			onActivated = {
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), GroupsNetworkingModule (upval), RefreshProfilePlatformModule (upval), EnumsModule (upval), FFlagEnableGroupHeader (upval), NotifyCommunityMembershipChangedModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonCancelJoinCommunityRequest, {
						buttonSurface = p1.buttonSurface,
						btnContext = p1.profileWrapperContext.sourceInfo.source
					})
					
					return p1.dispatch(GroupsNetworkingModule.CancelJoinGroupRequest.API({ groupId = p1.profileId, userId = p1.localUserId })):andThen(function()
						-- upvalues: p1 (upval), RefreshProfilePlatformModule (upval), EnumsModule (upval), FFlagEnableGroupHeader (upval), NotifyCommunityMembershipChangedModule (upval)
						p1.dispatch(RefreshProfilePlatformModule({
							profileType = p1.profileType,
							profileId = p1.profileId,
							components = { EnumsModule.Components.Actions }
						}))
						
						if FFlagEnableGroupHeader then
							NotifyCommunityMembershipChangedModule()
						end
					end)
				end
			}
		}
	end,
	[EnumsModule.ProfileActions.ViewCommunity] = function(p1)
		-- upvalues: ButtonVariant (copy), EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), FFlagEnableGroupSidebarSdui (copy), MakeViewGroupPageModule (copy), GetProfilePlatformModule (copy), GetAvailableCommunityComponentsModule (copy), OpenViewGroupPageModule (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy)
		return {
			variant = ButtonVariant.SubEmphasis,
			text = p1.localized[EnumsModule.ProfileActions.ViewCommunity],
			onActivated = {
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), FFlagEnableGroupSidebarSdui (upval), MakeViewGroupPageModule (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval), OpenViewGroupPageModule (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDownFunction (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonViewCommunity, {
						buttonSurface = p1.buttonSurface,
						btnContext = p1.profileWrapperContext.sourceInfo.source
					})
					local ViewGroupPageModule = MakeViewGroupPageModule(p1.profileId, function()
						-- upvalues: p1 (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval)
						p1.dispatch(GetProfilePlatformModule.API({
							includeComponentOrdering = true,
							profileType = p1.profileType,
							profileId = p1.profileId,
							components = GetAvailableCommunityComponentsModule()
						}))
					end, if FFlagEnableGroupSidebarSdui then p1.profileWrapperContext.sourceInfo.source else nil)
					
					if FFlagEnableGroupSidebarSdui then
						OpenViewGroupPageModule(ViewGroupPageModule, p1.dispatch)
						
						return
					end
					if FFlagSignalsNavP3Dispatch then
						NavigationCommands.down(NavigationCommands.fromLegacyPage(ViewGroupPageModule))
					else
						p1.dispatch(NavigateDownFunction(ViewGroupPageModule))
					end
				end
			}
		}
	end,
	[EnumsModule.ProfileActions.ViewFullProfile] = function(p1)
		-- upvalues: ButtonVariant (copy), EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), AppPage (copy), UrlBuilder (copy), UrlBase (copy), TextKeysModule (copy), GetProfilePlatformModule (copy), GetAvailableCommunityComponentsModule (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy)
		return {
			variant = ButtonVariant.SubEmphasis,
			text = p1.localized[EnumsModule.ProfileActions.ViewFullProfile],
			onActivated = {
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), AppPage (upval), UrlBuilder (upval), UrlBase (upval), TextKeysModule (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDownFunction (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonViewFullProfile, {
						buttonSurface = p1.buttonSurface,
						btnContext = p1.profileWrapperContext.sourceInfo.source
					})
					local Data = {
						name = AppPage.GenericWebPage,
						detail = UrlBuilder.new({ base = UrlBase.WWW, path = `profiles/{p1.profileId}` })(),
						extraProps = {
							titleKey = TextKeysModule.Profile,
							onClose = function()
								-- upvalues: p1 (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval)
								p1.dispatch(GetProfilePlatformModule.API({
									includeComponentOrdering = true,
									profileType = p1.profileType,
									profileId = p1.profileId,
									components = GetAvailableCommunityComponentsModule()
								}))
							end
						}
					}
					
					if FFlagSignalsNavP3Dispatch then
						NavigationCommands.down(NavigationCommands.fromLegacyPage(Data))
					else
						p1.dispatch(NavigateDownFunction(Data))
					end
				end
			}
		}
	end,
	[EnumsModule.ProfileActions.LeaveCommunity] = function(p1)
		-- upvalues: ProfileTypes (copy), EnumsModule (copy), EventNamesModule (copy), GroupsNetworkingModule (copy), GetProfilePlatformModule (copy), GetAvailableCommunityComponentsModule (copy), FFlagEnableGroupSidebarSdui (copy), NotifyCommunityMembershipChangedModule (copy)
		return if p1.profileType == ProfileTypes.Community and p1.viewerOwnsOpenCommunity then nil else {
			text = p1.localized[EnumsModule.ProfileActions.LeaveCommunity],
			onActivated = {
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), GroupsNetworkingModule (upval), GetProfilePlatformModule (upval), GetAvailableCommunityComponentsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.ContextualMenuButtonLeaveCommunity, {
						buttonSurface = p1.buttonSurface,
						btnContext = p1.profileWrapperContext.sourceInfo.source
					})
					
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
	end,
	[EnumsModule.ProfileActions.MakePrimaryCommunity] = function(p1)
		-- upvalues: EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), GroupsNetworkingModule (copy), RefreshProfilePlatformModule (copy), FFlagEnableGroupSidebarSdui (copy), NotifyCommunityMembershipChangedModule (copy)
		return {
			text = p1.localized[EnumsModule.ProfileActions.MakePrimaryCommunity],
			onActivated = {
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), GroupsNetworkingModule (upval), RefreshProfilePlatformModule (upval), EnumsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.ContextualMenuButtonMakePrimaryCommunity, {
						buttonSurface = p1.buttonSurface,
						btnContext = p1.profileWrapperContext.sourceInfo.source
					})
					
					return p1.dispatch(GroupsNetworkingModule.MakePrimaryGroup.API({ groupId = p1.profileId })):andThen(function()
						-- upvalues: p1 (upval), RefreshProfilePlatformModule (upval), EnumsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
						p1.dispatch(RefreshProfilePlatformModule({
							profileType = p1.profileType,
							profileId = p1.profileId,
							components = { EnumsModule.Components.Actions }
						}))
						
						if FFlagEnableGroupSidebarSdui then
							NotifyCommunityMembershipChangedModule()
						end
					end)
				end
			}
		}
	end,
	[EnumsModule.ProfileActions.RemovePrimaryCommunity] = function(p1)
		-- upvalues: EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), GroupsNetworkingModule (copy), RefreshProfilePlatformModule (copy), FFlagEnableGroupSidebarSdui (copy), NotifyCommunityMembershipChangedModule (copy)
		return {
			text = p1.localized[EnumsModule.ProfileActions.RemovePrimaryCommunity],
			onActivated = {
				[ProfileTypes.Community] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), GroupsNetworkingModule (upval), RefreshProfilePlatformModule (upval), EnumsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.ContextualMenuButtonRemovePrimaryCommunity, {
						buttonSurface = p1.buttonSurface,
						btnContext = p1.profileWrapperContext.sourceInfo.source
					})
					
					return p1.dispatch(GroupsNetworkingModule.RemovePrimaryGroup.API()):andThen(function()
						-- upvalues: p1 (upval), RefreshProfilePlatformModule (upval), EnumsModule (upval), FFlagEnableGroupSidebarSdui (upval), NotifyCommunityMembershipChangedModule (upval)
						p1.dispatch(RefreshProfilePlatformModule({
							profileType = p1.profileType,
							profileId = p1.profileId,
							components = { EnumsModule.Components.Actions }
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