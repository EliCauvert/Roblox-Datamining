-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Module = {
	Invalid = "Invalid",
	InvalidInput = "InvalidInput",
	TransferNotFound = "TransferNotFound",
	Unauthorized = "Unauthorized",
	InternalError = "InternalError",
	TransferDailyLimitExceeded = "TransferDailyLimitExceeded",
	TransferMonthlyLimitExceeded = "TransferMonthlyLimitExceeded",
	InsufficientFunds = "InsufficientFunds",
	UserNotAllowed = "UserNotAllowed",
	TransferExpired = "TransferExpired",
	TooManyRequests = "TooManyRequests",
	TransferAlreadyProcessed = "TransferAlreadyProcessed",
	InvalidTransferState = "InvalidTransferState",
	AmpRecourseAvailable = "AmpRecourseAvailable",
	TransferDisabledForUser = "TransferDisabledForUser",
	ReceiverNotAllowed = "ReceiverNotAllowed",
	ReceiveLimitExceeded = "ReceiveLimitExceeded",
	TransferAmountBelowMinimum = "TransferAmountBelowMinimum",
	TransferAmountExceedsMaximum = "TransferAmountExceedsMaximum",
	TransferAmountExceedsNonSecuredMaximum = "TransferAmountExceedsNonSecuredMaximum",
	NoFreeTransfersRemaining = "NoFreeTransfersRemaining"
}
local Map = {
	[0] = Module.Invalid,
	[1] = Module.InvalidInput,
	[2] = Module.TransferNotFound,
	[3] = Module.Unauthorized,
	[4] = Module.InternalError,
	[5] = Module.TransferDailyLimitExceeded,
	[6] = Module.TransferMonthlyLimitExceeded,
	[7] = Module.InsufficientFunds,
	[8] = Module.UserNotAllowed,
	[9] = Module.TransferExpired,
	[10] = Module.TooManyRequests,
	[11] = Module.TransferAlreadyProcessed,
	[12] = Module.InvalidTransferState,
	[13] = Module.AmpRecourseAvailable,
	[14] = Module.TransferDisabledForUser,
	[15] = Module.ReceiverNotAllowed,
	[16] = Module.TransferAmountBelowMinimum,
	[17] = Module.TransferAmountExceedsMaximum,
	[18] = Module.TransferAmountExceedsNonSecuredMaximum,
	[19] = Module.ReceiveLimitExceeded,
	[21] = Module.NoFreeTransfersRemaining
}

function Module.fromValue(p1)
	-- upvalues: Map (copy), Module (copy)
	if p1 == nil then
		return nil
	end
	if type(p1) == "number" then
		return Map[p1]
	end
	if type(p1) == "string" then
		for _, Value in pairs(Module) do
			if Value == p1 then
				return p1
			end
		end
	end
	return nil
end

return Module