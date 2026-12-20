local ReportAppErrorModule = require(script:FindFirstAncestor("DesignTokens").Parent.TelemetryFields.reportAppError)

return table.freeze({
	report = function(p1, p2, p3)
		-- upvalues: ReportAppErrorModule (copy)
		ReportAppErrorModule("DesignTokens", p1, p2, p3)
	end
})