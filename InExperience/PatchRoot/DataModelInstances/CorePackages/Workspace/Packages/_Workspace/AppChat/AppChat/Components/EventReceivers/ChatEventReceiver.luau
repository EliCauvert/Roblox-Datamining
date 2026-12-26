-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

if require(Parent.SharedFlags).FFlagAppChatMigrateChatEventReceiver then
	return (require(script.Parent.ChatEventReceiver2))
else
	local LocalizationModule = require(Parent.Localization)
	local ReactModule = require(Parent.React)
	local RoactNavigationModule = require(Parent.RoactNavigation)
	local RoactUtilsModule = require(Parent.RoactUtils)
	local CryoModule = require(Parent.Cryo)
	local AppChatNetworkingModule = require(Parent.AppChatNetworking)
	local UseCallbackFunction = ReactModule.useCallback
	local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
	local UseEffectFunction = ReactModule.useEffect
	local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
	local UseMemoFunction = ReactModule.useMemo
	local UseRefFunction = ReactModule.useRef
	local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
	local FormFactor = require(Parent.FormFactor).Enums.FormFactor
	local AppChatRealtime = require(AppChat.Logger):new("AppChat.Realtime")
	local ConversationModule = require(AppChat.Models.Conversation)
	local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
	local ChangedParticipantsModule = require(AppChat.Conversations.Actions.ChangedParticipants)
	local ReceivedUserTypingModule = require(AppChat.Conversations.Actions.ReceivedUserTyping)
	local RemovedConversationModule = require(AppChat.Conversations.Actions.RemovedConversation)
	local RenamedGroupConversationModule = require(AppChat.Conversations.Actions.RenamedGroupConversation)
	local SetConnectionStateModule = require(AppChat.Actions.SetConnectionState)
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
	local _ = require(script.Parent.ChatMigrationTypes)
	local UseChatTrustedConnectionsEventsModule = require(AppChat.Components.EventReceivers.useChatTrustedConnectionsEvents)
	local GetFFlagDebugUnfilteredThreadsFunction = require(Parent.SharedFlags).getFFlagDebugUnfilteredThreads
	local FFlagRemoveUnusedConnectionStateRoduxSlice = require(Parent.SharedFlags).FFlagRemoveUnusedConnectionStateRoduxSlice
	local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
	local GetAppLoadedStoreModule = require(AppChat.Stores.GetAppLoadedStore)
	local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
	
	local function chunkAndLogString(Message: string)
		-- upvalues: AppChatRealtime (copy)
		local Segments = {}
		
		for i = 1, #Message, 800 do
			table.insert(Segments, Message:sub(i, i + 800 - 1))
		end
		for _, Segment in Segments do
			AppChatRealtime:debug(Segment)
		end
	end
	
	local Flags = { handlesAppShellNotifications = true }
	
	function ChatEventReceiver(p1)
		-- upvalues: UseEffectFunction (copy), AppChatRealtime (copy), UseSignalStateFunction (copy), GetAppLoadedStoreModule (copy), UseSelectorFunction (copy), UseCallbackFunction (copy), CryoModule (copy), UseLocalUserIdFunction (copy), UseIsChatEnabledModule (copy), UseIsGroupChatEnabledModule (copy), UseIsInExperienceModule (copy), UseDispatchFunction (copy), ChangedParticipantsModule (copy), FetchChatMetadataModule (copy), FetchLatestConversationDetailsModule (copy), GetAllFriendsAsyncModule (copy), GetNewMessagesFunction (copy), FFlagAppChatPerfTrackingModule (copy), FFlagAppChatMessageTTIMilestonesModule (copy), AppChatPerfTrackerModule (copy), ReceivedUserTypingModule (copy), PaginateAndRefreshConversationsModule (copy), RemovedConversationModule (copy), RenamedGroupConversationModule (copy), SetConnectionStateModule (copy), Flags (copy), UseRefFunction (copy), UseLocalizationFunction (copy), RoactNavigationModule (copy), EnumScreensModule (copy), FormFactor (copy), FriendshipDestroyedModule (copy), ConversationModule (copy), FFlagRemoveUnusedConnectionStateRoduxSlice (copy), CommunicationChannelsTypesModule (copy), ConversationChannelsModule (copy), FriendConversationCreatedModule (copy), FFlagAppChatEnableReactions (copy), HandleMessageUpdatedModule (copy), UseMemoFunction (copy), GetFFlagDebugUnfilteredThreadsFunction (copy), chunkAndLogString (copy), MultiGetConversationDetailsModule (copy), AppChatNetworkingModule (copy), RefreshConversationUnfilteredThreadsDetailsModule (copy), UseChatTrustedConnectionsEventsModule (copy)
		UseEffectFunction(function()
			-- upvalues: AppChatRealtime (upval)
			AppChatRealtime:info("ChatEventReceiver mounted")
			
			return function()
				-- upvalues: AppChatRealtime (upval)
				AppChatRealtime:info("ChatEventReceiver unmounted")
			end
		end, {})
		local UseSignalStateResult = UseSignalStateFunction(GetAppLoadedStoreModule(false).getAppLoaded)
		local UseSelectorResult = UseSelectorFunction(UseCallbackFunction(function(p2)
			return p2.ChatAppReducer.Conversations
		end, {}))
		local UseSelectorResult1 = UseSelectorFunction(UseCallbackFunction(function(p2)
			return p2.FormFactor
		end, {}))
		local UseSelectorResult2 = UseSelectorFunction(UseCallbackFunction(function(p2)
			return p2.Users
		end, {}))
		local IsEmpty = CryoModule.isEmpty(UseSelectorResult)
		local UseLocalUserIdResult = UseLocalUserIdFunction()
		local UseIsChatEnabledModuleResult = UseIsChatEnabledModule()
		local UseIsGroupChatEnabledModuleResult = UseIsGroupChatEnabledModule()
		local UseIsInExperienceModuleResult = UseIsInExperienceModule()
		local UseDispatchResult = UseDispatchFunction()
		
		local function v54(ChannelId, Participants, Title, LastUpdated) --[[ Line: 119 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UseDispatchResult (copy), ChangedParticipantsModule (upval)
			UseDispatchResult(ChangedParticipantsModule(ChannelId, Participants, Title, LastUpdated))
		end
		
		local function v55()
			-- upvalues: UseDispatchResult (copy), FetchChatMetadataModule (upval)
			return UseDispatchResult(FetchChatMetadataModule())
		end
		
		local function v56(p2)
			-- upvalues: UseDispatchResult (copy), FetchLatestConversationDetailsModule (upval)
			return UseDispatchResult(FetchLatestConversationDetailsModule(p2))
		end
		
		local function v57() --[[ Line: 129 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseDispatchResult (copy), GetAllFriendsAsyncModule (upval)
			UseDispatchResult(GetAllFriendsAsyncModule())
		end
		
		local function v58(p2, p3, p4)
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
		
		local function v60(ChannelId, Id) --[[ Line: 149 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UseDispatchResult (copy), ReceivedUserTypingModule (upval)
			UseDispatchResult(ReceivedUserTypingModule(ChannelId, Id))
		end
		
		local function v61() --[[ Line: 153 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UseDispatchResult (copy), PaginateAndRefreshConversationsModule (upval)
			UseDispatchResult(PaginateAndRefreshConversationsModule())
		end
		
		local function v62(ChannelId) --[[ Line: 157 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UseDispatchResult (copy), RemovedConversationModule (upval)
			UseDispatchResult(RemovedConversationModule(ChannelId))
		end
		
		local function v63(ChannelId, Title, IsDefaultTitle, LastUpdated) --[[ Line: 160 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UseDispatchResult (copy), RenamedGroupConversationModule (upval)
			UseDispatchResult(RenamedGroupConversationModule(ChannelId, Title, IsDefaultTitle, LastUpdated))
		end
		
		local function v64(Current) --[[ Line: 163 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseDispatchResult (copy), SetConnectionStateModule (upval)
			UseDispatchResult(SetConnectionStateModule(Current))
		end
		
		local JoinResult = CryoModule.Dictionary.join(Flags, p1)
		local RobloxEventReceiver = JoinResult.robloxEventReceiver
		local UseRefResult = UseRefFunction({})
		local UseRefResult1 = UseRefFunction(Enum.ConnectionState.Connected)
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
			-- upvalues: RobloxEventReceiver (copy), UseCallbackResult (copy), AppChatRealtime (upval), UseDispatchResult (copy), RemovedConversationModule (upval), JoinResult (copy), RoactNavigationModule (upval), UseSelectorResult1 (copy), FormFactor (upval), EnumScreensModule (upval), RemovedFromConversationToastTitle (copy), FetchLatestConversationDetailsModule (upval), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), IsEmpty (copy), FFlagAppChatPerfTrackingModule (upval), restartMessageReceiveTracking (copy), GetNewMessagesFunction (upval), ReceivedUserTypingModule (upval), v62 (copy), v60 (copy), v63 (copy), v54 (copy)
			local ChatNotifications = RobloxEventReceiver:observeEvent("ChatNotifications", function(Player, p2, _)
				-- upvalues: UseCallbackResult (upval), AppChatRealtime (upval), UseDispatchResult (upval), RemovedConversationModule (upval), JoinResult (upval), RoactNavigationModule (upval), UseSelectorResult1 (upval), FormFactor (upval), EnumScreensModule (upval), RemovedFromConversationToastTitle (upval), FetchLatestConversationDetailsModule (upval), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), IsEmpty (upval), FFlagAppChatPerfTrackingModule (upval), restartMessageReceiveTracking (upval), GetNewMessagesFunction (upval), ReceivedUserTypingModule (upval), v62 (upval), v60 (upval), v63 (upval), v54 (upval)
				UseCallbackResult("ChatNotifications", Player.SequenceNumber)
				local Type = Player.Type or p2
				AppChatRealtime:info("Received chat notification: {}", Type)
				local Text: string = Player.ConversationId and tostring(Player.ConversationId) or ""
				
				if Type == "RemovedFromConversation" or Type == "ConversationRemoved" then
					v62(Text)
					local ActiveConversationId = JoinResult.activeConversationId
					
					if ActiveConversationId ~= nil and tostring(ActiveConversationId) == Text and JoinResult.rnBypassActionSignal then
						JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
							routeName = UseSelectorResult1 == FormFactor.WIDE and EnumScreensModule.EmptyConversation or EnumScreensModule.ChatLanding
						}))
					end
					if Type == "RemovedFromConversation" then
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
					if Type == "ConversationTitleChanged" or Type == "ParticipantAdded" or Type == "ParticipantLeft" then
						task.spawn(function()
							-- upvalues: Text (copy), UseDispatchResult (upval), FetchLatestConversationDetailsModule (upval), Type (copy), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), AppChatRealtime (upval), v63 (upval), v54 (upval)
							UseDispatchResult(FetchLatestConversationDetailsModule(Text)):andThen(function(Result)
								-- upvalues: Type (upval), Text (upval), UseDispatchResult (upval), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), v63 (upval), v54 (upval)
								local Title = Result.title
								local LastUpdated = Result.lastUpdated
								
								if Type == "ConversationTitleChanged" then
									v63(Text, Title, Result.isDefaultTitle, LastUpdated)
								else
									v54(Text, Result.participants, Title, LastUpdated)
								end
							end):catch(function(Err)
								-- upvalues: AppChatRealtime (upval), Type (upval)
								AppChatRealtime:warning(`NetworkingChat failure in RobloxEventReceiver->{Type}, Status: {tostring(Err)}`)
							end)
						end)
						
						return
					end
					if Type ~= "AddedToConversation" and Type ~= "NewConversation" then
						if Type == "NewMessage" then
							if FFlagAppChatPerfTrackingModule and JoinResult.activeConversationId and tostring(JoinResult.activeConversationId) == Text then
								restartMessageReceiveTracking(Text)
							end
							local _ = UseDispatchResult(GetNewMessagesFunction(Text, false, (tick())))
						elseif Type == "NewMessageBySelf" then
							local _ = UseDispatchResult(GetNewMessagesFunction(Text, true, (tick())))
						else
							if Type == "ParticipantTyping" then
								v60(Text, tostring(Player.UserId))
							end
						end
					elseif IsEmpty then
						AppChatRealtime:debug(`Received {Type} event while loading conversation data`)
					else
						task.spawn(function()
							-- upvalues: Text (copy), UseDispatchResult (upval), FetchLatestConversationDetailsModule (upval), AppChatRealtime (upval), Type (copy)
							UseDispatchResult(FetchLatestConversationDetailsModule(Text)):catch(function(Err)
								-- upvalues: AppChatRealtime (upval), Type (upval)
								AppChatRealtime:warning(`NetworkingChat failure in RobloxEventReceiver->{Type}, Status: {tostring(Err)}`)
							end)
						end)
					end
				end
			end)
			
			return function()
				-- upvalues: ChatNotifications (copy)
				if ChatNotifications and ChatNotifications.disconnect then
					ChatNotifications:disconnect()
				end
			end
		end, {
			UseDispatchResult, UseCallbackResult, JoinResult.activeConversationId,
			JoinResult.rnBypassActionSignal, IsEmpty, UseSelectorResult1,
			UseSelectorResult2
		})
		UseEffectFunction(function()
			-- upvalues: UseIsChatEnabledModuleResult (copy), JoinResult (copy), AppChatRealtime (upval), RoactNavigationModule (upval), UseSelectorResult1 (copy), FormFactor (upval), EnumScreensModule (upval)
			if not UseIsChatEnabledModuleResult and JoinResult.activeConversationId and JoinResult.rnBypassActionSignal then
				AppChatRealtime:debug("Chat is disabled for our user, navigating away from active conversation")
				JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
					routeName = UseSelectorResult1 == FormFactor.WIDE and EnumScreensModule.EmptyConversation or EnumScreensModule.ChatLanding
				}))
			end
		end, { UseIsChatEnabledModuleResult })
		local UseSelectorResultEntry = if JoinResult.activeConversationId then UseSelectorResult[JoinResult.activeConversationId] else nil
		UseEffectFunction(function()
			-- upvalues: UseIsGroupChatEnabledModuleResult (copy), UseSelectorResultEntry (copy), JoinResult (copy), AppChatRealtime (upval), RoactNavigationModule (upval), UseSelectorResult1 (copy), FormFactor (upval), EnumScreensModule (upval)
			if not UseIsGroupChatEnabledModuleResult and UseSelectorResultEntry and JoinResult.rnBypassActionSignal and UseSelectorResultEntry.type == "group" then
				AppChatRealtime:debug("Group chats are disabled and we are navigated to a group chat. Navigating to ChatLanding")
				JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
					routeName = UseSelectorResult1 == FormFactor.WIDE and EnumScreensModule.EmptyConversation or EnumScreensModule.ChatLanding
				}))
			end
		end, {
			UseIsGroupChatEnabledModuleResult,
			UseSelectorResultEntry
		})
		UseEffectFunction(function()
			-- upvalues: RobloxEventReceiver (copy), AppChatRealtime (upval), UseDispatchResult (copy), PaginateAndRefreshConversationsModule (upval), UseLocalUserIdResult (copy), FriendshipDestroyedModule (upval), UseSelectorResultEntry (copy), ConversationModule (upval), CryoModule (upval), UseSelectorResult1 (copy), FormFactor (upval), EnumScreensModule (upval), JoinResult (copy), RoactNavigationModule (upval), v61 (copy)
			local FriendshipNotifications = RobloxEventReceiver:observeEvent("FriendshipNotifications", function(p2, _)
				-- upvalues: AppChatRealtime (upval), UseDispatchResult (upval), PaginateAndRefreshConversationsModule (upval), UseLocalUserIdResult (upval), FriendshipDestroyedModule (upval), UseSelectorResultEntry (upval), ConversationModule (upval), CryoModule (upval), UseSelectorResult1 (upval), FormFactor (upval), EnumScreensModule (upval), JoinResult (upval), RoactNavigationModule (upval), v61 (upval)
				local Type = p2.Type
				AppChatRealtime:info("Received friendship notification: {}", Type)
				
				if Type == "FriendshipCreated" then
					v61()
					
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
			end)
			
			return function()
				-- upvalues: FriendshipNotifications (copy)
				if FriendshipNotifications and FriendshipNotifications.disconnect then
					FriendshipNotifications:disconnect()
				end
			end
		end, {
			UseDispatchResult, v61, UseLocalUserIdResult, UseSelectorResult1,
			UseSelectorResultEntry, JoinResult.rnBypassActionSignal
		})
		UseEffectFunction(function()
			-- upvalues: RobloxEventReceiver (copy), AppChatRealtime (upval), UseDispatchResult (copy), RemovedConversationModule (upval), FetchLatestConversationDetailsModule (upval), JoinResult (copy), RoactNavigationModule (upval), EnumScreensModule (upval)
			local ChatMigration = RobloxEventReceiver:observeEvent("ChatMigration", function(p2, _)
				-- upvalues: AppChatRealtime (upval), UseDispatchResult (upval), RemovedConversationModule (upval), FetchLatestConversationDetailsModule (upval), JoinResult (upval), RoactNavigationModule (upval), EnumScreensModule (upval)
				local Type = p2.Type
				AppChatRealtime:info("Received chat migration notification: {}", Type)
				local ChannelId = nil
				local ConversationId = nil
				
				if Type == "ConversationBackfilled" then
					ChannelId = p2.ConversationId
					ConversationId = p2.ChannelId
				else
					if Type ~= "ConversationReset" then
						AppChatRealtime:warning(`ChatEventReceiver: unknown notification {Type}`)
						
						return
					end
					ChannelId = p2.ChannelId
					ConversationId = p2.ConversationId
				end
				UseDispatchResult(RemovedConversationModule(ChannelId))
				UseDispatchResult(FetchLatestConversationDetailsModule(ConversationId)):catch(function(Err)
					-- upvalues: AppChatRealtime (upval), Type (copy)
					AppChatRealtime:warning(`NetworkingChat failure in RobloxEventReceiver->{Type}, Status: {tostring(Err)}`)
				end)
				
				if JoinResult.activeConversationId and ChannelId and tostring(JoinResult.activeConversationId) == ChannelId and JoinResult.rnBypassActionSignal then
					JoinResult.rnBypassActionSignal:fire(RoactNavigationModule.Actions.navigate({
						routeName = EnumScreensModule.ChatConversation,
						params = { conversationId = ConversationId }
					}))
				end
			end)
			
			return function()
				-- upvalues: ChatMigration (copy)
				if ChatMigration and ChatMigration.disconnect then
					ChatMigration:disconnect()
				end
			end
		end, {
			UseDispatchResult,
			JoinResult.activeConversationId,
			JoinResult.rnBypassActionSignal,
			v56
		})
		local UseCallbackResult2 = UseCallbackFunction(function()
			-- upvalues: UseSignalStateResult (copy), UseDispatchResult (copy), FetchChatMetadataModule (upval), AppChatRealtime (upval), PaginateAndRefreshConversationsModule (upval), GetAllFriendsAsyncModule (upval), v61 (copy), v57 (copy)
			if UseSignalStateResult then
				UseDispatchResult(FetchChatMetadataModule()):andThen(function(Result)
					-- upvalues: AppChatRealtime (upval), UseDispatchResult (upval), PaginateAndRefreshConversationsModule (upval), GetAllFriendsAsyncModule (upval), v61 (upval), v57 (upval)
					if Result then
						AppChatRealtime:trace("Chat is enabled for our user, refreshing conversations")
						v61()
						task.spawn(function()
							-- upvalues: UseDispatchResult (upval), GetAllFriendsAsyncModule (upval), v57 (upval)
							v57()
						end)
					else
						AppChatRealtime:trace("Chat is disabled for our user, no need to refresh conversations")
					end
				end)
			end
		end, { UseSignalStateResult, v61, v57, v55 })
		UseEffectFunction(function()
			-- upvalues: RobloxEventReceiver (copy), AppChatRealtime (upval), FFlagRemoveUnusedConnectionStateRoduxSlice (upval), UseDispatchResult (copy), SetConnectionStateModule (upval), UseRefResult1 (copy), UseRefResult (copy), UseSignalStateResult (copy), UseCallbackResult2 (copy), v64 (copy)
			local SignalR = RobloxEventReceiver:observeEvent("signalR", function(Current, _, p2)
				-- upvalues: AppChatRealtime (upval), FFlagRemoveUnusedConnectionStateRoduxSlice (upval), UseDispatchResult (upval), SetConnectionStateModule (upval), UseRefResult1 (upval), UseRefResult (upval), UseSignalStateResult (upval), UseCallbackResult2 (upval), v64 (upval)
				AppChatRealtime:info("SignalR connection state transitioned to {}", (tostring(Current)))
				
				if not FFlagRemoveUnusedConnectionStateRoduxSlice then
					v64(Current)
				end
				UseRefResult1.current = Current
				
				if Current == Enum.ConnectionState.Connected and p2 and (UseRefResult.current == nil or UseRefResult.current.ChatNotifications ~= p2.ChatNotifications or UseRefResult.current.CommunicationChannels ~= p2.CommunicationChannels) then
					AppChatRealtime:trace("We missed some messages while we were disconnected. The chat app was previously {}", if UseSignalStateResult then "loaded" else "unloaded")
					UseCallbackResult2()
				end
			end)
			
			return function()
				-- upvalues: SignalR (copy)
				if SignalR and SignalR.disconnect then
					SignalR:disconnect()
				end
			end
		end, {
			UseDispatchResult,
			UseRefResult1,
			UseRefResult,
			UseCallbackResult1,
			UseSignalStateResult
		})
		UseEffectFunction(function()
			-- upvalues: RobloxEventReceiver (copy), CommunicationChannelsTypesModule (upval), AppChatRealtime (upval), UseCallbackResult (copy), UseDispatchResult (copy), RemovedConversationModule (upval), JoinResult (copy), UseSelectorResult1 (copy), FormFactor (upval), EnumScreensModule (upval), RoactNavigationModule (upval), UseLocalUserIdResult (copy), RemovedFromConversationToastTitle (copy), FetchLatestConversationDetailsModule (upval), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), IsEmpty (copy), ConversationChannelsModule (upval), FriendConversationCreatedModule (upval), FFlagAppChatPerfTrackingModule (upval), restartMessageReceiveTracking (copy), GetNewMessagesFunction (upval), FFlagAppChatEnableReactions (upval), UseIsInExperienceModuleResult (copy), HandleMessageUpdatedModule (upval), ReceivedUserTypingModule (upval), v62 (copy), v60 (copy), v63 (copy), v54 (copy)
			local CommunicationChannels = RobloxEventReceiver:observeEvent("CommunicationChannels", function(p2, _)
				-- upvalues: CommunicationChannelsTypesModule (upval), AppChatRealtime (upval), UseCallbackResult (upval), UseDispatchResult (upval), RemovedConversationModule (upval), JoinResult (upval), UseSelectorResult1 (upval), FormFactor (upval), EnumScreensModule (upval), RoactNavigationModule (upval), UseLocalUserIdResult (upval), RemovedFromConversationToastTitle (upval), FetchLatestConversationDetailsModule (upval), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), IsEmpty (upval), ConversationChannelsModule (upval), FriendConversationCreatedModule (upval), FFlagAppChatPerfTrackingModule (upval), restartMessageReceiveTracking (upval), GetNewMessagesFunction (upval), FFlagAppChatEnableReactions (upval), UseIsInExperienceModuleResult (upval), HandleMessageUpdatedModule (upval), ReceivedUserTypingModule (upval), v62 (upval), v60 (upval), v63 (upval), v54 (upval)
				if p2.ChannelVertical ~= "PlatformChat" then return end
				if not table.find(CommunicationChannelsTypesModule.ChannelTypeAllowlist, p2.ChannelType) then return end
				AppChatRealtime:info("Received channels notification: {}", p2.Type)
				UseCallbackResult("CommunicationChannels", p2.SequenceNumber)
				local ChannelId = p2.ChannelId
				
				if p2.Type == "ChannelDeleted" or p2.Type == "RemovedFromChannel" or p2.Type == "ChannelArchived" then
					v62(ChannelId)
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
							-- upvalues: ChannelId (copy), UseDispatchResult (upval), FetchLatestConversationDetailsModule (upval), p2 (copy), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), AppChatRealtime (upval), v63 (upval), v54 (upval)
							UseDispatchResult(FetchLatestConversationDetailsModule(ChannelId)):andThen(function(Result)
								-- upvalues: p2 (upval), ChannelId (upval), UseDispatchResult (upval), RenamedGroupConversationModule (upval), ChangedParticipantsModule (upval), v63 (upval), v54 (upval)
								local Title = Result.title
								local LastUpdated = Result.lastUpdated
								
								if p2.Type == "ChannelUpdated" then
									v63(ChannelId, Title, Result.isDefaultTitle, LastUpdated)
								else
									v54(ChannelId, Result.participants, Title, LastUpdated)
								end
							end):catch(function(Err)
								-- upvalues: AppChatRealtime (upval), p2 (upval)
								AppChatRealtime:warning(`Failure in RobloxEventReceiver->{p2.Type}, Status: {tostring(Err)}`)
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
								v60(ChannelId, p2.Actor.Id)
							end
						end
					elseif IsEmpty then
						AppChatRealtime:debug("Received {} event while loading conversation data", p2.Type)
					else
						task.spawn(function()
							-- upvalues: ChannelId (copy), UseDispatchResult (upval), FetchLatestConversationDetailsModule (upval), p2 (copy), ConversationChannelsModule (upval), FriendConversationCreatedModule (upval), JoinResult (upval), RoactNavigationModule (upval), EnumScreensModule (upval), AppChatRealtime (upval)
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
								-- upvalues: AppChatRealtime (upval), p2 (upval)
								AppChatRealtime:warning("Failure in RobloxEventReceiver->{}, Status: {}", p2.Type, (tostring(Err)))
							end)
						end)
					end
				end
			end)
			
			return function()
				-- upvalues: CommunicationChannels (copy)
				if CommunicationChannels and CommunicationChannels.disconnect then
					CommunicationChannels:disconnect()
				end
			end
		end, {
			UseLocalUserIdResult, RobloxEventReceiver, UseCallbackResult, v62,
			JoinResult.activeConversationId, JoinResult.rnBypassActionSignal,
			RemovedFromConversationToastTitle, v56, v63, v54, IsEmpty, v58, v60,
			UseCallbackResult2, UseIsInExperienceModuleResult
		})
		local UseMemoResult = UseMemoFunction(function()
			-- upvalues: UseSelectorResult (copy), CryoModule (upval)
			return if UseSelectorResult then CryoModule.List.filterMap(CryoModule.Dictionary.values(UseSelectorResult), function(p2)
				return if p2 and p2.id and p2.source ~= "friends" then p2.id else nil
			end) else {}
		end, { UseSelectorResult })
		UseEffectFunction(function()
			-- upvalues: RobloxEventReceiver (copy), AppChatRealtime (upval), GetFFlagDebugUnfilteredThreadsFunction (upval), chunkAndLogString (upval), CryoModule (upval), UseMemoResult (copy), UseDispatchResult (copy), MultiGetConversationDetailsModule (upval), JoinResult (copy), AppChatNetworkingModule (upval), RefreshConversationUnfilteredThreadsDetailsModule (upval), UseIsInExperienceModuleResult (copy)
			local ChatModerationTypeEligibility = RobloxEventReceiver:observeEvent("ChatModerationTypeEligibility", function(p2, _)
				-- upvalues: AppChatRealtime (upval), GetFFlagDebugUnfilteredThreadsFunction (upval), chunkAndLogString (upval), CryoModule (upval), UseMemoResult (upval), UseDispatchResult (upval), MultiGetConversationDetailsModule (upval), JoinResult (upval), AppChatNetworkingModule (upval), RefreshConversationUnfilteredThreadsDetailsModule (upval), UseIsInExperienceModuleResult (upval)
				AppChatRealtime:debug("Received ChatModerationTypeEligibility notification")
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
					AppChatRealtime:debug("No filtered existing conversation IDs found in ChatModerationTypeEligibility notification")
					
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
					-- upvalues: AppChatRealtime (upval)
					AppChatRealtime:warning("NetworkingChat failure in " .. "ChatEventReceiver->ChatModerationTypeEligibility->MultiGetConversationDetails, Status: " .. tostring(Err))
				end)
				
				if not JoinResult.activeConversationId then return end
				if table.find(ChannelsInspected, JoinResult.activeConversationId) then
					UseDispatchResult(AppChatNetworkingModule.rodux.GetConversationsParticipantsMetadata.API({ JoinResult.activeConversationId })):catch(function(Err)
						-- upvalues: AppChatRealtime (upval)
						AppChatRealtime:warning("NetworkingChat failure in " .. "ChatEventReceiver->ChatModerationTypeEligibility->GetConversationsParticipantsMetadata, Status: " .. tostring(Err))
					end)
					UseDispatchResult(RefreshConversationUnfilteredThreadsDetailsModule(JoinResult.activeConversationId, UseIsInExperienceModuleResult))
				end
			end)
			
			return function()
				-- upvalues: ChatModerationTypeEligibility (copy)
				if ChatModerationTypeEligibility and ChatModerationTypeEligibility.disconnect then
					ChatModerationTypeEligibility:disconnect()
				end
			end
		end, {
			UseDispatchResult,
			JoinResult.activeConversationId,
			UseMemoResult
		})
		UseEffectFunction(function()
			-- upvalues: RobloxEventReceiver (copy), AppChatRealtime (upval), UseDispatchResult (copy), AppChatNetworkingModule (upval), UseIsInExperienceModuleResult (copy)
			local EligibilityStatusChanged = RobloxEventReceiver:observeEvent("EligibilityStatusChanged", function(_, _)
				-- upvalues: AppChatRealtime (upval), UseDispatchResult (upval), AppChatNetworkingModule (upval), UseIsInExperienceModuleResult (upval)
				AppChatRealtime:info("Received EligibilityStatusChanged notification")
				UseDispatchResult(AppChatNetworkingModule.rodux.GetChatLandingModal.API(UseIsInExperienceModuleResult)):catch(function(Err)
					-- upvalues: AppChatRealtime (upval)
					AppChatRealtime:warning("Error in GetChatLandingModal request. Error: {}", (tostring(Err)))
				end)
			end)
			
			return function()
				-- upvalues: EligibilityStatusChanged (copy)
				if EligibilityStatusChanged and EligibilityStatusChanged.disconnect then
					EligibilityStatusChanged:disconnect()
				end
			end
		end, { UseDispatchResult })
		UseChatTrustedConnectionsEventsModule({ activeConversationId = JoinResult.activeConversationId })
		
		return {}
	end
	
	return ChatEventReceiver
end