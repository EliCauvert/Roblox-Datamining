local config = {
	Failed = "Feature.GamePage.QuickLaunch.LaunchError.RequestFailed",
	GuestProhibited = "Feature.GamePage.QuickLaunch.LaunchError.GuestProhibited",
	GameUnapproved = "Feature.ExperienceDetails.UnplayableError.GameUnapproved",
	UniverseRootPlaceIsPrivate = "Feature.ExperienceDetails.UnplayableError.UniverseRootPlaceIsPrivate",
	InsufficientPermissionFriendsOnly = "Feature.ExperienceDetails.UnplayableError.InsufficientPermissionFriendsOnly",
	InsufficientPermissionGroupOnly = "Feature.ExperienceDetails.UnplayableError.InsufficientPermissionGroupOnly",
	DeviceRestricted = "Feature.ExperienceDetails.UnplayableError.DeviceRestrictedDefault",
	UnderReview = "Feature.ExperienceDetails.UnplayableError.UnderReview",
	PurchaseRequired = "Feature.GamePage.QuickLaunch.LaunchError.PurchaseRequired",
	AccountRestricted = "Feature.ExperienceDetails.UnplayableError.AccountRestricted",
	TemporarilyUnavailable = "Feature.ExperienceDetails.UnplayableError.TemporarilyUnavailable",
	ComplianceBlocked = "Feature.ExperienceDetails.UnplayableError.ComplianceBlocked",
	ContextualPlayabilityAgeRecommendationParentalControls = "Feature.ExperienceDetails.UnplayableError.ContextualPlayabilityAgeRecommendationParentalControls",
	ContextualPlayabilityRegionalAvailability = "Feature.ExperienceDetails.UnplayableError.ContextualPlayabilityRegionalAvailability",
	ContextualPlayabilityRegionalCompliance = "Feature.ExperienceDetails.UnplayableError.ContextualPlayabilityRegionalCompliance",
	ContextualPlayabilityUnverifiedSeventeenPlusUser = "Feature.GamePage.QuickLaunch.LaunchError.ContextualPlayabilityUnverifiedSeventeenPlusUser",
	PlaceHasNoPublishedVersion = "Feature.ExperienceDetails.UnplayableError.PlaceHasNoPublishedVersion",
	IncorrectConfiguration = "Feature.ExperienceDetails.UnplayableError.IncorrectConfiguration",
	ContextualPlayabilityAgeGated = "Feature.ExperienceDetails.UnplayableError.ContextualPlayabilityAgeGated",
	ContextualPlayabilityUnrated = "Feature.ExperienceDetails.UnplayableError.ContextualPlayabilityUnrated",
	ContextualPlayabilityAgeGatedByDescriptor = "Feature.ExperienceDetails.UnplayableError.ContextualPlayabilityAgeGatedByDescriptor",
	FiatPurchaseDeviceRestricted = "Feature.ExperienceDetails.UnplayableError.FiatPurchaseDeviceRestricted",
	ContextualPlayabilityExperienceBlockedParentalControls = "Feature.ExperienceDetails.UnplayableError.ContextualPlayabilityExperienceBlockedParentalControls"
}
table.freeze(config)

return table.freeze({
	DEFAULT_KEY = "Feature.ExperienceDetails.UnplayableError.UnplayableOther",
	keyFor = function(p1)
		-- upvalues: config (copy)
		return config[p1] or "Feature.ExperienceDetails.UnplayableError.UnplayableOther"
	end
})