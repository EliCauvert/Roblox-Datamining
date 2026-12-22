local ReportAppErrorModule = require(script:FindFirstAncestor("SduiVideoPlayback").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("SduiVideoPlayback", p1, p2, p3)
	end
})