local ReportAppErrorModule = require(script:FindFirstAncestor("OfflineWrites").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("OfflineWrites", p1, p2, p3)
	end
})