local ReportAppErrorModule = require(script:FindFirstAncestor("ErrorRecovery").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("ErrorRecovery", p1, p2, p3)
	end
})