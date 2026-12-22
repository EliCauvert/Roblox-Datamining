local ReportAppErrorModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("AppChromeContributions", p1, p2, p3)
	end
})