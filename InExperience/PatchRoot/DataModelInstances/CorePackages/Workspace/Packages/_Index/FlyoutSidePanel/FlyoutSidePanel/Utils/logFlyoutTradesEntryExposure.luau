-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local FFlagFlyoutTradesEntryExposureLoggingModule = require(FlyoutSidePanel.Flags.FFlagFlyoutTradesEntryExposureLogging)
local FStringFlyoutTradesEntryIxpLayerModule = require(FlyoutSidePanel.Flags.FStringFlyoutTradesEntryIxpLayer)

return function(IXPService)
	-- upvalues: FFlagFlyoutTradesEntryExposureLoggingModule (copy), FStringFlyoutTradesEntryIxpLayerModule (copy)
	if not FFlagFlyoutTradesEntryExposureLoggingModule then return end
	if FStringFlyoutTradesEntryIxpLayerModule == "" then return end
	local IXPService1 = IXPService
	
	if IXPService1 == nil then
		if not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then return end
		IXPService1 = game:GetService("IXPService")
	end
	assert(IXPService1 ~= nil, "IXPService is required to log layer exposure")
	local IXPService2 = IXPService1
	pcall(function()
		-- upvalues: IXPService2 (copy), FStringFlyoutTradesEntryIxpLayerModule (copy)
		IXPService2:LogFlagLinkedUserLayerExposure(FStringFlyoutTradesEntryIxpLayerModule)
	end)
end