local ReportAppErrorModule = require(script:FindFirstAncestor("LayoutCore").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("LayoutCore", p1, p2, p3)
	end
})