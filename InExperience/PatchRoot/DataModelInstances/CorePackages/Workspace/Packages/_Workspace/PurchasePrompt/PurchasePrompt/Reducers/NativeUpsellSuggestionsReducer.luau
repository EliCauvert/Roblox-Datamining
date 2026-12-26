-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")

return require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux.createReducer({}, {
	[require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions).name] = function(_, p1)
		return {
			products = p1.products,
			selection = p1.selection,
			virtualItemBadgeType = p1.virtualItemBadgeType,
			experimentVariant = p1.experimentVariant
		}
	end
})