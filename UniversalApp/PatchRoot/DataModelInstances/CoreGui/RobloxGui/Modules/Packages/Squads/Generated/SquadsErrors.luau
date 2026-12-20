local ReportAppErrorModule = require(script:FindFirstAncestor("Squads").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("Squads", p1, p2, p3)
	end
})