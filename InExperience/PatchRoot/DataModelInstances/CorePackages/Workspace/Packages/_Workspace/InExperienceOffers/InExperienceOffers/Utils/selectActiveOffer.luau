-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local IsOfferExpiredModule = require(InExperienceOffers.Utils.isOfferExpired)
local _ = require(InExperienceOffers.Types)

return function(List, p1)
	-- upvalues: IsOfferExpiredModule (copy)
	if List == nil then
		return nil
	end
	local PresentationData = nil
	for _, Value in List do
		PresentationData = Value.presentationData
		
		if Value.offerStatus == "AVAILABLE" and PresentationData ~= nil and PresentationData[p1] ~= nil and not IsOfferExpiredModule(Value) then
			return {
				offerId = Value.offerId,
				offerStatus = Value.offerStatus,
				featureKeys = Value.featureKeys,
				expirationTimeInUTC = Value.expirationTimeInUTC,
				presentationData = PresentationData
			}
		end
	end
	return nil
end