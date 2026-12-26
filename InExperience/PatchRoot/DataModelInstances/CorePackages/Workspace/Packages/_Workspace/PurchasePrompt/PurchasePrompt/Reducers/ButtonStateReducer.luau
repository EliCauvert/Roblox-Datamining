-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")

return require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux.createReducer(require(PurchasePrompt.Enums.ButtonState).Enabled, {
	[require(PurchasePrompt.Actions.SetButtonState).name] = function(_, p1)
		return p1.state
	end
})