local ReportAppErrorModule = require(script:FindFirstAncestor("Data").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("Data", p1, p2, p3)
	end
})