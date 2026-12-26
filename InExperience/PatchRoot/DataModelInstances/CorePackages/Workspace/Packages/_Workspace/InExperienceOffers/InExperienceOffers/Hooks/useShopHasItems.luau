-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local SignalsReactModule = require(InExperienceOffers.Parent.SignalsReact)
local GetOffersStoreModule = require(InExperienceOffers.Stores.GetOffersStore)

return function()
	-- upvalues: SignalsReactModule (copy), GetOffersStoreModule (copy)
	return SignalsReactModule.useSignalState(GetOffersStoreModule(false).getShopHasItems)
end