-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local UniversalAppPolicyModule = require(AppChat.Parent.UniversalAppPolicy)
local FStringAppChatReactionsIxpLayerModule = require(AppChat.Flags.FStringAppChatReactionsIxpLayer)

return function(IXPService, p1)
	-- upvalues: UniversalAppPolicyModule (copy), FStringAppChatReactionsIxpLayerModule (copy)
	if not (p1 or UniversalAppPolicyModule.getAppFeaturePolicies)().getPartyChatReactionsEligible() then return end
	local IXPService1 = IXPService
	
	if IXPService1 == nil then
		if not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then return end
		IXPService1 = game:GetService("IXPService")
	end
	pcall(function()
		-- upvalues: IXPService1 (ref), FStringAppChatReactionsIxpLayerModule (upval)
		IXPService1:LogFlagLinkedUserLayerExposure(FStringAppChatReactionsIxpLayerModule)
	end)
end