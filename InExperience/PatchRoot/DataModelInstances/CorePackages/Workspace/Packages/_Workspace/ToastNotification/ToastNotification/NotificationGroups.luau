-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local TypeModule = require(Parent.type)
local FFlagAppChatEnableReactions = require(Parent1.SharedFlags).FFlagAppChatEnableReactions
local FFlagEnablePartyInvitePromptToast = require(Parent1.SharedFlags).FFlagEnablePartyInvitePromptToast
local NotificationTypeEnum = TypeModule.NotificationTypeEnum
local Module = {
	ChatMessageGroup = {
		NotificationTypeEnum.ChatNewMessage,
		NotificationTypeEnum.SquadInvitation
	},
	ChatLandingNotificationsGroup = {
		NotificationTypeEnum.ChatNewMessage,
		NotificationTypeEnum.SquadInvitation,
		NotificationTypeEnum.SquadStartPartyPrompt,
		NotificationTypeEnum.SquadNudgeInvite
	},
	SquadNudgeInviteGroup = { NotificationTypeEnum.SquadNudgeInvite },
	SquadStartPartyPromptGroup = { NotificationTypeEnum.SquadStartPartyPrompt },
	SquadPartyInvitePromptGroup = { NotificationTypeEnum.SquadPartyInvitePrompt }
}

if FFlagAppChatEnableReactions then
	table.insert(Module.ChatMessageGroup, NotificationTypeEnum.ChatMessageReaction)
	table.insert(Module.ChatLandingNotificationsGroup, NotificationTypeEnum.ChatMessageReaction)
end
if FFlagEnablePartyInvitePromptToast then
	table.insert(Module.ChatLandingNotificationsGroup, NotificationTypeEnum.SquadPartyInvitePrompt)
end
return Module