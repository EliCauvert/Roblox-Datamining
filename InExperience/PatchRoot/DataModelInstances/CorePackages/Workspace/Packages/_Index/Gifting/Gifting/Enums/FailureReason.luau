-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {
	Invalid = "Invalid",
	InvalidInput = "InvalidInput",
	GiftNotFound = "GiftNotFound",
	Unauthorized = "Unauthorized",
	InternalError = "InternalError",
	InsufficientFunds = "InsufficientFunds",
	GiftingDisabledForUser = "GiftingDisabledForUser",
	ReceiverNotAllowed = "ReceiverNotAllowed",
	AmpRecourseAvailable = "AmpRecourseAvailable",
	ChallengeRequired = "ChallengeRequired",
	InvalidGiftState = "InvalidGiftState",
	GiftExpired = "GiftExpired",
	TooManyRequests = "TooManyRequests",
	AllItemsInvalid = "AllItemsInvalid",
	ItemUnavailable = "ItemUnavailable",
	MaxGiftItemsExceeded = "MaxGiftItemsExceeded",
	EndpointDisabled = "EndpointDisabled",
	DependencyUnavailable = "DependencyUnavailable"
}
local T = {}

for _, Value in pairs(Module) do
	T[Value] = true
end
function Module.fromValue(p1)
	-- upvalues: T (copy)
	return if p1 == nil or not T[p1] then nil else p1
end

return Module