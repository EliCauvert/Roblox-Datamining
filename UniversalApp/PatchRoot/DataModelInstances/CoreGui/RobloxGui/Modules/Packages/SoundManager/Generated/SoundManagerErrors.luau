local ReportAppErrorModule = require(script:FindFirstAncestor("SoundManager").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("SoundManager", p1, p2, p3)
	end
})