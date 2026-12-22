local ReportAppErrorModule = require(script:FindFirstAncestor("Impressions").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("Impressions", p1, p2, p3)
	end
})