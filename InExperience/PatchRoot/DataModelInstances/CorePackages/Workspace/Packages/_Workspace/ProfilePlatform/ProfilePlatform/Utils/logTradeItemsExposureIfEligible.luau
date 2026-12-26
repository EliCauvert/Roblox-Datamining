-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local FFlagProfileTradeItemsExposureLoggingModule = require(ProfilePlatform.Flags.FFlagProfileTradeItemsExposureLogging)
local FStringProfileTradeItemsIxpLayerModule = require(ProfilePlatform.Flags.FStringProfileTradeItemsIxpLayer)

return function(p1)
	-- upvalues: FFlagProfileTradeItemsExposureLoggingModule (copy), FStringProfileTradeItemsIxpLayerModule (copy)
	if not FFlagProfileTradeItemsExposureLoggingModule then return end
	if tostring(p1.profileId) == tostring(p1.localUserId) then return end
	if not p1.localHasPaidTradingAccess or not p1.otherHasPaidTradingAccess then return end
	if FStringProfileTradeItemsIxpLayerModule == "" then return end
	local IxpService = p1.ixpService
	
	if IxpService == nil then
		if not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then return end
		IxpService = game:GetService("IXPService")
	end
	assert(IxpService ~= nil, "IXPService is required to log layer exposure")
	local IXPService = IxpService
	pcall(function()
		-- upvalues: IXPService (copy), FStringProfileTradeItemsIxpLayerModule (copy)
		IXPService:LogFlagLinkedUserLayerExposure(FStringProfileTradeItemsIxpLayerModule)
	end)
end