local CorePackages = game:GetService("CorePackages")
local GetAppPolicyStoreFunction = require(CorePackages.Workspace.Packages.UniversalAppPolicy).GetAppPolicyStore

return {
	disposer = require(CorePackages.Packages.Signals).createEffect(function(p1)
		-- upvalues: GetAppPolicyStoreFunction (copy)
		if GetAppPolicyStoreFunction(false).getAppPolicy(p1).getEnableInAppFeedbackAbuseReport() then
			local Success, Result = pcall(require, script.Parent.InExpBugReport)
			
			if not Success then
				warn("Failure to Start CoreScript module InExpBugReport.\n" .. Result)
			end
		end
	end)
}