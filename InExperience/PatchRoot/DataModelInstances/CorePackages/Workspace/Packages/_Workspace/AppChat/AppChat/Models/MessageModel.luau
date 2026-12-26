-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _DateTime = require(Parent.Time).DateTime
local GenerateStringIdFunction = require(Parent.AppCommonLib).GenerateStringId
local SharedFlagsModule = require(Parent.SharedFlags)
local LoggerModule = require(script.Parent.Logger)
local GetFFlagEnableSocialCardsFunction = SharedFlagsModule.GetFFlagEnableSocialCards
local FFlagAppChatEnableAutotranslationModule = require(AppChat.Flags.FFlagAppChatEnableAutotranslation)
local Module = {
	SenderTypes = {
		User = "user",
		System = "system",
		UnknownType = "unknown_type"
	},
	MessageTypes = {
		PlainText = "PlainText",
		Link = "Link",
		System = "System"
	},
	LinkTypes = { Game = "Game" },
	ModerationTypes = {
		TrustedComms = "trusted_comms",
		Moderated = "moderated",
		Invalid = "invalid",
		UnknownType = "unknown_type"
	},
	VisibilityTypes = {
		Visible = "visible",
		Hidden = "hidden",
		Invalid = "invalid"
	}
}

function Module.new(p1)
	-- upvalues: Module (copy)
	Module.__index = Module
	local p2 = p1 or {}
	setmetatable(p2, Module)
	
	return p2
end

function Module.newSendingId(): string
	-- upvalues: GenerateStringIdFunction (copy)
	return "sending-message-" .. GenerateStringIdFunction()
end

function Module.newSending(p1)
	-- upvalues: Module (copy), Players (copy)
	assert(p1, "props argument is missing")
	assert(p1.id, "props.id argument is missing")
	assert(p1.messageType, "props.messageType argument is missing")
	assert(p1.order, "props.order argument is missing")
	assert(p1.conversationId, "props.conversationId argument is missing")
	assert(p1.sent, "props.sent argument is missing")
	local NewModule = Module.new(p1)
	NewModule.senderTargetId = tostring(Players.LocalPlayer.UserId)
	NewModule.senderType = Module.SenderTypes.User
	NewModule.moderated = false
	NewModule.failed = false
	NewModule.stableKey = NewModule.id
	
	return NewModule
end

function Module.fromChannelsApi(RepliesTo, p1, PreviousMessageId, _)
	-- upvalues: Module (copy), _DateTime (copy), GetFFlagEnableSocialCardsFunction (copy), FFlagAppChatEnableAutotranslationModule (copy)
	if not Module.DoRequiredFieldsPresentFromChannelsApi(RepliesTo) then
		return nil
	end
	local NewModule = Module.new()
	NewModule.id = RepliesTo.id
	NewModule.read = true
	NewModule.sent = _DateTime.fromIsoDate(RepliesTo.created_at)
	NewModule.conversationId = tostring(p1)
	NewModule.previousMessageId = PreviousMessageId
	NewModule.filteredForReceivers = false
	NewModule.content = RepliesTo.content
	NewModule.previewContent = RepliesTo.preview_content
	
	if RepliesTo.type == Module.SenderTypes.User then
		NewModule:serializeForUserMessage(RepliesTo)
	elseif RepliesTo.type == Module.SenderTypes.System then
		NewModule:serializeForSystemMessage(RepliesTo)
	end
	NewModule.cards = if GetFFlagEnableSocialCardsFunction() then RepliesTo.cards else nil
	
	if GetFFlagEnableSocialCardsFunction() then
		NewModule.senderTargetId = tostring(RepliesTo.sender_user_id)
	end
	NewModule.stableKey = NewModule.id
	NewModule.isBadgeable = RepliesTo.is_badgeable
	NewModule.isPreviewable = RepliesTo.is_previewable
	
	if FFlagAppChatEnableAutotranslationModule then
		NewModule.contentToDisplay = RepliesTo.content_to_display
	end
	return NewModule
end

function Module.serializeForUserMessage(p1, p2)
	-- upvalues: Module (copy), LoggerModule (copy)
	p1.senderTargetId = tostring(p2.sender_user_id)
	p1.senderType = Module.SenderTypes.User
	p1.moderationType = p2.moderation_type
	p1.repliesTo = Module.fromChannelsApi(p2.replies_to, nil, nil, true)
	
	if p2.visibility and (p2.visibility == Module.VisibilityTypes.Visible or p2.visibility == Module.VisibilityTypes.Hidden) then
		p1.visibility = p2.visibility
	else
		p1.visibility = Module.VisibilityTypes.Invalid
		LoggerModule:debug("Message visibility type is invalid for message id: " .. p1.id)
	end
	p1.messageType = Module.MessageTypes.PlainText
end

function Module.serializeForSystemMessage(p1, _)
	-- upvalues: Module (copy)
	p1.senderType = Module.SenderTypes.System
	p1.messageType = Module.MessageTypes.System
end

function Module.DoRequiredFieldsPresentFromChannelsApi(p1)
	-- upvalues: Module (copy)
	return if p1 then if p1.type == Module.SenderTypes.User then p1.id and (p1.sender_user_id and p1.created_at) else p1.type == Module.SenderTypes.System and (p1.id and p1.created_at) else false
end

function Module.parseContentFromChannelsApi(p1, p2)
	-- upvalues: Module (copy)
	p1.messageType = Module.MessageTypes.PlainText
	p1.content = p2.content
end

function Module.fromSentChannelsApi(p1, p2, p3)
	-- upvalues: Module (copy), _DateTime (copy), LoggerModule (copy)
	if not Module.DoRequiredFieldsPresentForSentFromChannelsApi(p1) then
		return nil
	end
	local NewModule = Module.new()
	NewModule.id = p1.messages[1].id
	NewModule.senderTargetId = tostring(p1.messages[1].sender_user_id)
	NewModule.senderType = Module.SenderTypes.User
	NewModule.read = true
	NewModule.sent = _DateTime.fromIsoDate(p1.messages[1].created_at)
	NewModule.conversationId = tostring(p2)
	NewModule.previousMessageId = ""
	NewModule.moderationType = p1.messages[1].moderation_type
	NewModule.stableKey = p3 or NewModule.id
	NewModule.isBadgeable = p1.messages[1].is_badgeable
	NewModule.isPreviewable = p1.messages[1].is_previewable
	NewModule.filteredForReceivers = false
	NewModule.messageType = Module.MessageTypes.PlainText
	NewModule.content = p1.messages[1].content
	NewModule.repliesTo = Module.fromChannelsApi(p1.messages[1].replies_to, nil, nil, true)
	
	if p1.visibility and (p1.visibility == Module.VisibilityTypes.Visible or p1.visibility == Module.VisibilityTypes.Hidden) then
		NewModule.visibility = p1.visibility
		
		return NewModule
	else
		NewModule.visibility = Module.VisibilityTypes.Visible
		LoggerModule:debug("Message visibility type is invalid for message id: " .. NewModule.id)
		
		return NewModule
	end
end

function Module.DoRequiredFieldsPresentForSentFromChannelsApi(p1)
	return p1 and (p1.messages and (#p1.messages > 0 and (p1.messages[1].id and p1.messages[1].created_at)))
end

return Module