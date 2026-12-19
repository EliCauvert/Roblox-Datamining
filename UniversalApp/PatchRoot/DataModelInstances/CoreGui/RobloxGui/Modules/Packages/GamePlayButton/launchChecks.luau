return table.freeze({
	require(script.Parent.checkPlayabilityBeforeLaunch),
	require(script.Parent.Checks.handleUpdateCheck),
	require(script.Parent.Checks.ageVerificationVoiceCheck),
	require(script.Parent.Checks.seventeenPlusUpsellCheck),
	require(script.Parent.Checks.uxTreatmentCheck),
	require(script.Parent.Checks.cloudClientOfferCheck)
})