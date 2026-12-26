-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ActionHandlers = require(Parent.SignalsMiddleware).ActionHandlers
local FFlagAppChatUseSignalsForChatSettingsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local FFlagAppChatUseSignalsForModalsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)

local function isAuthenticatedUserId(UserId): boolean --[[ Line: 47 | Recovered 1 call inlined by the compiler ]]
	if typeof(UserId) == "string" and UserId ~= "" then
		local Number: number? = tonumber(UserId)
		
		return Number == nil or Number > 0
	else
		return false
	end
end

local function getModalsStore()
	-- upvalues: AppChat (copy)
	return require(AppChat.Stores.GetModalsStore)(false)
end

local function registerModalsHandlers(p1)
	-- upvalues: ActionHandlers (copy), AppChat (copy), Parent (copy)
	ActionHandlers.register(p1, "GetChatLandingModal_Succeeded", function(p2): boolean
		-- upvalues: AppChat (upval)
		if p2.responseBody ~= nil then
			require(AppChat.Stores.GetModalsStore)(false).setChatLandingModal(p2.responseBody)
		end
		return false
	end)
	ActionHandlers.register(p1, "GetModalSequence_Succeeded", function(p2): boolean
		-- upvalues: AppChat (upval), Parent (upval)
		local PostBody = p2.postBody
		local ConversationId = PostBody and PostBody.conversation_id
		local FriendId = PostBody and PostBody.friend_id
		
		if FriendId and not ConversationId then
			ConversationId = require(AppChat.Models.ConversationChannels).getFriendConversationId({ FriendId })
		end
		local ModalSequence = require(Parent.AppChatNetworking).Constants.ModalSequence
		local ModalSequence1 = PostBody and PostBody.modal_sequence
		
		if ModalSequence1 == ModalSequence.ConversationOverlay then
			if ConversationId and p2.responseBody ~= nil then
				require(AppChat.Stores.GetModalsStore)(false).setConversationOverlay(ConversationId, p2.responseBody)
			end
		elseif ModalSequence1 == ModalSequence.ConversationTopModal then
			if ConversationId and p2.responseBody ~= nil then
				require(AppChat.Stores.GetModalsStore)(false).setConversationTopModal(ConversationId, p2.responseBody)
			end
		elseif ModalSequence1 == ModalSequence.ConversationBottomModal then
			if ConversationId and p2.responseBody ~= nil then
				require(AppChat.Stores.GetModalsStore)(false).setConversationBottomModal(ConversationId, p2.responseBody)
			end
		else
			require(AppChat.Logger):warning(`GetModalSequence.Succeeded with unsupported modal sequence: {ModalSequence1}`)
		end
		return false
	end)
	ActionHandlers.register(p1, "GetPendingStateModal_Succeeded", function(p2): boolean
		-- upvalues: AppChat (upval)
		local ConversationId = p2.postBody and p2.postBody.conversation_id
		
		if ConversationId and p2.responseBody ~= nil then
			require(AppChat.Stores.GetModalsStore)(false).setPendingStateModal(ConversationId, p2.responseBody)
		end
		return false
	end)
	ActionHandlers.register(p1, "DismissedChatModal", function(p2): boolean
		-- upvalues: AppChat (upval)
		require(AppChat.Stores.GetModalsStore)(false).dismissedChatModal(p2.modalSequence, p2.key)
		
		return false
	end)
	ActionHandlers.register(p1, "DismissedAllConversationModalsForSequence", function(p2): boolean
		-- upvalues: AppChat (upval)
		require(AppChat.Stores.GetModalsStore)(false).dismissedAllConversationModalsForSequence(p2.modalSequence)
		
		return false
	end)
	ActionHandlers.register(p1, "RemovedConversation", function(p2): boolean
		-- upvalues: AppChat (upval)
		require(AppChat.Stores.GetModalsStore)(false).removedConversation(p2.conversationId)
		
		return false
	end)
	ActionHandlers.register(p1, "FriendConversationCreated", function(p2): boolean
		-- upvalues: AppChat (upval)
		require(AppChat.Stores.GetModalsStore)(false).friendConversationCreated(p2.oldFriendConversationId, p2.newConversationId)
		
		return false
	end)
	ActionHandlers.register(p1, "DEBUG_ShowChatLandingAgeVerifiedTimedModal", function(): boolean
		-- upvalues: AppChat (upval)
		local DebugModalConfigurationsModule = require(AppChat.Models.DebugModalConfigurations)
		require(AppChat.Stores.GetModalsStore)(false).setChatLandingModal(DebugModalConfigurationsModule.chatLandingAgeVerifiedTimedModal())
		
		return false
	end)
	ActionHandlers.register(p1, "DEBUG_ShowAppChatFaeUpsell", function(): boolean
		-- upvalues: AppChat (upval)
		local DebugModalConfigurationsModule = require(AppChat.Models.DebugModalConfigurations)
		require(AppChat.Stores.GetModalsStore)(false).setChatLandingModal(DebugModalConfigurationsModule.faeUpsell())
		
		return false
	end)
	ActionHandlers.register(p1, "DEBUG_ShowNewTCOverlay", function(p2): boolean
		-- upvalues: AppChat (upval)
		local DebugModalConfigurationsModule = require(AppChat.Models.DebugModalConfigurations)
		require(AppChat.Stores.GetModalsStore)(false).setConversationOverlay(p2.conversationId, DebugModalConfigurationsModule.conversationOverlay(p2.modalVariant))
		
		return false
	end)
	ActionHandlers.register(p1, "DEBUG_ShowNewTopModal", function(p2): boolean
		-- upvalues: AppChat (upval)
		local DebugModalConfigurationsModule = require(AppChat.Models.DebugModalConfigurations)
		require(AppChat.Stores.GetModalsStore)(false).setConversationTopModal(p2.conversationId, DebugModalConfigurationsModule.conversationTopModal(p2.modalVariant))
		
		return false
	end)
	ActionHandlers.register(p1, "DEBUG_DismissChatLandingModal", function(): boolean
		-- upvalues: AppChat (upval)
		require(AppChat.Stores.GetModalsStore)(false).setChatLandingModal(nil)
		
		return false
	end)
