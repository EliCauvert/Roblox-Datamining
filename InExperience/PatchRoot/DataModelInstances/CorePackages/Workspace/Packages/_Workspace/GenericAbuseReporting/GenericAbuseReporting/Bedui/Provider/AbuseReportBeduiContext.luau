-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")

return require(GenericAbuseReporting.Parent.React).createContext({
	beduiData = nil,
	error = nil,
	status = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes).AbuseReportBeduiContextStatus.Loading
})