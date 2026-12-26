-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Default = require(RobloxSubscriptionPurchaseApp.Parent.LoggingProtocol).default
local SubscriptionPurchaseFlowTelemetryModule = require(RobloxSubscriptionPurchaseApp.Events.SubscriptionPurchaseFlowTelemetry)

function sendSubscriptionPurchaseFlowEvent(p1)
	-- upvalues: Default (copy), SubscriptionPurchaseFlowTelemetryModule (copy)
	Default:logRobloxTelemetryEvent(SubscriptionPurchaseFlowTelemetryModule.SubscriptionPurchaseFlowEvent, {
		Default.StandardizedFields.addOsInfo,
		Enum.TelemetryStandardizedField.AddSessionInfo
	}, p1)
end

return sendSubscriptionPurchaseFlowEvent