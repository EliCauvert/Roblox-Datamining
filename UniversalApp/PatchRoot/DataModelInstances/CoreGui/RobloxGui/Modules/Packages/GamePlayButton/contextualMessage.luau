local LaunchErrorKeysModule = require(script.Parent.launchErrorKeys)
local config = {
	Playable = true,
	PlayableWithParty = true,
	WaitingForParty = true
}
table.freeze(config)

local function launchError(p1, Playability)
	-- upvalues: LaunchErrorKeysModule (copy)
	local PlayabilityStatus = Playability.playabilityStatus
	local NoProductInfo: boolean = p1.productInfo == nil or p1.productInfo.isForSale == false
	
	if p1.rootPlaceId == nil or (PlayabilityStatus == "PurchaseRequired" or PlayabilityStatus == "FiatPurchaseRequired") and NoProductInfo then
		return { key = LaunchErrorKeysModule.DEFAULT_KEY }
	end
	if PlayabilityStatus == "DeviceRestricted" then
		local PlatformDisplayName = p1.platformDisplayName or ""
		
		if PlatformDisplayName ~= "" then
			return {
				key = "Feature.ExperienceDetails.UnplayableError.DeviceRestrictedCustom",
				arguments = { device = PlatformDisplayName }
			}
		end
	end
	return {
		key = if PlayabilityStatus then LaunchErrorKeysModule.keyFor(PlayabilityStatus) else LaunchErrorKeysModule.DEFAULT_KEY
	}
end

return function(p1)
	-- upvalues: config (copy), launchError (copy)
	local Playability = p1.playability
	
	if config[p1.state] and p1.noticeType == "InExperiencePurchase" then
		return {
			key = "Feature.ExperienceDetails.PlayButtonMessage.AgreeToNotice"
		}
	elseif p1.enableEarlyAccess and Playability ~= nil and Playability.playabilityStatus == "PlusSubscriptionRequired" then
		return nil
	else
		local UnplayableDisplayText = if Playability then Playability.unplayableDisplayText else nil
		
		return if UnplayableDisplayText == nil or UnplayableDisplayText == "" then if p1.state == "UnplayableOther" and Playability ~= nil then launchError(p1, Playability) else nil else { text = UnplayableDisplayText }
	end
end