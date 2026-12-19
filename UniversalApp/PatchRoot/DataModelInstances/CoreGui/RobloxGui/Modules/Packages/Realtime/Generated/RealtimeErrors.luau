local ReportAppErrorModule = require(script:FindFirstAncestor("Realtime").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("Realtime", p1, p2, p3)
	end
})