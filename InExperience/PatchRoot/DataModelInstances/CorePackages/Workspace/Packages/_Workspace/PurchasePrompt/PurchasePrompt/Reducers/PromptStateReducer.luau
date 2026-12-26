-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Rodux = require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux
local SetPromptStateModule = require(PurchasePrompt.Actions.SetPromptState)
local CompleteRequestModule = require(PurchasePrompt.Actions.CompleteRequest)
local ErrorOccurredModule = require(PurchasePrompt.Actions.ErrorOccurred)
local StartPurchaseModule = require(PurchasePrompt.Actions.StartPurchase)
local PromptNativeUpsellSuggestionsModule = require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions)
local PromptStateModule = require(PurchasePrompt.Enums.PromptState)

return (Rodux.createReducer(PromptStateModule.None, {
	[SetPromptStateModule.name] = function(_, p1)
		return p1.promptState
	end,
	[CompleteRequestModule.name] = function(_, _)
		-- upvalues: PromptStateModule (copy)
		return PromptStateModule.None
	end,
	[ErrorOccurredModule.name] = function(_, _)
		-- upvalues: PromptStateModule (copy)
		return PromptStateModule.Error
	end,
	[StartPurchaseModule.name] = function(_, _)
		-- upvalues: PromptStateModule (copy)
		return PromptStateModule.PurchaseInProgress
	end,
	[PromptNativeUpsellSuggestionsModule.name] = function(_, _)
		-- upvalues: PromptStateModule (copy)
		return PromptStateModule.RobuxUpsell
	end
}))