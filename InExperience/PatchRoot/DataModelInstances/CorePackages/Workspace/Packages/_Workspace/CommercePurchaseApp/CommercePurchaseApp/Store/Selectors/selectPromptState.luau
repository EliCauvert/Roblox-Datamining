-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local _ = require(CommercePurchaseApp.Store.Types)
local _ = require(CommercePurchaseApp.Enums.CommercePurchasePromptStateEnum)

return function(p1)
	return p1.commercePurchaseState.promptState
end