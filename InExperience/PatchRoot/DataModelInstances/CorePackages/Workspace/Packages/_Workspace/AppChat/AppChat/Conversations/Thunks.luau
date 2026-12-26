-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return {
	createConversation = require(script.createConversation),
	SendPolicies = require(script.SendPolicies),
	SendTextMessage = require(script.SendTextMessage),
	SendMessageUsingPolicy = require(script.SendMessageUsingPolicy),
	ReceivedChatResponse = require(script.ReceivedChatResponse),
	getAllFriendsAsync = require(script.getAllFriendsAsync),
	getLocalUserFriendsCount = require(script.getLocalUserFriendsCount),
	paginateAndRefreshConversations = require(script.paginateAndRefreshConversations),
	DEPRECATED_getLocalUserConversations = require(script.DEPRECATED_getLocalUserConversations),
	fetchChatMetadata = require(script.fetchChatMetadata),
	NavigateIntoChat = require(script.NavigateIntoChat),
	NavigateIntoSquadLobby = require(script.NavigateIntoSquadLobby),
	NavigateIntoSquadLobbyIfExists = require(script.NavigateIntoSquadLobbyIfExists)
}