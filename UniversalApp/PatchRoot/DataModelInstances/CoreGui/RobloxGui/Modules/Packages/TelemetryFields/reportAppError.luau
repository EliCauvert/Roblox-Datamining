local GetRuntimeHostFunction = require(script:FindFirstAncestor("TelemetryFields").Parent.Host.RuntimeHost).getRuntimeHost
local ShellErrorTelemetryModule = require(script.Parent.Generated.ShellErrorTelemetry)

return function(Area, ErrorKind, p1, p2)
	-- upvalues: ShellErrorTelemetryModule (copy), GetRuntimeHostFunction (copy)
	ShellErrorTelemetryModule.sendLuaAppShell_Error({ area = Area, errorKind = ErrorKind })
	GetRuntimeHostFunction().analytics.reportError(p1, p2)
end