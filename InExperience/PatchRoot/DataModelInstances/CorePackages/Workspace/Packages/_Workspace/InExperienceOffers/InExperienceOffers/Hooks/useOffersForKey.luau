-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local SignalsReactModule = require(InExperienceOffers.Parent.SignalsReact)
local GetOffersStoreModule = require(InExperienceOffers.Stores.GetOffersStore)
local GetOffersForKeyModule = require(InExperienceOffers.Utils.getOffersForKey)
local _ = require(InExperienceOffers.Types)

return function(p1)
	-- upvalues: GetOffersStoreModule (copy), SignalsReactModule (copy), GetOffersForKeyModule (copy)
	return GetOffersForKeyModule(SignalsReactModule.useSignalState(GetOffersStoreModule(false).getOffers), p1)
end