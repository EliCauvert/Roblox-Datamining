-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Requests = require(CorePackages.Workspace.Packages.Http).Requests
local DeprecatedChatSendMessageFunction = Requests.DEPRECATED_ChatSendMessage
local DeprecatedChatStartOneToOneConversationFunction = Requests.DEPRECATED_ChatStartOneToOneConversation
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local DeprecatedChatSendGameLinkMessageFunction = Requests.DEPRECATED_ChatSendGameLinkMessage

return function(p1, p2, p3)
	-- upvalues: Players (copy), RobloxTranslatorModule (copy), DeprecatedChatStartOneToOneConversationFunction (copy), DeprecatedChatSendMessageFunction (copy), DeprecatedChatSendGameLinkMessageFunction (copy)
	local UserId = Players.LocalPlayer.UserId
	local FeatureSettingsHubMessageInviteToGameTitle = nil
	FeatureSettingsHubMessageInviteToGameTitle = RobloxTranslatorModule:FormatByKey("Feature.SettingsHub.Message.InviteToGameTitle", { PLACENAME = p3.name })
	
	return function(_)
		-- upvalues: DeprecatedChatStartOneToOneConversationFunction (upval), p1 (copy), p2 (copy), UserId (copy), DeprecatedChatSendMessageFunction (upval), FeatureSettingsHubMessageInviteToGameTitle (ref), p3 (copy), DeprecatedChatSendGameLinkMessageFunction (upval)
		return DeprecatedChatStartOneToOneConversationFunction(p1, p2, UserId):andThen(function(Result)
			-- upvalues: DeprecatedChatSendMessageFunction (upval), p1 (upval), FeatureSettingsHubMessageInviteToGameTitle (upval), p2 (upval), p3 (upval), DeprecatedChatSendGameLinkMessageFunction (upval)
			local Conversation = Result.responseBody.conversation
			
			return DeprecatedChatSendMessageFunction(p1, Conversation.id, FeatureSettingsHubMessageInviteToGameTitle, nil, true, p2):andThen(function()
				-- upvalues: Conversation (copy), p3 (upval), DeprecatedChatSendGameLinkMessageFunction (upval), p1 (upval), p2 (upval)
				return DeprecatedChatSendGameLinkMessageFunction(p1, Conversation.id, p3.universeId, nil, true, p2, p3.universeRootPlaceId):andThen(function(Result)
					-- upvalues: Conversation (upval), p3 (upval)
					return {
						resultType = Result.responseBody.resultType,
						conversationId = Conversation.id,
						placeId = p3.universeRootPlaceId
					}
				end)
			end)
		end)
	end
end