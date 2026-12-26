-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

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
		local Str = "Failed"
		
		return if pcall(function()
			-- upvalues: ReadAppPolicyModule (upval), Default (upval), Result (copy), Str (ref)
			local AppPolicyModule = ReadAppPolicyModule()
			
			if AppPolicyModule and AppPolicyModule.EnableShareCaptureCTA and AppPolicyModule.EligibleForCapturesFeature or false then
				Default:shareUrl({ context = "MomentsFeed", url = Result })
				Str = "Shared"
			else
				Default:setClipboardText({ context = "MomentsFeed", text = Result })
				Str = "Copied"
			end
		end) then Str else "Failed"
	else
		return "Failed"
	end
end