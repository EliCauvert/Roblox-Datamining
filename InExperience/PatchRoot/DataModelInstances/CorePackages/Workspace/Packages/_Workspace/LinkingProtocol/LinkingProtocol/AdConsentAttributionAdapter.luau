local StartAttributionOrchestratorModule = require(script.Parent.StartAttributionOrchestrator)
local AdConsentAttributionAdapterModule = {
	toAdConsent = function(p1)
		return p1 == "Enabled" or p1 ~= "Disabled" and nil
	end
}

function AdConsentAttributionAdapterModule.resolveAndPublish(p1, p2, Callback, p3)
	-- upvalues: AdConsentAttributionAdapterModule (copy), StartAttributionOrchestratorModule (copy)
	StartAttributionOrchestratorModule.resolveAndPublish(p1, p2, AdConsentAttributionAdapterModule.toAdConsent(Callback()), p3)
end

return AdConsentAttributionAdapterModule