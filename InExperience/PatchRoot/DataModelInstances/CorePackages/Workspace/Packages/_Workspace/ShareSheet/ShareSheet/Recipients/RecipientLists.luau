-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local _ = require(ShareSheet.Types)
local RecipientSourceModule = require(script.Parent.RecipientSource)

return {
	[RecipientSourceModule.RecipientSource.ChatInbox] = require(ShareSheet.Recipients.Sources.createChatInboxRecipientList),
	[RecipientSourceModule.RecipientSource.OneToOneFriends] = require(ShareSheet.Recipients.Sources.createOneToOneFriendsRecipientList),
	[RecipientSourceModule.RecipientSource.SchoolInviteCandidates] = require(ShareSheet.Recipients.Sources.createSchoolInviteCandidatesRecipientList)
}