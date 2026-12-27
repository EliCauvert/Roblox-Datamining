local UniversalAppPolicyModule = require(script:FindFirstAncestor("ExpChat").Parent.UniversalAppPolicy)

return function(): boolean
	-- upvalues: UniversalAppPolicyModule (copy)
	return UniversalAppPolicyModule.getAppFeaturePolicies().getExperienceChatAvailability() == "regionLocked"
end