local ReportAppErrorModule = require(script:FindFirstAncestor("FoundationChrome").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("FoundationChrome", p1, p2, p3)
	end
})