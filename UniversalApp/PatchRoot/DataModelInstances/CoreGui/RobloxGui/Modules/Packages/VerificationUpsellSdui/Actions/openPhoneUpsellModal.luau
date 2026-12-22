local RuntimeHostModule = require(script:FindFirstAncestor("VerificationUpsellSdui").Parent.Host.RuntimeHost)

return {
	handle = function(p1, _, _, _, _)
		-- upvalues: RuntimeHostModule (copy)
		local IsVoiceOptIn: boolean = p1 ~= nil and p1.voiceOptIn == true
		RuntimeHostModule.getRuntimeHost().showDialog({
			route = "PortPlaceholder",
			routeParameters = {
				surface = if IsVoiceOptIn then "VoicePhoneVerificationUpsellOverlayWrapper" else "PhoneVerificationUpsellOverlayWrapper"
			}
		})
	end
}