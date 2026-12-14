local Parent = script.Parent
local NotificationTypeEnum = require(Parent.type).NotificationTypeEnum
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
	SquadStartPartyPromptGroup = { NotificationTypeEnum.SquadStartPartyPrompt }
}

if require(Parent.Parent.SharedFlags).FFlagAppChatEnableReactions then
	table.insert(NotificationGroupsModule.ChatMessageGroup, NotificationTypeEnum.ChatMessageReaction)
	table.insert(NotificationGroupsModule.ChatLandingNotificationsGroup, NotificationTypeEnum.ChatMessageReaction)
end
return NotificationGroupsModule