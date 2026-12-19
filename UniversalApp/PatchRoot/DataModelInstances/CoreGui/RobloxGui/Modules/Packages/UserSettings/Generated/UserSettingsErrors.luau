local ReportAppErrorModule = require(script:FindFirstAncestor("UserSettings").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("UserSettings", p1, p2, p3)
	end
})