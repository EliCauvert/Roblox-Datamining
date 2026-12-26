-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local RoduxModule = require(BulkPurchaseApp.Parent.Rodux)
local _ = require(BulkPurchaseApp.Enums.BulkPurchasePromptStateEnum)

return RoduxModule.makeActionCreator("BulkPurchaseSucceeded", function(PromptState, ItemStatuses)
	return { promptState = PromptState, itemStatuses = ItemStatuses }
end)