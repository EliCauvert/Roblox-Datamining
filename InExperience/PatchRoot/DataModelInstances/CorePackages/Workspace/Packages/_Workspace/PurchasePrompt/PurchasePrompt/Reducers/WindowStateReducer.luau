-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Rodux = require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux
local SetPromptStateModule = require(PurchasePrompt.Actions.SetPromptState)
local CompleteRequestModule = require(PurchasePrompt.Actions.CompleteRequest)
local ErrorOccurredModule = require(PurchasePrompt.Actions.ErrorOccurred)
local StartPurchaseModule = require(PurchasePrompt.Actions.StartPurchase)
local PromptNativeUpsellSuggestionsModule = require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions)
local SetWindowStateModule = require(PurchasePrompt.Actions.SetWindowState)
local WindowStateModule = require(PurchasePrompt.Enums.WindowState)
local PromptStateModule = require(PurchasePrompt.Enums.PromptState)

return Rodux.createReducer(WindowStateModule.Hidden, {
	[SetPromptStateModule.name] = function(_, p1)
		-- upvalues: PromptStateModule (copy), WindowStateModule (copy)
		return if p1.promptState == PromptStateModule.None then WindowStateModule.Hidden else WindowStateModule.Shown
	end,
	[SetWindowStateModule.name] = function(_, p1)
		return p1.state
	end,
	[ErrorOccurredModule.name] = function(_, _)
		-- upvalues: WindowStateModule (copy)
		return WindowStateModule.Shown
	end,
	[StartPurchaseModule.name] = function(_, _)
		-- upvalues: WindowStateModule (copy)
		return WindowStateModule.Shown
	end,
	[PromptNativeUpsellSuggestionsModule.name] = function(_, _)
		-- upvalues: WindowStateModule (copy)
		return WindowStateModule.Shown
	end,
	[CompleteRequestModule.name] = function(_, _)
		-- upvalues: WindowStateModule (copy)
		return WindowStateModule.Hidden
	end
})