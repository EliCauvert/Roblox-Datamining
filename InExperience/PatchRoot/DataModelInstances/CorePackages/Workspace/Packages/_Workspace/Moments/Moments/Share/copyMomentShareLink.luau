local Default = require(script:FindFirstAncestor("Moments").Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local FetchShareLinkModule = require(script.Parent.fetchShareLink)
local ReadAppPolicyModule = require(script.Parent.readAppPolicy)

return function(p1): string
	-- upvalues: FetchShareLinkModule (copy), ReadAppPolicyModule (copy), Default (copy)
	if p1.feedItemId == nil or p1.feedItemId == "" then
		return "Failed"
	end
	local Success, Result = pcall(FetchShareLinkModule, p1)
	
	if Success and Result then
		local v1 = "Failed"
		
		return if pcall(function()
			-- upvalues: ReadAppPolicyModule (upval), Default (upval), Result (copy), v1 (ref)
			local AppPolicyModule = ReadAppPolicyModule()
			
			if AppPolicyModule and AppPolicyModule.EnableShareCaptureCTA and AppPolicyModule.EligibleForCapturesFeature or false then
				Default:shareUrl({ context = "MomentsFeed", url = Result })
				v1 = "Shared"
				
				return
			else
				Default:setClipboardText({ context = "MomentsFeed", text = Result })
				v1 = "Copied"
			end
		end) then v1 else "Failed"
	else
		return "Failed"
	end
end