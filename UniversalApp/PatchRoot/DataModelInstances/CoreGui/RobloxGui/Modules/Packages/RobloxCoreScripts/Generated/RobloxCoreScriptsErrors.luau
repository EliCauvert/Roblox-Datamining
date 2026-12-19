local ReportAppErrorModule = require(script:FindFirstAncestor("RobloxCoreScripts").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("RobloxCoreScripts", p1, p2, p3)
	end
})