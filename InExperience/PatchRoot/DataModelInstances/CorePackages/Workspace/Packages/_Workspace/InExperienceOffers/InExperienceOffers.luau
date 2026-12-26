-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Stores.GetOffersStore.createOffersStore)
local _ = require(script.Types)

return {
	getAllUserOffers = require(script.Api.getAllUserOffers),
	getOffersStore = require(script.Stores.GetOffersStore),
	FeatureKeys = require(script.Enums.FeatureKey),
	NotificationLocation = require(script.Enums.NotificationLocation),
	OfferStatuses = require(script.Enums.OfferStatus),
	Hooks = {
		useOfferBadgeText = require(script.Hooks.useOfferBadgeText),
		useOffersForKey = require(script.Hooks.useOffersForKey),
		useRemainingTimeText = require(script.Hooks.useRemainingTimeText),
		useShopHasItems = require(script.Hooks.useShopHasItems)
	},
	Utils = {
		createOfferBadgeTextSignal = require(script.Utils.createOfferBadgeTextSignal),
		getOfferBadgeText = require(script.Utils.getOfferBadgeText),
		getOffersForKey = require(script.Utils.getOffersForKey),
		getRemainingTimeText = require(script.Utils.getRemainingTimeText),
		hasOfferForAnyKey = require(script.Utils.hasOfferForAnyKey),
		isNotificationEligible = require(script.Utils.isNotificationEligible),
		selectActiveOffer = require(script.Utils.selectActiveOffer)
	},
	["jest.config"] = script["jest.config"]
}