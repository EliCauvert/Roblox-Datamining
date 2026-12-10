local FStringRenameMessagesToInboxIxpLayerModule = require(script:FindFirstAncestor("FlyoutSidePanel").Flags.FStringRenameMessagesToInboxIxpLayer)
local config = { MorePage = {}, SidePanel = {} }

return function(p1, p2, p3)
	-- upvalues: config (copy), FStringRenameMessagesToInboxIxpLayerModule (copy)
	if not p2 or p2 == "" or config[p1][p2] then return end
	if FStringRenameMessagesToInboxIxpLayerModule == "" then return end
	if p3 == nil and not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then return end
	local IXPService = if p3 == nil then game:GetService("IXPService") else p3
	
	if pcall(function()
		-- upvalues: IXPService (copy), FStringRenameMessagesToInboxIxpLayerModule (copy)
		IXPService:LogFlagLinkedUserLayerExposure(FStringRenameMessagesToInboxIxpLayerModule)
	end) then
		config[p1][p2] = true
	end
end