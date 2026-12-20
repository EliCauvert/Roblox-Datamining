local ReportAppErrorModule = require(script:FindFirstAncestor("PageRuntime").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("PageRuntime", p1, p2, p3)
	end
})