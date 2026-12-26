-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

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
	local TransferStatusModule = require(CurrencyTransfers.Enums.TransferStatus)
	
	return (Module.new({
		transfer = (p1 or {}).transfer or {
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
		}
	}))
end

local function formatRobuxTransfer(Transfer)
	-- upvalues: CurrencyTransfers (copy)
	local TransferStatusModule = require(CurrencyTransfers.Enums.TransferStatus)
	local Sender = Transfer.sender
	local Recipient = Transfer.recipient
	
	return {
		transferId = Transfer.transferId,
		sender = {
			type = Sender.type,
			targetId = Sender.targetId,
			targetName = Sender.targetName,
			targetDisplayName = Sender.targetDisplayName
		},
		recipient = {
			type = Recipient.type,
			targetId = Recipient.targetId,
			targetName = Recipient.targetName,
			targetDisplayName = Recipient.targetDisplayName
		},
		transferAmount = Transfer.transferAmount,
		creationTime = Transfer.creationTime,
		requireRecipientAction = Transfer.requireRecipientAction,
		status = TransferStatusModule.fromValue(Transfer.status) or TransferStatusModule.Completed
	}
end

function Module.format(p1)
	-- upvalues: Module (copy), formatRobuxTransfer (copy)
	local Transfer = p1.transfer
	
	if not Transfer then
		error("GetTransferByIdModel.format: transfer is missing from response")
	end
	return (Module.new({ transfer = formatRobuxTransfer(Transfer) }))
end

Module.isValid = TModule.strictInterface({ transfer = TModule.table })

return Module