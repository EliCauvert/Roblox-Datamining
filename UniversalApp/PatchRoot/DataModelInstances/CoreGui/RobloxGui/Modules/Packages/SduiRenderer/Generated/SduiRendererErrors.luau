local ReportAppErrorModule = require(script:FindFirstAncestor("SduiRenderer").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("SduiRenderer", p1, p2, p3)
	end
})