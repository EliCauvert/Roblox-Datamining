-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Analytics = require(AppChat.Parent.Analytics).Analytics
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RoactChatAnalyticsModule = require(AppChat.LegacyAnalytics.RoactChatAnalytics)
local FilterForLinksWithPolicyModule = require(AppChat.Components.ChatConversation.Utils.filterForLinksWithPolicy)
local EnumMessageTypesModule = require(AppChat.Components.ChatConversation.EnumMessageTypes)

return function(p1, p2, NewResult)
	-- upvalues: Analytics (copy), RbxAnalyticsService (copy), Players (copy), RoactChatAnalyticsModule (copy), EnumMessageTypesModule (copy), FilterForLinksWithPolicyModule (copy)
	local NewResult1 = nil
	if NewResult then
		NewResult1 = NewResult
	else
		local NewAnalytics = Analytics.new(RbxAnalyticsService)
		NewResult1 = RoactChatAnalyticsModule.new(NewAnalytics, (tostring(Players.LocalPlayer.UserId)))
	end
	if p1.messageType == EnumMessageTypesModule.PlainText then
		for _, Value in pairs(FilterForLinksWithPolicyModule(p1)) do
			if Value.messageType == EnumMessageTypesModule.Link then
				NewResult1:loadGameLinkCardInChat(p2, Value.placeId)
			end
		end
	elseif p1.messageType == EnumMessageTypesModule.Link then
		NewResult1:loadGameLinkCardInChat(p2, p1.gameLink.universeId)
	end
end