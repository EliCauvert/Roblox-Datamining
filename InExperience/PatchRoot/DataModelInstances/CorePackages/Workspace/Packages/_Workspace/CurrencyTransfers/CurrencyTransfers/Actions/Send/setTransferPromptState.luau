-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local _ = require(CurrencyTransfers.Stores.createTransferStore)
local PromptStateModule = require(CurrencyTransfers.Enums.PromptState)
local _ = require(CurrencyTransfers.Models.InitiateTransferModel)
local Map = {
	[PromptStateModule.TransferRequested] = { PromptStateModule.TransferStarted },
	[PromptStateModule.TransferStarted] = { PromptStateModule.TransferInput },
	[PromptStateModule.TransferInput] = {
		PromptStateModule.TransferConfirm,
		PromptStateModule.TransferInsufficientBalance
	},
	[PromptStateModule.TransferInsufficientBalance] = {
		PromptStateModule.TransferInput,
		PromptStateModule.TransferConfirm
	},
	[PromptStateModule.TransferConfirm] = {
		PromptStateModule.TransferInput,
		PromptStateModule.TransferProcessing,
		PromptStateModule.TransferConfirm,
		PromptStateModule.TransferInsufficientBalance
	},
	[PromptStateModule.TransferProcessing] = { PromptStateModule.TransferSuccess }
}

local function isValidPromptStateTransition(p1, p2): boolean
	-- upvalues: Map (copy)
	for _, Value in ipairs(Map[p1]) do
		if Value == p2 then
			return true
		end
	end
	return false
end

return function(p3, p4)
	-- upvalues: Map (copy), PromptStateModule (copy)
	local SetPromptStateFunction: (any) -> () = p3.setPromptState
	local Flag = false
	
	for _, Value in ipairs(Map[p3.getPromptState(false)]) do
		if Value == p4 then
			Flag = true
			break
		end
	end
	if Flag then
		SetPromptStateFunction(p4)
	else
		SetPromptStateFunction(PromptStateModule.TransferError)
	end
end