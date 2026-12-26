-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent
local SignalsModule = require(Parent.Signals)
local FFlagHideOfferNotificationsWhenShopEmpty = require(Parent.SharedFlags).FFlagHideOfferNotificationsWhenShopEmpty
local GetOffersStoreModule = require(InExperienceOffers.Stores.GetOffersStore)
local GetOfferBadgeTextModule = require(InExperienceOffers.Utils.getOfferBadgeText)

return function(p1)
	-- upvalues: SignalsModule (copy), FFlagHideOfferNotificationsWhenShopEmpty (copy), GetOffersStoreModule (copy), GetOfferBadgeTextModule (copy)
	return SignalsModule.createComputed(function(p2)
		-- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (upval), GetOffersStoreModule (upval), GetOfferBadgeTextModule (upval), p1 (copy)
		if FFlagHideOfferNotificationsWhenShopEmpty and not GetOffersStoreModule(false).getShopHasItems(p2) then
			return nil
		else
			return GetOfferBadgeTextModule(GetOffersStoreModule(false).getOffers(p2), p1)
		end
	end)
end