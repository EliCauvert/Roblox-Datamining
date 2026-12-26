-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Default = require(PurchasePrompt.Parent.LoggingProtocol).default
local VIPServerPostPurchaseTelemetryModule = require(PurchasePrompt.Events.VIPServerPostPurchaseTelemetry)
local _ = require(PurchasePrompt.types)

return function(p1)
	-- upvalues: Default (copy), VIPServerPostPurchaseTelemetryModule (copy)
	Default:logRobloxTelemetryEvent(VIPServerPostPurchaseTelemetryModule.PrivateServerConfigEvent, {
		Default.StandardizedFields.addOsInfo,
		Enum.TelemetryStandardizedField.AddSessionInfo
	}, p1)
end