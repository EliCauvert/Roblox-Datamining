local RuntimeHostModule = require(script:FindFirstAncestor("VerificationUpsellSdui").Parent.Host.RuntimeHost)

return {
	handle = function(_, _, _, _, _)
		-- upvalues: RuntimeHostModule (copy)
		RuntimeHostModule.getRuntimeHost().showDialog({
			route = "PortPlaceholder",
			routeParameters = { surface = "EmailVerificationUpsellOverlay" }
		})
	end
}