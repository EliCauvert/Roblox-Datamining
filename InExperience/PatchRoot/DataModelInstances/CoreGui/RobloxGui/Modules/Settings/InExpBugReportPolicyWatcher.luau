-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CorePackages = game:GetService("CorePackages")
local SignalsModule = require(CorePackages.Packages.Signals)
local GetAppPolicyStoreFunction = require(CorePackages.Workspace.Packages.UniversalAppPolicy).GetAppPolicyStore

return {
	disposer = SignalsModule.createEffect(function(p1)
		-- upvalues: GetAppPolicyStoreFunction (copy)
		if GetAppPolicyStoreFunction(false).getAppPolicy(p1).getEnableInAppFeedbackAbuseReport() then
			local Success, Result = pcall(require, script.Parent.InExpBugReport)
			
			if not Success then
				warn("Failure to Start CoreScript module InExpBugReport.\n" .. Result)
			end
		end
	end)
}