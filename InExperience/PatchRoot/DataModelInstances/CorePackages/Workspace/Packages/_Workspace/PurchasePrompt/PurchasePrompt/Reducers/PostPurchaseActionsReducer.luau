-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Rodux = require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux
local _ = require(PurchasePrompt.types)

return (Rodux.createReducer({}, {
	[require(PurchasePrompt.Actions.SetPostPurchaseActions).name] = function(_, p1)
		return p1.postPurchaseActions
	end
}))