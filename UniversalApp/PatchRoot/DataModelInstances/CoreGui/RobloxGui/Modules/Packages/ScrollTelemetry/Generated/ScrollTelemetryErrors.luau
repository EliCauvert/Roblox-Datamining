local ReportAppErrorModule = require(script:FindFirstAncestor("ScrollTelemetry").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("ScrollTelemetry", p1, p2, p3)
	end
})