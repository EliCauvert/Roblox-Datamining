-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local RoduxModule = require(Parent.Rodux)
local LoggerModule = require(AppChat.Logger)
local RemovedConversationModule = require(AppChat.Conversations.Actions.RemovedConversation)
local FriendConversationCreatedModule = require(AppChat.Conversations.Actions.FriendConversationCreated)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local DismissedChatModalModule = require(AppChat.Conversations.Actions.DismissedChatModal)
local DismissedAllConversationModalsForSequenceModule = require(AppChat.Conversations.Actions.DismissedAllConversationModalsForSequence)
local FFlagDebugAppChatFaeModule = require(AppChat.Flags.FFlagDebugAppChatFae)
local FFlagDebugAEGIS1AppChatBannerModule = require(AppChat.Flags.FFlagDebugAEGIS1AppChatBanner)
local FFlagTCUpsellModalEnabledDev = require(Parent.SharedFlags).FFlagTCUpsellModalEnabled_DEV
local FFlagDebugEnableTCDoubleOptInDev = require(Parent.SharedFlags).FFlagDebugEnableTCDoubleOptIn_DEV
local FFlagEnableAEGIS2AppChatConversationBanner = require(Parent.SharedFlags).FFlagEnableAEGIS2AppChatConversationBanner
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local ModalSequence = AppChatNetworkingModule.Constants.ModalSequence

