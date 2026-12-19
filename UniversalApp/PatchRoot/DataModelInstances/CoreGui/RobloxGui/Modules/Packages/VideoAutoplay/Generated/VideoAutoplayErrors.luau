local ReportAppErrorModule = require(script:FindFirstAncestor("VideoAutoplay").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("VideoAutoplay", p1, p2, p3)
	end
})