end

return function(p1)
	-- upvalues: ActionHandlers (copy), AppChat (copy), FFlagAppChatUseSignalsForChatSettingsModule (copy), FFlagAppChatUseSignalsForModalsModule (copy), registerModalsHandlers (copy), isAuthenticatedUserId (copy)
	ActionHandlers.register(p1, "EnteredChatFromEntryPoint", function(p2): boolean
		-- upvalues: AppChat (upval)
		require(AppChat.Stores.GetLastEntryPointStore)(false).enteredChatFromEntryPoint(p2.entryPoint)
		
		return false
	end)
	ActionHandlers.register(p1, "NavigateIntoChat", function(p2): boolean
		-- upvalues: AppChat (upval)
		require(AppChat.Stores.GetExternalNavigationRequestStore)(false).navigateIntoChat(p2.screen, p2.params)
		
		return false
	end)
	
	if FFlagAppChatUseSignalsForChatSettingsModule then
		local UserId = nil
		local Flag = false
		
		local function clearUserChatState()
			-- upvalues: AppChat (upval)
			local GetFriendsChatMetadataStoreModule = require(AppChat.Stores.GetFriendsChatMetadataStore)
			local v1 = require(AppChat.Stores.GetFriendsChatSettingsStore)(false)
			GetFriendsChatMetadataStoreModule(false).clear()
			v1.clearDebugGroupChatToggle()
			v1.setThirdPartyChatRestrictionStatus(v1.getThirdPartyChatRestrictionStatus(false))
		end
		
		ActionHandlers.register(p1, "GetMetadata_Succeeded", function(p2): boolean
			-- upvalues: AppChat (upval)
			local GetFriendsChatMetadataStoreModule = require(AppChat.Stores.GetFriendsChatMetadataStore)
			local GetFriendsChatSettingsStoreModule = require(AppChat.Stores.GetFriendsChatSettingsStore)
			GetFriendsChatMetadataStoreModule(false).updateFriendsChatMetadata(p2.responseBody)
			GetFriendsChatSettingsStoreModule(false).clearDebugGroupChatToggle()
			
			return false
		end)
		ActionHandlers.register(p1, "ThirdPartyChatSettingsLoaded", function(p2): boolean
			-- upvalues: AppChat (upval)
			require(AppChat.Stores.GetFriendsChatSettingsStore)(false).setThirdPartyChatRestrictionStatus(p2.status)
			
			return false
		end)
		ActionHandlers.register(p1, "Debug_GroupChatEnabledToggled", function(_): boolean
			-- upvalues: AppChat (upval)
			require(AppChat.Stores.GetFriendsChatSettingsStore)(false).toggleDebugGroupChatEnabled()
			
			return false
		end)
		ActionHandlers.register(p1, "ClearUserSpecificData", function(_): boolean
			-- upvalues: Flag (ref), UserId (ref), clearUserChatState (copy)
			Flag = true
			UserId = nil
			clearUserChatState()
			
			return false
		end)
		ActionHandlers.register(p1, "SetLocalUserId", function(p2): boolean
			-- upvalues: UserId (ref), Flag (ref), clearUserChatState (copy), isAuthenticatedUserId (upval)
			local UserId1 = p2.userId
			
			if Flag or UserId ~= nil and UserId1 ~= UserId then
				clearUserChatState()
			end
			local IsAuthenticatedUserId: boolean = isAuthenticatedUserId(UserId1)
			if IsAuthenticatedUserId then
				UserId = UserId1
				Flag = false
			elseif UserId ~= nil then
				UserId = nil
				Flag = true
			end
			return false
		end)
	end
	if FFlagAppChatUseSignalsForModalsModule then
		registerModalsHandlers(p1)
	end
end