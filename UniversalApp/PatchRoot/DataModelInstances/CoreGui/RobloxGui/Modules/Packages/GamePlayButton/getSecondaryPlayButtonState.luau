local PlaytestUnlockUpsellModule = require(script.Parent.playtestUnlockUpsell)

return function(p1, p2)
	-- upvalues: PlaytestUnlockUpsellModule (copy)
	if p2 == nil then
		return nil
	end
	local PrivatePlaytestInfo = p2.privatePlaytestInfo
	
	if PrivatePlaytestInfo ~= nil then
		if p1 == "ActionNeeded" then
			return nil
		elseif PrivatePlaytestInfo.isPlayable or PlaytestUnlockUpsellModule.getType(PrivatePlaytestInfo.playabilityStatus) ~= nil then
			return "Playtest"
		end
	end
	local PlayabilityStatus = p2.playabilityStatus
	local IsPaidAccess: boolean = p1 == "PaidAccess" or (p1 == "FiatPaidAccess" or p1 == "UnplayableOther" and (PlayabilityStatus == "FiatPurchaseDeviceRestricted" or PlayabilityStatus == "ContextualPlayabilityRegionalAvailability"))
	
	return if IsPaidAccess and p2.demoModeAvailable then "DemoMode" else nil
end