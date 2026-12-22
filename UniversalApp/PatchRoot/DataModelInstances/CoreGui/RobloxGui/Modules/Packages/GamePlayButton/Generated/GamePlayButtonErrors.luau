local ReportAppErrorModule = require(script:FindFirstAncestor("GamePlayButton").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("GamePlayButton", p1, p2, p3)
	end
})