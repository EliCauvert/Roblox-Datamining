local ReportAppErrorModule = require(script:FindFirstAncestor("HttpClient").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("HttpClient", p1, p2, p3)
	end
})