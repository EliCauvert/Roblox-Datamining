-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local SignalsReactModule = require(InExperienceOffers.Parent.SignalsReact)
local GetOffersStoreModule = require(InExperienceOffers.Stores.GetOffersStore)
local GetOfferBadgeTextModule = require(InExperienceOffers.Utils.getOfferBadgeText)

return function(p1)
	-- upvalues: SignalsReactModule (copy), GetOffersStoreModule (copy), GetOfferBadgeTextModule (copy)
	return GetOfferBadgeTextModule(SignalsReactModule.useSignalState(GetOffersStoreModule(false).getOffers), p1)
end