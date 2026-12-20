local config = {
	UnderReview = true,
	UniverseRootPlaceIsPrivate = true,
	InsufficientPermissionFriendsOnly = true,
	InsufficientPermissionGroupOnly = true,
	GameUnapproved = true,
	AccountRestricted = true,
	ComplianceBlocked = true,
	ContextualPlayabilityRegionalCompliance = true,
	ContextualPlayabilityAgeRecommendationParentalControls = true,
	ContextualPlayabilityAgeGated = true,
	ContextualPlayabilityUnrated = true,
	ContextualPlayabilityAgeGatedByDescriptor = true,
	ContextualPlayabilityExperienceBlockedParentalControls = true,
	ContextualPlayabilityRequireParentApproval = true,
	ContextualPlayabilityAgeCheckRequired = true,
	ContextualPlayabilityCoreGated = true,
	ContextualPlayabilityUnverifiedSeventeenPlusUser = true
}

return function(p1, p2): boolean
	-- upvalues: config (copy)
	if not p1 or p2 == nil then
		return false
	elseif p2.isPlayable == true then
		return true
	else
		local PlayabilityStatus = p2.playabilityStatus
		
		return PlayabilityStatus == nil or not config[PlayabilityStatus]
	end
end