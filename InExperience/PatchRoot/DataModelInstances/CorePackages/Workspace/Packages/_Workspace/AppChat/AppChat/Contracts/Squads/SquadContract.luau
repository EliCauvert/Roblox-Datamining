-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local ConversationModule = require(AppChat.Models.Conversation)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local CreateConversationModule = require(AppChat.Conversations.Thunks.createConversation)
local CreateFriendConversationModule = require(AppChat.Conversations.Thunks.createFriendConversation)
local ModerationType = require(AppChat.Models.ConversationChannels).ModerationType
local ExpandToGroupConversationModule = require(AppChat.Conversations.Thunks.expandToGroupConversation)
local FetchLatestConversationDetailsModule = require(AppChat.Conversations.Thunks.fetchLatestConversationDetails)
local GetConversationTitleModule = require(AppChat.Conversations.getConversationTitle)
local NavigateIntoSquadLobbyModule = require(AppChat.Conversations.Thunks.NavigateIntoSquadLobby)
local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
local UseGetConversationHasGroupUpFromIdModule = require(AppChat.Hooks.useGetConversationHasGroupUpFromId)
local UseIsUserPendingModule = require(AppChat.Hooks.useIsUserPending)
local UseIsChatEnabledModule = require(AppChat.Hooks.useIsChatEnabled)
local UseIsChatUserMessagesEnabledModule = require(AppChat.Hooks.useIsChatUserMessagesEnabled)
local UseChatSettingsRetrievalStatusModule = require(AppChat.Hooks.useChatSettingsRetrievalStatus)
local FFlagReadAppChatFetchingVariable = require(Parent.SharedFlags).FFlagReadAppChatFetchingVariable
local FFlagAppChatNavigateBackIfOSAUnacknowledged = require(Parent.SharedFlags).FFlagAppChatNavigateBackIfOSAUnacknowledged
local FFlagEnableSquadRegroupExperimentation = require(Parent.SharedFlags).FFlagEnableSquadRegroupExperimentation
local ShouldShowOSAForConversationModule = require(AppChat.Utils.shouldShowOSAForConversation)
local GetOverlayStoreModule = require(AppChat.Stores.GetOverlayStore)
local OverlayTypesModule = require(AppChat.Stores.GetOverlayStore.OverlayTypes)
local HttpService = game:GetService("HttpService")
local CreateExperienceInviteFunction = require(Parent.Squads.Thunks).CreateExperienceInvite

return {
	fetchParentChannelDetails = function(Callback, p1)
		-- upvalues: FetchLatestConversationDetailsModule (copy)
		return Callback(FetchLatestConversationDetailsModule(p1))
	end,
	inviteToParentChannel = function(Callback, p1, p2)
		-- upvalues: ConversationModule (copy), AppChatNetworkingModule (copy), ExpandToGroupConversationModule (copy)
		if p1.conversationType == ConversationModule.Type.MULTI_USER_CONVERSATION then
			return Callback(AppChatNetworkingModule.rodux.AddUserToConversation.API(p1.id, p2)):andThen(function()
				-- upvalues: p1 (copy)
				return p1.id
			end)
		else
			return Callback(ExpandToGroupConversationModule(p1.id, p2)):andThen(function(Result)
				return Result.id
			end)
		end
	end,
	navigateIntoSquadLobby = NavigateIntoSquadLobbyModule,
	removeUserFromParentChannel = function(Callback, p1, p2)
		-- upvalues: AppChatNetworkingModule (copy)
		return Callback(AppChatNetworkingModule.rodux.RemoveUserFromConversation.API(p1, p2))
	end,
	createConversation = CreateConversationModule,
	createFriendConversation = CreateFriendConversationModule,
	createExperienceInvite = if FFlagEnableSquadRegroupExperimentation then function(p1, p2, p3)
		-- upvalues: CreateExperienceInviteFunction (copy)
		return CreateExperienceInviteFunction(p1, p2, p3)
	end else nil,
	useGetConversationFromId = UseGetConversationFromIdModule,
	useParentChannelHasGroupUp = function(p1)
		-- upvalues: UseGetConversationHasGroupUpFromIdModule (copy)
		return UseGetConversationHasGroupUpFromIdModule(p1)
	end,
	useParentChannelHasSquadAccess = function(p1): boolean
		-- upvalues: UseGetConversationFromIdModule (copy), ConversationChannelsModule (copy), UseIsUserPendingModule (copy)
		assert(p1 ~= nil, "Missing parent channel ID")
		local UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule(p1) or {}
		
		if UseGetConversationFromIdModuleResult.source == "friends" then
			return true
		else
			local IsParticipantPendingStatusMatch = UseGetConversationFromIdModuleResult.participantPendingStatus == ConversationChannelsModule.UserPendingStatus.Pending
			
			return not UseIsUserPendingModule(UseGetConversationFromIdModuleResult) and not IsParticipantPendingStatusMatch
		end
	end,
	useParentChannelIsPartyVoiceEligible = function(p1)
		-- upvalues: UseGetConversationFromIdModule (copy), ModerationType (copy)
		local UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule(p1)
		
		return if UseGetConversationFromIdModuleResult and UseGetConversationFromIdModuleResult.moderationType ~= nil then UseGetConversationFromIdModuleResult.moderationType == ModerationType.TrustedComms else nil
	end,
	useParentChannelTitleSelector = function(p1)
		-- upvalues: UseGetConversationFromIdModule (copy), GetConversationTitleModule (copy)
		return GetConversationTitleModule((UseGetConversationFromIdModule(p1)))
	end,
	useIsChatEnabled = UseIsChatEnabledModule,
	useIsLoadingChatSettings = function()
		-- upvalues: UseChatSettingsRetrievalStatusModule (copy), FFlagReadAppChatFetchingVariable (copy), RetrievalStatus (copy)
		local UseChatSettingsRetrievalStatusModuleResult = UseChatSettingsRetrievalStatusModule()
		
		return if FFlagReadAppChatFetchingVariable then UseChatSettingsRetrievalStatusModuleResult ~= RetrievalStatus.Done else nil
	end,
	useIsChatUserMessagesEnabled = UseIsChatUserMessagesEnabledModule,
	shouldShowOSAForConversation = if FFlagAppChatNavigateBackIfOSAUnacknowledged then ShouldShowOSAForConversationModule else nil,
	showGroupOSADialog = function(ConversationId, Callback, Callback1)
		-- upvalues: GetOverlayStoreModule (copy), OverlayTypesModule (copy), HttpService (copy)
		local OverlayStoreModule = GetOverlayStoreModule(false)
		OverlayStoreModule.showOverlay(OverlayTypesModule.GroupOSADialog, {
			conversationId = ConversationId,
			impressionId = HttpService:GenerateGUID(false),
			onJoin = function()
				-- upvalues: OverlayStoreModule (copy), Callback (copy)
				OverlayStoreModule.dismissOverlay()
				Callback()
			end,
			onDecline = function()
				-- upvalues: OverlayStoreModule (copy), Callback1 (copy)
				OverlayStoreModule.dismissOverlay()
				Callback1()
			end
		})
	end
}