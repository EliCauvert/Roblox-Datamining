-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")

return require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux.createReducer(false, {
	[require(PurchasePrompt.Actions.PurchaseCompleteRecieved).name] = function(_, _): boolean
		return true
	end,
	[require(PurchasePrompt.Actions.CompleteRequest).name] = function(_, _): boolean
		return false
	end
})