return RoduxModule.createReducer({
	chatLandingModal = {},
	conversationTopModals = {},
	conversationOverlays = {},
	pendingStateModals = {},
	conversationBottomModals = {}
}, {
	[AppChatNetworkingModule.rodux.GetChatLandingModal.Succeeded.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { chatLandingModal = p2.responseBody })
	end,
	[AppChatNetworkingModule.rodux.GetModalSequence.Succeeded.name] = function(p1, p2)
		-- upvalues: ConversationChannelsModule (copy), ModalSequence (copy), CryoModule (copy), LoggerModule (copy)
		local ConversationId = p2.postBody and p2.postBody.conversation_id
		local FriendId = p2.postBody and p2.postBody.friend_id
		
		if FriendId and not ConversationId then
			ConversationId = ConversationChannelsModule.getFriendConversationId({ FriendId })
		end
		if p2.postBody.modal_sequence == ModalSequence.ConversationOverlay then
			if ConversationId then
				return CryoModule.Dictionary.join(p1, {
					conversationOverlays = CryoModule.Dictionary.join(p1.conversationOverlays, { [ConversationId] = p2.responseBody })
				})
			else
				return p1
			end
		elseif p2.postBody.modal_sequence == ModalSequence.ConversationTopModal then
			if ConversationId then
				return CryoModule.Dictionary.join(p1, {
					conversationTopModals = CryoModule.Dictionary.join(p1.conversationTopModals, { [ConversationId] = p2.responseBody })
				})
			else
				return p1
			end
		elseif p2.postBody.modal_sequence ~= ModalSequence.ConversationBottomModal then
			LoggerModule:warning(`GetModalSequence.Succeeded with unsupported modal sequence: {p2.postBody.modal_sequence}`)
			
			return p1
		elseif ConversationId then
			return CryoModule.Dictionary.join(p1, {
				conversationBottomModals = CryoModule.Dictionary.join(p1.conversationBottomModals, { [ConversationId] = p2.responseBody })
			})
		else
			return p1
		end
	end,
	[DismissedChatModalModule.name] = function(p1, p2)
		-- upvalues: ModalSequence (copy), CryoModule (copy)
		local Key = p2.key
		local ModalSequence1 = p2.modalSequence
		
		if ModalSequence1 == ModalSequence.ConversationOverlay then
			if Key then
				return CryoModule.Dictionary.join(p1, {
					conversationOverlays = CryoModule.Dictionary.join(p1.conversationOverlays, { [Key] = CryoModule.None })
				})
			else
				return p1
			end
		elseif ModalSequence1 ~= ModalSequence.ConversationTopModal then
			return p1
		elseif Key then
			return CryoModule.Dictionary.join(p1, {
				conversationTopModals = CryoModule.Dictionary.join(p1.conversationTopModals, { [Key] = CryoModule.None })
			})
		else
			return p1
		end
	end,
	[DismissedAllConversationModalsForSequenceModule.name] = function(p1, p2)
		-- upvalues: FFlagEnableAEGIS2AppChatConversationBanner (copy), ModalSequence (copy), LoggerModule (copy), CryoModule (copy)
		local ModalSequence1 = p2.modalSequence
		
		if not FFlagEnableAEGIS2AppChatConversationBanner or ModalSequence1 ~= ModalSequence.ConversationBottomModal then
			LoggerModule:warning(`DismissedAllConversationModalsForSequence received unsupported modal sequence: {ModalSequence1} `)
			
			return p1
		end
		LoggerModule:debug("Removing all modals of sequence:ConversationBottomModal from the store")
		local Nones = {}
		
		for i, _ in p1.conversationBottomModals do
			Nones[i] = CryoModule.None
		end
		return CryoModule.Dictionary.join(p1, {
			conversationBottomModals = CryoModule.Dictionary.join(p1.conversationBottomModals, Nones)
		})
	end,
	[AppChatNetworkingModule.rodux.GetPendingStateModal.Succeeded.name] = function(p3, p4)
		-- upvalues: CryoModule (copy)
		local ConversationId = p4.postBody and p4.postBody.conversation_id
		
		if ConversationId then
			return CryoModule.Dictionary.join(p3, {
				pendingStateModals = CryoModule.Dictionary.join(p3.pendingStateModals, { [ConversationId] = p4.responseBody })
			})
		else
			return p3
		end
	end,
	[RemovedConversationModule.name] = function(p3, p4)
		-- upvalues: CryoModule (copy)
		local ConversationId = p4.conversationId
		
		if ConversationId then
			return CryoModule.Dictionary.join(p3, {
				conversationTopModals = CryoModule.Dictionary.join(p3.conversationTopModals, { [ConversationId] = CryoModule.None }),
				pendingStateModals = CryoModule.Dictionary.join(p3.pendingStateModals, { [ConversationId] = CryoModule.None }),
				conversationBottomModals = CryoModule.Dictionary.join(p3.conversationBottomModals, { [ConversationId] = CryoModule.None })
			})
		else
			return p3
		end
	end,
	[FriendConversationCreatedModule.name] = function(JoinResult, p3)
		-- upvalues: CryoModule (copy)
		local OldFriendConversationId = p3.oldFriendConversationId
		local NewConversationId = p3.newConversationId
		
		if not OldFriendConversationId or not NewConversationId then
			return JoinResult
		end
		local JoinResult1 = JoinResult
		
		if JoinResult.conversationTopModals[OldFriendConversationId] then
			JoinResult1 = CryoModule.Dictionary.join(JoinResult1, {
				conversationTopModals = CryoModule.Dictionary.join(JoinResult1.conversationTopModals, {
					[NewConversationId] = JoinResult.conversationTopModals[OldFriendConversationId],
					[OldFriendConversationId] = CryoModule.None
				})
			})
		end
		if JoinResult.conversationOverlays[OldFriendConversationId] then
			JoinResult1 = CryoModule.Dictionary.join(JoinResult1, {
				conversationOverlays = CryoModule.Dictionary.join(JoinResult1.conversationOverlays, {
					[NewConversationId] = JoinResult.conversationOverlays[OldFriendConversationId],
					[OldFriendConversationId] = CryoModule.None
				})
			})
		end
		if JoinResult.conversationBottomModals[OldFriendConversationId] then
			JoinResult1 = CryoModule.Dictionary.join(JoinResult1, {
				conversationBottomModals = CryoModule.Dictionary.join(JoinResult1.conversationBottomModals, {
					[NewConversationId] = JoinResult.conversationBottomModals[OldFriendConversationId],
					[OldFriendConversationId] = CryoModule.None
				})
			})
		end
		return JoinResult1
	end,
	DEBUG_ShowChatLandingAgeVerifiedTimedModal = if FFlagDebugAEGIS1AppChatBannerModule then function(p3)
		-- upvalues: CryoModule (copy), AppChatNetworkingModule (copy)
		return CryoModule.Dictionary.union(p3, {
			chatLandingModal = {
				modal_variant = AppChatNetworkingModule.Constants.ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal,
				modal_layout = {
					id = "asdf",
					dismissible = true,
					seen_record_action = "none",
					dismissed_record_action = "none",
					header = {
						text = "FAE Title",
						additional_content = {
							{
								text = "14 days left",
								type = AppChatNetworkingModule.Constants.ModalContentType.Countdown
							}
						}
					},
					body = {
						text = "FAE debug Body",
						additional_content = {
							{
								text = "Learn more",
								type = AppChatNetworkingModule.Constants.ModalContentType.Link
							}
						}
					},
					buttons = {
						{ text = "Continue", action = { type = "open_fae_upsell" } },
						{
							text = "View Details",
							action = { type = "open_fae_view_details" }
						}
					}
				}
			}
		})
	end else nil,
	DEBUG_ShowAppChatFaeUpsell = if FFlagDebugAppChatFaeModule then function(p3)
		-- upvalues: CryoModule (copy), AppChatNetworkingModule (copy)
		return CryoModule.Dictionary.union(p3, {
			chatLandingModal = {
				modal_variant = AppChatNetworkingModule.Constants.ChatLandingModalVariant.AgeAssuranceUpsell,
				modal_layout = {
					id = "asdf",
					seen_record_action = "none",
					dismissed_record_action = "none",
					label = { text = "New" },
					header = { text = "FAE Title" },
					body = {
						text = "FAE debug Body",
						additional_content = {
							{
								text = "Learn more",
								type = AppChatNetworkingModule.Constants.ModalContentType.Link
							}
						}
					},
					buttons = { { text = "Continue" } }
				}
			}
		})
	end else nil,
	DEBUG_ShowNewTCOverlay = if FFlagTCUpsellModalEnabledDev or FFlagDebugEnableTCDoubleOptInDev then function(p3, p4)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p3, {
			conversationOverlays = CryoModule.Dictionary.join(p3.conversationOverlays, {
				[p4.conversationId] = {
					modal_variant = p4.modalVariant,
					modal_layout = {
						id = "asdf",
						seen_record_action = "none",
						dismissed_record_action = "none"
					}
				}
			})
		})
	end else nil,
	DEBUG_ShowNewTopModal = if FFlagDebugEnableTCDoubleOptInDev then function(p3, p4)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p3, {
			conversationTopModals = CryoModule.Dictionary.join(p3.conversationTopModals, {
				[p4.conversationId] = {
					modal_variant = p4.modalVariant,
					modal_layout = {
						id = "",
						seen_record_action = "none",
						dismissed_record_action = "none",
						body = { text = "Add Trusted Connection" },
						buttons = { { text = "Add" } }
					}
				}
			})
		})
	end else nil,
	DEBUG_DismissChatLandingModal = if FFlagDebugAppChatFaeModule or FFlagDebugAEGIS1AppChatBannerModule then function(p3)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p3, { chatLandingModal = CryoModule.None })
	end else nil
})