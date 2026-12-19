local ReportAppErrorModule = require(script:FindFirstAncestor("AppThemeKeys").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("AppThemeKeys", p1, p2, p3)
	end
})