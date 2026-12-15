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