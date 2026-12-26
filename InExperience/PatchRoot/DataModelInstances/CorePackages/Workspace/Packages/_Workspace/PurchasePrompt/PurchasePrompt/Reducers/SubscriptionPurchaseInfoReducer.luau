-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Rodux = require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux
local CompleteRequestModule = require(PurchasePrompt.Actions.CompleteRequest)
local SubscriptionPurchaseInfoReceivedModule = require(PurchasePrompt.Actions.SubscriptionPurchaseInfoReceived)
local GetPreviewImageUrlModule = require(PurchasePrompt.getPreviewImageUrl)

return (Rodux.createReducer({}, {
	[SubscriptionPurchaseInfoReceivedModule.name] = function(_, p1)
		-- upvalues: GetPreviewImageUrlModule (copy)
		p1.subscriptionPurchaseInfo.ImageUrl = GetPreviewImageUrlModule(p1.subscriptionPurchaseInfo)
		
		return p1.subscriptionPurchaseInfo
	end,
	[CompleteRequestModule.name] = function(_, _)
		return {}
	end
}))