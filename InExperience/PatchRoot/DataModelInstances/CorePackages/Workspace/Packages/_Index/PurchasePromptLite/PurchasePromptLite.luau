-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	Enums = {
		ProductKind = require(script.Enums.ProductKind),
		ProductPurchaseSurface = require(script.Enums.ProductPurchaseSurface),
		PurchaseLookItemStatusEnum = require(script.Enums.PurchaseLookItemStatusEnum),
		PurchaseLookStatusEnum = require(script.Enums.PurchaseLookStatusEnum)
	},
	Events = require(script.Events.PurchaseEvents),
	Thunks = {
		OpenCentralOverlayForUnifiedPurchasePrompt = require(script.State.Thunks.OpenCentralOverlayForUnifiedPurchasePrompt)
	},
	getIsUserEligibleForUnifiedPurchaseFlow = require(script.Utils.getIsUserEligibleForUnifiedPurchaseFlow),
	getTTIEventName = require(script.Utils.getTTIEventName),
	["jest.config"] = script["jest.config"]
}