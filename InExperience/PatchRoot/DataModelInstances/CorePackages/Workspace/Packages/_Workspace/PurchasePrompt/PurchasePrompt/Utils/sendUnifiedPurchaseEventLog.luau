-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Default = require(PurchasePrompt.Parent.LoggingProtocol).default
local UnifiedPurchaseTelemetryModule = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)

function sendUnifiedPurchaseEventLog(p1)
	-- upvalues: Default (copy), UnifiedPurchaseTelemetryModule (copy)
	Default:logRobloxTelemetryEvent(UnifiedPurchaseTelemetryModule.UnifiedProductPurchaseFlowEvent, {
		Enum.TelemetryStandardizedField.AddOsInfo,
		Enum.TelemetryStandardizedField.AddSessionInfo
	}, p1)
end

return sendUnifiedPurchaseEventLog