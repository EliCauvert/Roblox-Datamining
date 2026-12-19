local ReportAppErrorModule = require(script:FindFirstAncestor("SduiBuilder").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("SduiBuilder", p1, p2, p3)
	end
})