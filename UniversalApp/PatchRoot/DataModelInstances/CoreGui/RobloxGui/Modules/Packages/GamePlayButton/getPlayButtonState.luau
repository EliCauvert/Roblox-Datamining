local function _(p1): string
	return if p1.isInvitePending then "WaitingForParty" else "PlayableWithParty"
end

return function(p1): string
	if p1.isLoading then
		return if p1.isPlayableWhenLoading and not p1.disablePlayableWhenLoading then if p1.partySize > 1 then if p1.isInvitePending then "WaitingForParty" else "PlayableWithParty" else "Playable" else "Loading"
	end
	if p1.isPreparingPurchase then
		return "Loading"
	end
	local Playability = p1.playability
	local Playable = nil
	
	if Playability == nil then
		Playable = "Playable"
	else
		local PlayabilityStatus = Playability.playabilityStatus
		local IsIsForSale: boolean = p1.productInfo ~= nil and p1.productInfo.isForSale == true
		Playable = if Playability.isPlayable == true then "Playable" elseif PlayabilityStatus == "PurchaseRequired" and IsIsForSale then "PaidAccess" elseif PlayabilityStatus == "FiatPurchaseRequired" and IsIsForSale then "FiatPaidAccess" elseif PlayabilityStatus == "ContextualPlayabilityUnverifiedSeventeenPlusUser" or p1.shouldShowVpcPlayButtonUpsells and (PlayabilityStatus == "ContextualPlayabilityAgeRecommendationParentalControls" or PlayabilityStatus == "ContextualPlayabilityRequireParentApproval") then "ActionNeeded" elseif PlayabilityStatus == "ContextualPlayabilityAgeCheckRequired" then "ActionNeeded" elseif p1.enableEarlyAccessState and PlayabilityStatus == "PlusSubscriptionRequired" then "EarlyAccessLocked" else "UnplayableOther"
	end
	return if Playable == "Playable" and p1.partySize > 1 and (p1.maxPlayers == nil or p1.maxPlayers > 1) then if p1.isInvitePending then "WaitingForParty" else "PlayableWithParty" else Playable
end