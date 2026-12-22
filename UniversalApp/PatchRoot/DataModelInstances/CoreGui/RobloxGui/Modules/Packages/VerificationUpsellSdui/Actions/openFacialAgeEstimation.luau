local RuntimeHostModule = require(script:FindFirstAncestor("VerificationUpsellSdui").Parent.Host.RuntimeHost)

return {
	handle = function(p1, _, _, _, _)
		-- upvalues: RuntimeHostModule (copy)
		if p1 ~= nil then
			local _ = p1.source
		end
		RuntimeHostModule.getRuntimeHost().showDialog({
			route = "PortPlaceholder",
			routeParameters = { surface = "AmpWizardContainer" }
		})
	end
}