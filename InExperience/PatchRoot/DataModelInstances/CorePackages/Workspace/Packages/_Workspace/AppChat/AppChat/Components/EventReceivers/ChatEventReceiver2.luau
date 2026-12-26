-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local RoactNavigationModule = require(Parent.RoactNavigation)
local RoactUtilsModule = require(Parent.RoactUtils)
local CryoModule = require(Parent.Cryo)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local DependencyArrayFunction = RoactUtilsModule.Hooks.dependencyArray
local UseCallbackFunction = ReactModule.useCallback
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseEffectFunction = ReactModule.useEffect
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseMemoFunction = ReactModule.useMemo
local UseRefFunction = ReactModule.useRef
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local AppChatRealtimeChatEventReceiver2 = require(AppChat.Logger):new("AppChat.Realtime.ChatEventReceiver2")
local ConversationModule = require(AppChat.Models.Conversation)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local ChangedParticipantsModule = require(AppChat.Conversations.Actions.ChangedParticipants)
local ReceivedUserTypingModule = require(AppChat.Conversations.Actions.ReceivedUserTyping)
local RemovedConversationModule = require(AppChat.Conversations.Actions.RemovedConversation)
local RenamedGroupConversationModule = require(AppChat.Conversations.Actions.RenamedGroupConversation)
local FriendConversationCreatedModule = require(AppChat.Conversations.Actions.FriendConversationCreated)
local FriendshipDestroyedModule = require(AppChat.Actions.FriendshipDestroyed)
local UseIsChatEnabledModule = require(AppChat.Hooks.useIsChatEnabled)
local UseIsGroupChatEnabledModule = require(AppChat.Hooks.useIsGroupChatEnabled)
local UseIsInExperienceModule = require(AppChat.Hooks.useIsInExperience)
local MessagesModule = require(AppChat.Components.ChatConversation.Messages)
local EnumScreensModule = require(AppChat.EnumScreens)
local GetNewMessagesFunction = MessagesModule.Thunks.getNewMessages
local FFlagAppChatPerfTrackingModule = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestonesModule = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)
local PaginateAndRefreshConversationsModule = require(AppChat.Conversations.Thunks.paginateAndRefreshConversations)
local FetchChatMetadataModule = require(AppChat.Conversations.Thunks.fetchChatMetadata)
local FetchLatestConversationDetailsModule = require(AppChat.Conversations.Thunks.fetchLatestConversationDetails)
local GetAllFriendsAsyncModule = require(AppChat.Conversations.Thunks.getAllFriendsAsync)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local MultiGetConversationDetailsModule = require(AppChat.Conversations.Thunks.multiGetConversationDetails)
local RefreshConversationUnfilteredThreadsDetailsModule = require(AppChat.Conversations.Thunks.refreshConversationUnfilteredThreadsDetails)
local CommunicationChannelsTypesModule = require(script.Parent.CommunicationChannelsTypes)
local HandleMessageUpdatedModule = require(script.Parent.handleMessageUpdated)
local _ = require(script.Parent.UnfilteredThreadsTypes)
local UseChatTrustedConnectionsEventsModule = require(AppChat.Components.EventReceivers.useChatTrustedConnectionsEvents)
local GetFFlagDebugUnfilteredThreadsFunction = require(Parent.SharedFlags).getFFlagDebugUnfilteredThreads
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local GetAppLoadedStoreModule = require(AppChat.Stores.GetAppLoadedStore)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState

local function chunkAndLogString(Message: string)
	-- upvalues: AppChatRealtimeChatEventReceiver2 (copy)
	local Segments = {}
	
	for i = 1, #Message, 800 do
		table.insert(Segments, Message:sub(i, i + 800 - 1))
	end
	for _, Segment in Segments do
		AppChatRealtimeChatEventReceiver2:debug(Segment)
	end
end

local Flags = { handlesAppShellNotifications = true }

