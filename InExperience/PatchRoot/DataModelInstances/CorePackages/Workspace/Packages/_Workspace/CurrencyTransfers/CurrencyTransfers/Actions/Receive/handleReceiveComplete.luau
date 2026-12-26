-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local _ = require(CurrencyTransfers.Stores.createTransferStore)
local PromptStateModule = require(CurrencyTransfers.Enums.PromptState)

return function(p1)
	-- upvalues: PromptStateModule (copy)
	local TriggerOnCloseFunction: () -> () = p1.triggerOnClose
	p1.setPromptState(PromptStateModule.ReceiveComplete)
	TriggerOnCloseFunction()
end