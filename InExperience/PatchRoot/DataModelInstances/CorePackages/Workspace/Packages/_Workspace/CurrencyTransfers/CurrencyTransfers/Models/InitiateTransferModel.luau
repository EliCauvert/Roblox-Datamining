-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local _ = require(CurrencyTransfers.types)
local TModule = require(Parent.t)
local FFlagShowRemainingTransfersForNonPlusModule = require(CurrencyTransfers.Flags.FFlagShowRemainingTransfersForNonPlus)
local TransferBenefitSourceModule = require(CurrencyTransfers.Enums.TransferBenefitSource)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: Module (copy)
	local p2 = p1 or {}
	local RobuxTransfer = p2.robuxTransfer or {}
	
	return (Module.new({
		transferRequestId = p2.transferRequestId or "RXT-1234567890",
		robuxTransfer = {
			transferId = RobuxTransfer.transferId or 1234567890,
			sender = RobuxTransfer.sender or {
				targetDisplayName = "MockSender",
				targetId = 0,
				targetName = "mock",
				type = 1
			},
			recipient = RobuxTransfer.recipient or {
				targetDisplayName = "MockRecipient",
				targetId = 0,
				targetName = "mock",
				type = 1
			}
		},
		userRelationshipDetail = p2.userRelationshipDetail or {
			mutualFriendsCount = 0,
			userAccountSinceYear = 0,
			areFriends = false
		},
		senderRobuxBalance = p2.senderRobuxBalance or 0
	}))
end

function Module.format(p1)
	-- upvalues: Module (copy), FFlagShowRemainingTransfersForNonPlusModule (copy), TransferBenefitSourceModule (copy)
	local RobuxTransfer = p1.robuxTransfer
	local Sender = RobuxTransfer.sender
	
	return (Module.new({
		transferRequestId = p1.transferRequestId,
		robuxTransfer = {
			transferId = RobuxTransfer.transferId,
			sender = if Sender then {
				targetDisplayName = Sender.targetDisplayName,
				targetId = Sender.targetId,
				targetName = Sender.targetName,
				type = Sender.type
			} else {
				targetDisplayName = "",
				targetId = 0,
				targetName = "",
				type = 0
			},
			recipient = {
				targetDisplayName = RobuxTransfer.recipient.targetDisplayName,
				targetId = RobuxTransfer.recipient.targetId,
				targetName = RobuxTransfer.recipient.targetName,
				type = RobuxTransfer.recipient.type
			}
		},
		senderRobuxBalance = p1.senderRobuxBalance,
		minimumTransferAmount = p1.minimumTransferAmount,
		maximumTransferAmount = p1.maximumTransferAmount,
		userRelationshipDetail = {
			friendSinceYear = p1.userRelationshipDetail.friendSinceYear,
			friendSinceDate = p1.userRelationshipDetail.friendSinceDate,
			mutualFriendsCount = p1.userRelationshipDetail.mutualFriendsCount,
			userAccountSinceYear = p1.userRelationshipDetail.userAccountSinceYear,
			areFriends = p1.userRelationshipDetail.areFriends
		},
		transferBenefitSource = if FFlagShowRemainingTransfersForNonPlusModule then TransferBenefitSourceModule.fromValue(p1.benefitSource) else nil,
		numFreeTransfersRemaining = if FFlagShowRemainingTransfersForNonPlusModule and type(p1.numFreeTransfersRemaining) == "number" then p1.numFreeTransfersRemaining else nil
	}))
end

Module.isValid = TModule.strictInterface({
	transferRequestId = TModule.string,
	robuxTransfer = TModule.strictInterface({
		transferId = TModule.number,
		sender = TModule.strictInterface({
			targetDisplayName = TModule.string,
			targetId = TModule.number,
			targetName = TModule.string,
			type = TModule.number
		}),
		recipient = TModule.strictInterface({
			targetDisplayName = TModule.string,
			targetId = TModule.number,
			targetName = TModule.string,
			type = TModule.number
		})
	}),
	userRelationshipDetail = TModule.strictInterface({
		friendSinceYear = TModule.optional(TModule.number),
		friendSinceDate = TModule.optional(TModule.strictInterface({
			year = TModule.number,
			month = TModule.number,
			day = TModule.number
		})),
		mutualFriendsCount = TModule.number,
		userAccountSinceYear = TModule.number,
		areFriends = TModule.boolean
	}),
	senderRobuxBalance = TModule.number,
	minimumTransferAmount = TModule.optional(TModule.number),
	maximumTransferAmount = TModule.optional(TModule.number),
	transferBenefitSource = TModule.optional(TModule.string),
	numFreeTransfersRemaining = TModule.optional(TModule.number)
})

return Module