local ReportAppErrorModule = require(script:FindFirstAncestor("Games").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("Games", p1, p2, p3)
	end
})