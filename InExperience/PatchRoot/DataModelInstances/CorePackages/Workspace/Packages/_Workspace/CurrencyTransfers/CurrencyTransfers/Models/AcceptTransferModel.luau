-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local _ = require(CurrencyTransfers.types)
local TModule = require(Parent.t)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: CurrencyTransfers (copy), Module (copy)
	local p2 = p1 or {}
	local TransferStatusModule = require(CurrencyTransfers.Enums.TransferStatus)
	
	return (Module.new({
		robuxTransfer = p2.robuxTransfer or {
			transferId = 123456,
			transferAmount = 100,
			creationTime = "2025-01-01T00:00:00Z",
			requireRecipientAction = false,
			sender = {
				type = 1,
				targetId = 100,
				targetName = "SenderUser",
				targetDisplayName = "Sender Display"
			},
			recipient = {
				type = 1,
				targetId = 200,
				targetName = "RecipientUser",
				targetDisplayName = "Recipient Display"
			},
			status = TransferStatusModule.Completed
		},
		isAlreadyAccepted = p2.isAlreadyAccepted ~= nil and p2.isAlreadyAccepted
	}))
end

function Module.format(p1)
	-- upvalues: CurrencyTransfers (copy), Module (copy)
	local RobuxTransfer = p1.robuxTransfer or p1.RobuxTransfer
	local IsIsAlreadyAccepted = if p1.isAlreadyAccepted == nil then p1.IsAlreadyAccepted == true else p1.isAlreadyAccepted
	local TransferStatusModule = require(CurrencyTransfers.Enums.TransferStatus)
	
	if not RobuxTransfer then
		error("AcceptTransferModel.format: robuxTransfer is missing from response")
	end
	return (Module.new({
		isAlreadyAccepted = IsIsAlreadyAccepted,
		robuxTransfer = {
			transferId = RobuxTransfer.transferId or RobuxTransfer.TransferId,
			sender = {
				type = RobuxTransfer.sender.type or RobuxTransfer.Sender.Type,
				targetId = RobuxTransfer.sender.targetId or RobuxTransfer.Sender.TargetId,
				targetName = RobuxTransfer.sender.targetName or RobuxTransfer.Sender.TargetName,
				targetDisplayName = RobuxTransfer.sender.targetDisplayName or RobuxTransfer.Sender.TargetDisplayName
			},
			recipient = {
				type = RobuxTransfer.recipient.type or RobuxTransfer.Recipient.Type,
				targetId = RobuxTransfer.recipient.targetId or RobuxTransfer.Recipient.TargetId,
				targetName = RobuxTransfer.recipient.targetName or RobuxTransfer.Recipient.TargetName,
				targetDisplayName = RobuxTransfer.recipient.targetDisplayName or RobuxTransfer.Recipient.TargetDisplayName
			},
			transferAmount = RobuxTransfer.transferAmount or RobuxTransfer.TransferAmount,
			receivingAmount = RobuxTransfer.receivingAmount or RobuxTransfer.ReceivingAmount,
			creationTime = RobuxTransfer.creationTime or RobuxTransfer.CreationTime,
			requireRecipientAction = RobuxTransfer.requireRecipientAction or RobuxTransfer.RequireRecipientAction,
			status = TransferStatusModule.fromValue(RobuxTransfer.status or RobuxTransfer.Status) or TransferStatusModule.Completed
		}
	}))
end

Module.isValid = TModule.strictInterface({
	robuxTransfer = TModule.table,
	isAlreadyAccepted = TModule.boolean
})

return Module