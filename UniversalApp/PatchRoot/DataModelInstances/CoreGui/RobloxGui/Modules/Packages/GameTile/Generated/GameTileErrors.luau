local ReportAppErrorModule = require(script:FindFirstAncestor("GameTile").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("GameTile", p1, p2, p3)
	end
})