function ChatEventReceiver2(p1)
	-- upvalues: UseEffectFunction (copy), AppChatRealtimeChatEventReceiver2 (copy), UseSignalStateFunction (copy), GetAppLoadedStoreModule (copy), UseSelectorFunction (copy), CryoModule (copy), UseLocalUserIdFunction (copy), UseIsChatEnabledModule (copy), UseIsGroupChatEnabledModule (copy), UseIsInExperienceModule (copy), UseDispatchFunction (copy), ChangedParticipantsModule (copy), FetchChatMetadataModule (copy), FetchLatestConversationDetailsModule (copy), GetAllFriendsAsyncModule (copy), GetNewMessagesFunction (copy), FFlagAppChatPerfTrackingModule (copy), FFlagAppChatMessageTTIMilestonesModule (copy), AppChatPerfTrackerModule (copy), ReceivedUserTypingModule (copy), PaginateAndRefreshConversationsModule (copy), RemovedConversationModule (copy), RenamedGroupConversationModule (copy), Flags (copy), UseRefFunction (copy), UseLocalizationFunction (copy), UseCallbackFunction (copy), RoactNavigationModule (copy), EnumScreensModule (copy), FormFactor (copy), RealtimeDeliveryModule (copy), FriendshipDestroyedModule (copy), ConversationModule (copy), DependencyArrayFunction (copy), CommunicationChannelsTypesModule (copy), ConversationChannelsModule (copy), FriendConversationCreatedModule (copy), FFlagAppChatEnableReactions (copy), HandleMessageUpdatedModule (copy), UseMemoFunction (copy), GetFFlagDebugUnfilteredThreadsFunction (copy), chunkAndLogString (copy), MultiGetConversationDetailsModule (copy), AppChatNetworkingModule (copy), RefreshConversationUnfilteredThreadsDetailsModule (copy), UseChatTrustedConnectionsEventsModule (copy)
	UseEffectFunction(function()
		-- upvalues: AppChatRealtimeChatEventReceiver2 (upval)
		AppChatRealtimeChatEventReceiver2:info("ChatEventReceiver2 mounted")
		
		return function()
			-- upvalues: AppChatRealtimeChatEventReceiver2 (upval)
			AppChatRealtimeChatEventReceiver2:info("ChatEventReceiver2 unmounted")
		end
	end, {})
	local UseSignalStateResult = UseSignalStateFunction(GetAppLoadedStoreModule(false).getAppLoaded)
	local UseSelectorResult = UseSelectorFunction(function(p2)
		return p2.ChatAppReducer.Conversations
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p2)
		return p2.FormFactor
	end)
	local IsEmpty = CryoModule.isEmpty(UseSelectorResult)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseIsChatEnabledModuleResult = UseIsChatEnabledModule()
	local UseIsGroupChatEnabledModuleResult = UseIsGroupChatEnabledModule()
	local UseIsInExperienceModuleResult = UseIsInExperienceModule()
	local UseDispatchResult = UseDispatchFunction()
	
	local function v51(ChannelId, Participants, Title, LastUpdated) --[[ Line: 106 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseDispatchResult (copy), ChangedParticipantsModule (upval)
		UseDispatchResult(ChangedParticipantsModule(ChannelId, Participants, Title, LastUpdated))
	end
	
	local function v52()
		-- upvalues: UseDispatchResult (copy), FetchChatMetadataModule (upval)
		return UseDispatchResult(FetchChatMetadataModule())
	end
	
	local function v53(p2)
		-- upvalues: UseDispatchResult (copy), FetchLatestConversationDetailsModule (upval)
		return UseDispatchResult(FetchLatestConversationDetailsModule(p2))
	end
	
	local function v54() --[[ Line: 116 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseDispatchResult (copy), GetAllFriendsAsyncModule (upval)
		UseDispatchResult(GetAllFriendsAsyncModule())
	end
	
	local function v55(p2, p3, p4)
		-- upvalues: UseDispatchResult (copy), GetNewMessagesFunction (upval)
		return UseDispatchResult(GetNewMessagesFunction(p2, p3, p4))
	end
	
	local function restartMessageReceiveTracking(ChannelId)
		-- upvalues: FFlagAppChatPerfTrackingModule (upval), FFlagAppChatMessageTTIMilestonesModule (upval), AppChatPerfTrackerModule (upval)
		if not FFlagAppChatPerfTrackingModule then return end
		local Data = { conversationId = tostring(ChannelId) }
		
		if FFlagAppChatMessageTTIMilestonesModule then
			AppChatPerfTrackerModule.cancel(AppChatPerfTrackerModule.Events.MessageReceiveTTI, Data)
			AppChatPerfTrackerModule.start(AppChatPerfTrackerModule.Events.MessageReceiveTTI, Data)
		else
			AppChatPerfTrackerModule.cancel(AppChatPerfTrackerModule.Events.MessageReceiveToRender, Data)
			AppChatPerfTrackerModule.start(AppChatPerfTrackerModule.Events.MessageReceiveToRender, Data)
		end
	end
	
	local function v57(ChannelId, Id) --[[ Line: 136 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseDispatchResult (copy), ReceivedUserTypingModule (upval)
		UseDispatchResult(ReceivedUserTypingModule(ChannelId, Id))
	end
	
	local function v58() --[[ Line: 140 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: UseDispatchResult (copy), PaginateAndRefreshConversationsModule (upval)
		UseDispatchResult(PaginateAndRefreshConversationsModule())
	end
	
	local function v59(ChannelId) --[[ Line: 144 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseDispatchResult (copy), RemovedConversationModule (upval)
		UseDispatchResult(RemovedConversationModule(ChannelId))
	end
	
	local function v60(ChannelId, Title, IsDefaultTitle, LastUpdated) --[[ Line: 147 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseDispatchResult (copy), RenamedGroupConversationModule (upval)
		UseDispatchResult(RenamedGroupConversationModule(ChannelId, Title, IsDefaultTitle, LastUpdated))
	end
	
	local JoinResult = CryoModule.Dictionary.join(Flags, p1)
	local UseRefResult = UseRefFunction({})
	local UseLocalizationResult = UseLocalizationFunction({
		networkErrorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
		removedFromConversationToastTitle = "Feature.Chat.Message.RemovedFromConversation"
	})
	local NetworkErrorText = UseLocalizationResult.networkErrorText
	local RemovedFromConversationToastTitle = UseLocalizationResult.removedFromConversationToastTitle
	local UseCallbackResult = UseCallbackFunction(function(p2, p3)
		-- upvalues: UseRefResult (copy)
		assert(UseRefResult.current, "table")
		UseRefResult.current[p2] = p3
	end, { UseRefResult.current })
	local UseCallbackResult1 = UseCallbackFunction(function()
		-- upvalues: JoinResult (copy), RoactNavigationModule (upval), EnumScreensModule (upval), NetworkErrorText (copy)
		if JoinResult.rnBypassActionSignal then
			JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
				routeName = EnumScreensModule.RoactChatToast,
				params = {
					toastProps = { toastContent = { toastTitle = NetworkErrorText } }
				}
			}))
		end
	end, { JoinResult.rnBypassActionSignal, NetworkErrorText })
	UseEffectFunction(function()
		-- upvalues: UseIsChatEnabledModuleResult (copy), JoinResult (copy), AppChatRealtimeChatEventReceiver2 (upval), RoactNavigationModule (upval), UseSelectorResult1 (copy), FormFactor (upval), EnumScreensModule (upval)
		if not UseIsChatEnabledModuleResult and JoinResult.activeConversationId and JoinResult.rnBypassActionSignal then
			AppChatRealtimeChatEventReceiver2:debug("Chat is disabled for our user, navigating away from active conversation")
			JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
				routeName = UseSelectorResult1 == FormFactor.WIDE and EnumScreensModule.EmptyConversation or EnumScreensModule.ChatLanding
			}))
		end
	end, {
		UseIsChatEnabledModuleResult,
		UseSelectorResult1,
		JoinResult.activeConversationId,
		JoinResult.rnBypassActionSignal
	})
	local UseSelectorResultEntry = if JoinResult.activeConversationId then UseSelectorResult[JoinResult.activeConversationId] else nil
	UseEffectFunction(function()
		-- upvalues: UseIsGroupChatEnabledModuleResult (copy), UseSelectorResultEntry (copy), JoinResult (copy), AppChatRealtimeChatEventReceiver2 (upval), RoactNavigationModule (upval), UseSelectorResult1 (copy), FormFactor (upval), EnumScreensModule (upval)
		if not UseIsGroupChatEnabledModuleResult and UseSelectorResultEntry and JoinResult.rnBypassActionSignal and UseSelectorResultEntry.type == "group" then
			AppChatRealtimeChatEventReceiver2:debug("Group chats are disabled and we are navigated to a group chat. Navigating to ChatLanding")
			JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
				routeName = UseSelectorResult1 == FormFactor.WIDE and EnumScreensModule.EmptyConversation or EnumScreensModule.ChatLanding
			}))
		end
	end, {
		UseIsGroupChatEnabledModuleResult,
		UseSelectorResultEntry,
		UseSelectorResult1,
		JoinResult.rnBypassActionSignal
	})
	RealtimeDeliveryModule.useRealtimeNamespace("FriendshipNotifications", function(p2)
		-- upvalues: AppChatRealtimeChatEventReceiver2 (upval), UseDispatchResult (copy), PaginateAndRefreshConversationsModule (upval), UseLocalUserIdResult (copy), FriendshipDestroyedModule (upval), UseSelectorResultEntry (copy), ConversationModule (upval), CryoModule (upval), UseSelectorResult1 (copy), FormFactor (upval), EnumScreensModule (upval), JoinResult (copy), RoactNavigationModule (upval), v58 (copy)
		local Type = p2.Type
		AppChatRealtimeChatEventReceiver2:info("Received FriendshipNotifications notification: {}", Type)
		
		if Type == "FriendshipCreated" then
			v58()
			
			return
		end
		if Type == "FriendshipDestroyed" then
			local v1: string? = nil
			
			if p2.EventArgs then
				local Text = tostring(p2.EventArgs.UserId1)
				local Text1 = tostring(p2.EventArgs.UserId2)
				
				if Text == UseLocalUserIdResult then
					Text = "localUserId"
					v1 = Text1
				end
				if Text1 == UseLocalUserIdResult then
					Text1 = "localUserId"
					v1 = Text
				end
				UseDispatchResult(FriendshipDestroyedModule({ userId1 = Text, userId2 = Text1 }))
			end
			if UseSelectorResultEntry and UseSelectorResultEntry.source == "friends" and UseSelectorResultEntry.conversationType == ConversationModule.Type.ONE_TO_ONE_CONVERSATION and CryoModule.List.findWhere(UseSelectorResultEntry.participants, function(p3): boolean
				-- upvalues: v1 (ref)
				return p3 == v1
			end) then
				JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
					routeName = if UseSelectorResult1 == FormFactor.WIDE then EnumScreensModule.EmptyConversation else EnumScreensModule.ChatLanding
				}))
			end
		end
	end, DependencyArrayFunction(UseDispatchResult, v58, UseLocalUserIdResult, UseSelectorResult1, UseSelectorResultEntry, JoinResult.rnBypassActionSignal))
	local UseCallbackResult2 = UseCallbackFunction(function()
		-- upvalues: UseSignalStateResult (copy), UseDispatchResult (copy), FetchChatMetadataModule (upval), AppChatRealtimeChatEventReceiver2 (upval), PaginateAndRefreshConversationsModule (upval), GetAllFriendsAsyncModule (upval), v58 (copy), v54 (copy)
		if UseSignalStateResult then
			UseDispatchResult(FetchChatMetadataModule()):andThen(function(Result)
				-- upvalues: AppChatRealtimeChatEventReceiver2 (upval), UseDispatchResult (upval), PaginateAndRefreshConversationsModule (upval), GetAllFriendsAsyncModule (upval), v58 (upval), v54 (upval)
				if Result then
					AppChatRealtimeChatEventReceiver2:trace("Chat is enabled for our user, refreshing conversations")
					v58()
					task.spawn(function()
						-- upvalues: UseDispatchResult (upval), GetAllFriendsAsyncModule (upval), v54 (upval)
						v54()
					end)
				else
					AppChatRealtimeChatEventReceiver2:trace("Chat is disabled for our user, no need to refresh conversations")
				end
			end)
		end
	end, { UseSignalStateResult, v58, v54, v52 })
	RealtimeDeliveryModule.useRealtimeConnectionStateChanged("CommunicationChannels", function(ConnectionState, p2)
		-- upvalues: AppChatRealtimeChatEventReceiver2 (upval), UseCallbackResult1 (copy), UseSignalStateResult (copy), UseCallbackResult2 (copy)
		AppChatRealtimeChatEventReceiver2:info("CommunicationChannels connection state transitioned to {}", (tostring(ConnectionState)))
		
		if ConnectionState == Enum.ConnectionState.Disconnected then
			AppChatRealtimeChatEventReceiver2:info("CommunicationChannels disconnected, show network error toast.")
			UseCallbackResult1()
			
			return
		end
		if ConnectionState == Enum.ConnectionState.Connected and p2 then
			AppChatRealtimeChatEventReceiver2:trace("We missed some messages while we were disconnected. The chat app was previously {}", if UseSignalStateResult then "loaded" else "unloaded")
			UseCallbackResult2()
		end
	end, DependencyArrayFunction(UseCallbackResult2, UseSignalStateResult, UseCallbackResult1))
	RealtimeDeliveryModule.useRealtimeNamespace("CommunicationChannels", function(p2)
		-- upvalues: CommunicationChannelsTypesModule (upval), AppChatRealtimeChatEventReceiver2 (upval), UseCallbackResult (copy), UseDispatchResult (copy), RemovedConversationModule (upval), JoinResult (copy), UseSelectorResult1 (copy), FormFactor (upval), EnumScreensModule (upval), RoactNavigationModule (upval), UseLocalUserIdResult (copy), RemovedFromConversationToastTitle (copy), FetchLatestConversationDetailsModule (upval), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), IsEmpty (copy), ConversationChannelsModule (upval), FriendConversationCreatedModule (upval), FFlagAppChatPerfTrackingModule (upval), restartMessageReceiveTracking (copy), GetNewMessagesFunction (upval), FFlagAppChatEnableReactions (upval), UseIsInExperienceModuleResult (copy), HandleMessageUpdatedModule (upval), ReceivedUserTypingModule (upval), v59 (copy), v57 (copy), v60 (copy), v51 (copy)
		if p2.ChannelVertical ~= "PlatformChat" then return end
		if not table.find(CommunicationChannelsTypesModule.ChannelTypeAllowlist, p2.ChannelType) then return end
		AppChatRealtimeChatEventReceiver2:info("Received CommunicationChannels notification: {}", p2.Type)
		UseCallbackResult("CommunicationChannels", p2.SequenceNumber)
		local ChannelId = p2.ChannelId
		
		if p2.Type == "ChannelDeleted" or p2.Type == "RemovedFromChannel" or p2.Type == "ChannelArchived" then
			v59(ChannelId)
			local ActiveConversationId = JoinResult.activeConversationId
			
			if ActiveConversationId ~= nil and tostring(ActiveConversationId) == p2.ChannelId and JoinResult.rnBypassActionSignal then
				JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
					routeName = if UseSelectorResult1 == FormFactor.WIDE then EnumScreensModule.EmptyConversation else EnumScreensModule.ChatLanding
				}))
			end
			if p2.Actor.Id ~= tostring(UseLocalUserIdResult) then
				JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
					routeName = EnumScreensModule.RoactChatToast,
					params = {
						toastProps = {
							toastContent = { toastTitle = RemovedFromConversationToastTitle }
						}
					}
				}))
			end
		else
			if p2.Type == "ChannelUpdated" or p2.Type == "ParticipantsAdded" or p2.Type == "ParticipantsRemoved" then
				task.spawn(function()
					-- upvalues: ChannelId (copy), UseDispatchResult (upval), FetchLatestConversationDetailsModule (upval), p2 (copy), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), AppChatRealtimeChatEventReceiver2 (upval), v60 (upval), v51 (upval)
					UseDispatchResult(FetchLatestConversationDetailsModule(ChannelId)):andThen(function(Result)
						-- upvalues: p2 (upval), ChannelId (upval), UseDispatchResult (upval), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), v60 (upval), v51 (upval)
						local Title = Result.title
						local LastUpdated = Result.lastUpdated
						
						if p2.Type == "ChannelUpdated" then
							v60(ChannelId, Title, Result.isDefaultTitle, LastUpdated)
						else
							v51(ChannelId, Result.participants, Title, LastUpdated)
						end
					end):catch(function(Err)
						-- upvalues: AppChatRealtimeChatEventReceiver2 (upval), p2 (upval)
						AppChatRealtimeChatEventReceiver2:warning(`Failure in RobloxEventReceiver->{p2.Type}, Status: {tostring(Err)}`)
					end)
				end)
				
				return
			end
			if p2.Type ~= "AddedToChannel" and p2.Type ~= "ChannelCreated" and p2.Type ~= "ChannelMarkedRead" and (p2.Type ~= "ChannelMetadataUpdated" or ChannelId == nil) and p2.Type ~= "ChannelUnarchived" then
				if p2.Type == "MessageCreated" or p2.Type == "SystemMessageCreated" then
					if not FFlagAppChatPerfTrackingModule then
						local _ = UseDispatchResult(GetNewMessagesFunction(ChannelId, p2.Actor.Id == tostring(UseLocalUserIdResult), (tick())))
						
						return
					end
					local IsIdMatch = p2.Actor.Id == tostring(UseLocalUserIdResult)
					
					if not IsIdMatch and JoinResult.activeConversationId and tostring(JoinResult.activeConversationId) == ChannelId then
						restartMessageReceiveTracking(ChannelId)
					end
					local _ = UseDispatchResult(GetNewMessagesFunction(ChannelId, IsIdMatch, (tick())))
				elseif FFlagAppChatEnableReactions and not UseIsInExperienceModuleResult and p2.Type == "MessageUpdated" then
					HandleMessageUpdatedModule(p2)
				else
					if p2.Type == "ParticipantTyping" and p2.IsTyping then
						v57(ChannelId, p2.Actor.Id)
					end
				end
			elseif IsEmpty then
				AppChatRealtimeChatEventReceiver2:debug("Received {} event while loading conversation data", p2.Type)
			else
				task.spawn(function()
					-- upvalues: ChannelId (copy), UseDispatchResult (upval), FetchLatestConversationDetailsModule (upval), p2 (copy), ConversationChannelsModule (upval), FriendConversationCreatedModule (upval), JoinResult (upval), RoactNavigationModule (upval), EnumScreensModule (upval), AppChatRealtimeChatEventReceiver2 (upval)
					UseDispatchResult(FetchLatestConversationDetailsModule(ChannelId)):andThen(function(Result)
						-- upvalues: p2 (upval), ConversationChannelsModule (upval), UseDispatchResult (upval), FriendConversationCreatedModule (upval), JoinResult (upval), RoactNavigationModule (upval), EnumScreensModule (upval)
						if (p2.Type == "ChannelCreated" or p2.Type == "ChannelUnarchived") and Result.type == "one_to_one" then
							local FriendConversationId = ConversationChannelsModule.getFriendConversationId(Result.participants)
							
							if FriendConversationId then
								UseDispatchResult(FriendConversationCreatedModule({
									newConversationId = Result.id,
									oldFriendConversationId = FriendConversationId
								}))
								
								if JoinResult.activeConversationId == FriendConversationId then
									JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
										routeName = EnumScreensModule.ChatConversation,
										params = { conversationId = Result.id }
									}))
								end
							end
						end
					end):catch(function(Err)
						-- upvalues: AppChatRealtimeChatEventReceiver2 (upval), p2 (upval)
						AppChatRealtimeChatEventReceiver2:warning("Failure in RobloxEventReceiver->{}, Status: {}", p2.Type, (tostring(Err)))
					end)
				end)
			end
		end
	end, DependencyArrayFunction(UseLocalUserIdResult, UseCallbackResult, v59, JoinResult.activeConversationId, JoinResult.rnBypassActionSignal, RemovedFromConversationToastTitle, v53, v60, v51, IsEmpty, v55, v57, UseIsInExperienceModuleResult))
	local UseMemoResult = UseMemoFunction(function()
		-- upvalues: UseSelectorResult (copy), CryoModule (upval)
		return if UseSelectorResult then CryoModule.List.filterMap(CryoModule.Dictionary.values(UseSelectorResult), function(p2)
			return if p2 and p2.id and p2.source ~= "friends" then p2.id else nil
		end) else {}
	end, { UseSelectorResult })
	RealtimeDeliveryModule.useRealtimeNamespace("ChatModerationTypeEligibility", function(p2)
		-- upvalues: AppChatRealtimeChatEventReceiver2 (upval), GetFFlagDebugUnfilteredThreadsFunction (upval), chunkAndLogString (upval), CryoModule (upval), UseMemoResult (copy), UseDispatchResult (copy), MultiGetConversationDetailsModule (upval), JoinResult (copy), AppChatNetworkingModule (upval), RefreshConversationUnfilteredThreadsDetailsModule (upval), UseIsInExperienceModuleResult (copy)
		AppChatRealtimeChatEventReceiver2:debug("Received ChatModerationTypeEligibility notification")
		local ChannelsInspected = p2.channels_inspected
		
		if not ChannelsInspected or #ChannelsInspected == 0 then return end
		if GetFFlagDebugUnfilteredThreadsFunction() then
			local Str = ""
			
			for _, Value in ChannelsInspected do
				Str = `{Str}, {Value}`
			end
			chunkAndLogString(`RTN CONVERSATIONS INSPECTED{Str}`)
		end
		local FilterResult = CryoModule.List.filter(ChannelsInspected, function(Value): number
			-- upvalues: UseMemoResult (upval)
			return table.find(UseMemoResult, Value)
		end)
		
		if #FilterResult == 0 then
			AppChatRealtimeChatEventReceiver2:debug("No filtered existing conversation IDs found in ChatModerationTypeEligibility notification")
			
			return
		end
		if GetFFlagDebugUnfilteredThreadsFunction() then
			local Str1 = ""
			
			for _, Value1 in FilterResult do
				Str1 = `{Str1}, {Value1}`
			end
			chunkAndLogString(`RTN FILTERED CONVERSATIONS{Str1}`)
		end
		UseDispatchResult(MultiGetConversationDetailsModule(FilterResult)):catch(function(Err)
			-- upvalues: AppChatRealtimeChatEventReceiver2 (upval)
			AppChatRealtimeChatEventReceiver2:warning("NetworkingChat failure in " .. "ChatEventReceiver->ChatModerationTypeEligibility->MultiGetConversationDetails, Status: " .. tostring(Err))
		end)
		
		if not JoinResult.activeConversationId then return end
		if table.find(ChannelsInspected, JoinResult.activeConversationId) then
			UseDispatchResult(AppChatNetworkingModule.rodux.GetConversationsParticipantsMetadata.API({ JoinResult.activeConversationId })):catch(function(Err)
				-- upvalues: AppChatRealtimeChatEventReceiver2 (upval)
				AppChatRealtimeChatEventReceiver2:warning("NetworkingChat failure in " .. "ChatEventReceiver->ChatModerationTypeEligibility->GetConversationsParticipantsMetadata, Status: " .. tostring(Err))
			end)
			UseDispatchResult(RefreshConversationUnfilteredThreadsDetailsModule(JoinResult.activeConversationId, UseIsInExperienceModuleResult))
		end
	end, DependencyArrayFunction(UseDispatchResult, JoinResult.activeConversationId, UseMemoResult))
	RealtimeDeliveryModule.useRealtimeNamespace("EligibilityStatusChanged", function(_)
		-- upvalues: AppChatRealtimeChatEventReceiver2 (upval), UseDispatchResult (copy), AppChatNetworkingModule (upval), UseIsInExperienceModuleResult (copy)
		AppChatRealtimeChatEventReceiver2:info("Received EligibilityStatusChanged notification")
		UseDispatchResult(AppChatNetworkingModule.rodux.GetChatLandingModal.API(UseIsInExperienceModuleResult)):catch(function(Err)
			-- upvalues: AppChatRealtimeChatEventReceiver2 (upval)
			AppChatRealtimeChatEventReceiver2:warning("NetworkingChat failure in ChatEventReceiver->EligibilityStatusChanged->GetChatLandingModal request. Status: {}", (tostring(Err)))
		end)
	end, DependencyArrayFunction(UseDispatchResult, UseIsInExperienceModuleResult))
	UseChatTrustedConnectionsEventsModule({ activeConversationId = JoinResult.activeConversationId })
	
	return {}
end

return ChatEventReceiver2