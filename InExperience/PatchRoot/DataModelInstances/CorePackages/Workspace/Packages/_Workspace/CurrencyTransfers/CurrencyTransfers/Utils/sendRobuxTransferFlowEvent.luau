-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Default = require(CurrencyTransfers.Parent.LoggingProtocol).default
local RobuxTransferFlowTelemetryModule = require(CurrencyTransfers.Events.RobuxTransferFlowTelemetry)

function sendRobuxTransferFlowEvent(p1)
	-- upvalues: Default (copy), RobuxTransferFlowTelemetryModule (copy)
	Default:logRobloxTelemetryEvent(RobuxTransferFlowTelemetryModule.RobuxTransferFlowEvent, {
		Default.StandardizedFields.addOsInfo,
		Enum.TelemetryStandardizedField.AddSessionInfo
	}, p1, "RobuxTransferFlow")
end

return sendRobuxTransferFlowEvent