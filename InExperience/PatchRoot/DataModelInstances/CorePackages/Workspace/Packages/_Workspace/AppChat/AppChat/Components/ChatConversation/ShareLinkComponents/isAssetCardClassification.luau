-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local ShareLinkClassificationModule = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkClassification)
local FFlagAppChatPlusReferralAssetCardModule = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatMomentAssetCardModule = require(AppChat.Flags.FFlagAppChatMomentAssetCard)
local FFlagAppChatGenericShareLinkCardModule = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)

return function(p1): boolean
	-- upvalues: FFlagAppChatPlusReferralAssetCardModule (copy), ShareLinkClassificationModule (copy), FFlagAppChatMomentAssetCardModule (copy), FFlagAppChatGenericShareLinkCardModule (copy)
	return p1 ~= nil and (FFlagAppChatPlusReferralAssetCardModule and p1.type == ShareLinkClassificationModule.PlusReferral or (FFlagAppChatMomentAssetCardModule and p1.type == ShareLinkClassificationModule.Moment or FFlagAppChatGenericShareLinkCardModule and (p1.type == ShareLinkClassificationModule.Unhandled or p1.type == ShareLinkClassificationModule.Invalid)))
end