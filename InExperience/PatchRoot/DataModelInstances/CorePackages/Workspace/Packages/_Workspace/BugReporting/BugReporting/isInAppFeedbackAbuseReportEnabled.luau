local GetAppFeaturePoliciesFunction = require(script:FindFirstAncestor("BugReporting").Parent.UniversalAppPolicy).getAppFeaturePolicies

return function()
	-- upvalues: GetAppFeaturePoliciesFunction (copy)
	return GetAppFeaturePoliciesFunction().getEnableInAppFeedbackAbuseReport()
end