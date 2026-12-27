local Parent = script.Parent
local Parent1 = Parent.Parent
local TypeModule = require(Parent.type)
local FFlagAppChatEnableReactions = require(Parent1.SharedFlags).FFlagAppChatEnableReactions
local FFlagEnablePartyInvitePromptToast = require(Parent1.SharedFlags).FFlagEnablePartyInvitePromptToast
local NotificationTypeEnum = TypeModule.NotificationTypeEnum
local NotificationGroupsModule = {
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
	table.insert(NotificationGroupsModule.ChatMessageGroup, NotificationTypeEnum.ChatMessageReaction)
	table.insert(NotificationGroupsModule.ChatLandingNotificationsGroup, NotificationTypeEnum.ChatMessageReaction)
end
if FFlagEnablePartyInvitePromptToast then
	table.insert(NotificationGroupsModule.ChatLandingNotificationsGroup, NotificationTypeEnum.SquadPartyInvitePrompt)
end
return NotificationGroupsModule